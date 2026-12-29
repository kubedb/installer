#!/bin/bash

# Copyright AppsCode Inc. and Contributors
#
# Licensed under the AppsCode Community License 1.0.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     https://github.com/appscode/licenses/raw/1.0.0/AppsCode-Community-1.0.0.md
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Runs the OLM bundle of this checkout on a kind cluster and takes the sample
# CR through install, upgrade and uninstall with the RBAC the bundle ships.
#
#   kind create cluster --name kubedb-olm
#   KIND_CLUSTER=kubedb-olm OPERATOR_SDK=/path/to/operator-sdk ./hack/scripts/olm-e2e.sh
#
# With BYTEBUILDERS_LICENSE_TOKEN set, a license is put into the CR and the
# provisioner, ops-manager and autoscaler must roll out too. The license ends up in the CR, the
# Helm release and the manifest diffs logged by helm-operator: do not dump
# any of those.

set -eou pipefail

KIND_CLUSTER=${KIND_CLUSTER:-kubedb-olm}
OPERATOR_SDK=${OPERATOR_SDK:-operator-sdk}
OPERATOR_NS=kubedb-installer-system
APP_NS=kubedb-e2e
CR=kubedb-sample
REGISTRY=$KIND_CLUSTER-registry
OPERATOR_IMG=localhost/kubedb-installer:e2e

cd "$(dirname "${BASH_SOURCE[0]}")/../.."
WORKDIR=$(mktemp -d)
export KUBECONFIG=$WORKDIR/kubeconfig

# only the JSON and klog lines, without anything that looks like key material.
# client-go reports denied list and watch calls in klog lines.
operator_logs() {
    kubectl logs -n $OPERATOR_NS deployment/kubedb-installer-manager -c manager |
        { grep -E '^([{]|[IWEF][0-9]{4} )' || true; } | sed -E 's#[A-Za-z0-9+/=]{64,}#<redacted>#g'
}

cleanup() {
    rc=$?
    if [ $rc -ne 0 ] && [ -s "$KUBECONFIG" ]; then
        set +e
        kubectl get kubedbs $CR -n $APP_NS -o jsonpath='{.status.conditions}{"\n"}'
        kubectl get csv,installplan -n $OPERATOR_NS
        kubectl get pods -A
        kubectl get events -n $APP_NS --sort-by=.lastTimestamp
        operator_logs | tail -n 100
    fi
    docker rm -f "$REGISTRY" >/dev/null 2>&1
    rm -rf "$WORKDIR"
    exit $rc
}
trap cleanup EXIT

fail() {
    echo "FAIL: $*" >&2
    exit 1
}

condition() {
    kubectl get kubedbs $CR -n $APP_NS -o jsonpath="{.status.conditions[?(@.type=='$1')].$2}"
}

# waits for the Deployed condition to get the given reason, stops on RBAC errors
wait_release() {
    for _ in $(seq 120); do
        [ "$(condition Deployed reason)" != "$1" ] || return 0
        if condition ReleaseFailed message | grep forbidden ||
            condition Irreconcilable message | grep forbidden; then
            break
        fi
        sleep 5
    done
    fail "release did not reach $1"
}

# waits for the workloads of a subchart to roll out
wait_rollout() {
    kubectl rollout status "$1" -n $APP_NS --timeout=10m \
        -l "app.kubernetes.io/instance=$CR,app.kubernetes.io/name=$2"
}

wait_components() {
    wait_rollout deployment kubedb-webhook-server
    wait_rollout deployment petset
    wait_rollout deployment sidekick
    if [ -s "$LICENSE_FILE" ]; then
        wait_rollout statefulset kubedb-provisioner
        wait_rollout statefulset kubedb-ops-manager
        wait_rollout statefulset kubedb-autoscaler
    fi
}

check_forbidden() {
    # not a pipeline into grep -m: with pipefail a SIGPIPE would hide the match
    found=$(operator_logs | { grep forbidden || true; })
    [ -z "$found" ] || fail "forbidden errors in the operator log: $(head -n5 <<<"$found")"
}

kind get kubeconfig --name "$KIND_CLUSTER" >"$KUBECONFIG"

LICENSE_FILE=$WORKDIR/license.txt
if [ -n "${BYTEBUILDERS_LICENSE_TOKEN:-}" ]; then
    cluster=$(kubectl get ns kube-system -o=jsonpath='{.metadata.uid}')
    # the token is passed on stdin to keep it out of the process list
    printf '%s' "$BYTEBUILDERS_LICENSE_TOKEN" |
        curl -fsS --max-time 60 -o "$LICENSE_FILE" \
            --data-urlencode name=1gtm \
            --data-urlencode email=1gtm@appscode.com \
            --data-urlencode product=kubedb-enterprise \
            --data-urlencode "cluster=$cluster" \
            --data-urlencode tos=true \
            --data-urlencode token@- \
            https://license-issuer.appscode.com/issue-license
    grep -q 'BEGIN CERTIFICATE' "$LICENSE_FILE" || fail "no license was issued"
    [ -z "${GITHUB_ACTIONS:-}" ] || sed '/^$/d; s/^/::add-mask::/' "$LICENSE_FILE"
else
    echo "BYTEBUILDERS_LICENSE_TOKEN is not set: skipping the checks that need a license (provisioner, ops-manager, autoscaler rollout)"
fi

# the operator image, built from this checkout
helm dependency update charts/kubedb-autoscaler
helm dependency update charts/kubedb
docker build -t $OPERATOR_IMG .
kind load docker-image $OPERATOR_IMG --name "$KIND_CLUSTER"

# a throwaway registry for the bundle image
docker run -d --name "$REGISTRY" --network kind -p 127.0.0.1::5000 registry:2.8.3 >/dev/null
addr=$(docker inspect -f '{{.NetworkSettings.Networks.kind.IPAddress}}' "$REGISTRY"):5000
push_addr=$(docker port "$REGISTRY" 5000/tcp)
for node in $(kind get nodes --name "$KIND_CLUSTER"); do
    docker exec "$node" mkdir -p "/etc/containerd/certs.d/$addr"
    echo "[host.\"http://$addr\"]" | docker exec -i "$node" cp /dev/stdin "/etc/containerd/certs.d/$addr/hosts.toml"
done

# the checked in bundle, pointed at the image built above
cp -r bundle bundle.Dockerfile "$WORKDIR"
csv=$WORKDIR/bundle/manifests/kubedb-installer.clusterserviceversion.yaml
sed -i "s#image: ghcr.io/kubedb/kubedb-installer:.*#image: $OPERATOR_IMG#" "$csv"
grep -q "image: $OPERATOR_IMG" "$csv" || fail "operator image not found in the CSV"
docker build -q -f "$WORKDIR/bundle.Dockerfile" -t "$push_addr/bundle:e2e" "$WORKDIR"
docker push -q "$push_addr/bundle:e2e"

# OLM also installs cert-manager, a dependency of the bundle
"$OPERATOR_SDK" olm install --version v0.46.0 --timeout 5m
kubectl create namespace $OPERATOR_NS
"$OPERATOR_SDK" run bundle "$addr/bundle:e2e" --use-http -n $OPERATOR_NS --timeout 10m
kubectl wait -n $OPERATOR_NS deployment --all --for=condition=Available --timeout=5m

kubectl create namespace $APP_NS
kubectl create -n $APP_NS --dry-run=client -o json -f config/samples/installer_v1_kubedb.yaml >"$WORKDIR/cr.json"
if [ -s "$LICENSE_FILE" ]; then
    jq --rawfile license "$LICENSE_FILE" '.spec.global.license = $license' "$WORKDIR/cr.json" >"$WORKDIR/licensed.json"
    mv "$WORKDIR/licensed.json" "$WORKDIR/cr.json"
fi
kubectl apply -n $APP_NS --dry-run=server -f "$WORKDIR/cr.json"
kubectl apply -n $APP_NS -f "$WORKDIR/cr.json"

echo "install"
wait_release InstallSuccessful
wait_components
check_forbidden

# prints the Elasticsearch versions of the release
es_versions() {
    kubectl get elasticsearchversions -o name -l app.kubernetes.io/instance=$CR
}

[ -n "$(es_versions)" ] || fail "no Elasticsearch versions were installed"

echo "upgrade: removes the Elasticsearch catalog and runs the hooks again"
kubectl patch kubedbs $CR -n $APP_NS --type=merge \
    -p '{"spec":{"global":{"featureGates":{"Elasticsearch":false}}}}'
wait_release UpgradeSuccessful
wait_components
check_forbidden
left=$(es_versions)
[ -z "$left" ] || fail "Elasticsearch versions were not removed: $left"

echo "uninstall"
kubectl delete kubedbs $CR -n $APP_NS --timeout=10m
check_forbidden
left=$(kubectl get deployments,statefulsets,services,secrets,validatingwebhookconfigurations,mutatingwebhookconfigurations,addons.addons.kubestash.com,functions.addons.kubestash.com -A -o name \
    -l app.kubernetes.io/instance=$CR)
[ -z "$left" ] || fail "left after uninstall: $left"

echo "PASS"
