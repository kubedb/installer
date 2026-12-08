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

set -x

if [ -z "${IMAGE_REGISTRY}" ]; then
    echo "IMAGE_REGISTRY is not set"
    exit 1
fi

OS=$(uname -o)
if [ "${OS}" = "GNU/Linux" ]; then
    OS=Linux
fi
ARCH=$(uname -m)
if [ "${ARCH}" = "aarch64" ]; then
    ARCH=arm64
fi
curl -sL "https://github.com/google/go-containerregistry/releases/latest/download/go-containerregistry_${OS}_${ARCH}.tar.gz" >/tmp/go-containerregistry.tar.gz
tar -zxvf /tmp/go-containerregistry.tar.gz -C /tmp/
mv /tmp/crane .

CMD="./crane"

$CMD cp --allow-nondistributable-artifacts --insecure docker.io/floragunncom/sg-elasticsearch:7.9.3-oss-47.1.0 $IMAGE_REGISTRY/floragunncom/sg-elasticsearch:7.9.3-oss-47.1.0
$CMD cp --allow-nondistributable-artifacts --insecure docker.io/prometheuscommunity/elasticsearch-exporter:v1.10.0 $IMAGE_REGISTRY/prometheuscommunity/elasticsearch-exporter:v1.10.0
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:6.8.23 $IMAGE_REGISTRY/appscode-images/elastic:6.8.23
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:7.17.15 $IMAGE_REGISTRY/appscode-images/elastic:7.17.15
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:7.17.28 $IMAGE_REGISTRY/appscode-images/elastic:7.17.28
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:8.17.10 $IMAGE_REGISTRY/appscode-images/elastic:8.17.10
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:8.17.6 $IMAGE_REGISTRY/appscode-images/elastic:8.17.6
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:8.18.2 $IMAGE_REGISTRY/appscode-images/elastic:8.18.2
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:8.18.8 $IMAGE_REGISTRY/appscode-images/elastic:8.18.8
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:8.19.26 $IMAGE_REGISTRY/appscode-images/elastic:8.19.26
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:8.19.9 $IMAGE_REGISTRY/appscode-images/elastic:8.19.9
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:8.2.3 $IMAGE_REGISTRY/appscode-images/elastic:8.2.3
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:8.5.3 $IMAGE_REGISTRY/appscode-images/elastic:8.5.3
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:9.0.2 $IMAGE_REGISTRY/appscode-images/elastic:9.0.2
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:9.0.8 $IMAGE_REGISTRY/appscode-images/elastic:9.0.8
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:9.1.4 $IMAGE_REGISTRY/appscode-images/elastic:9.1.4
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:9.1.9 $IMAGE_REGISTRY/appscode-images/elastic:9.1.9
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:9.2.3 $IMAGE_REGISTRY/appscode-images/elastic:9.2.3
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/elastic:9.5.3 $IMAGE_REGISTRY/appscode-images/elastic:9.5.3
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:6.8.23 $IMAGE_REGISTRY/appscode-images/kibana:6.8.23
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:7.17.15 $IMAGE_REGISTRY/appscode-images/kibana:7.17.15
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:7.17.28 $IMAGE_REGISTRY/appscode-images/kibana:7.17.28
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:8.17.10 $IMAGE_REGISTRY/appscode-images/kibana:8.17.10
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:8.17.6 $IMAGE_REGISTRY/appscode-images/kibana:8.17.6
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:8.18.2 $IMAGE_REGISTRY/appscode-images/kibana:8.18.2
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:8.18.8 $IMAGE_REGISTRY/appscode-images/kibana:8.18.8
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:8.19.26 $IMAGE_REGISTRY/appscode-images/kibana:8.19.26
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:8.19.9 $IMAGE_REGISTRY/appscode-images/kibana:8.19.9
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:8.2.3 $IMAGE_REGISTRY/appscode-images/kibana:8.2.3
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:8.5.3 $IMAGE_REGISTRY/appscode-images/kibana:8.5.3
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:9.0.2 $IMAGE_REGISTRY/appscode-images/kibana:9.0.2
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:9.0.8 $IMAGE_REGISTRY/appscode-images/kibana:9.0.8
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:9.1.4 $IMAGE_REGISTRY/appscode-images/kibana:9.1.4
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:9.1.9 $IMAGE_REGISTRY/appscode-images/kibana:9.1.9
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:9.2.3 $IMAGE_REGISTRY/appscode-images/kibana:9.2.3
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/kibana:9.5.3 $IMAGE_REGISTRY/appscode-images/kibana:9.5.3
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch-dashboards:1.3.13 $IMAGE_REGISTRY/appscode-images/opensearch-dashboards:1.3.13
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch-dashboards:1.3.20 $IMAGE_REGISTRY/appscode-images/opensearch-dashboards:1.3.20
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch-dashboards:2.19.2 $IMAGE_REGISTRY/appscode-images/opensearch-dashboards:2.19.2
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch-dashboards:2.5.0 $IMAGE_REGISTRY/appscode-images/opensearch-dashboards:2.5.0
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch-dashboards:3.1.0 $IMAGE_REGISTRY/appscode-images/opensearch-dashboards:3.1.0
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch-dashboards:3.10.0 $IMAGE_REGISTRY/appscode-images/opensearch-dashboards:3.10.0
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch-dashboards:3.4.0 $IMAGE_REGISTRY/appscode-images/opensearch-dashboards:3.4.0
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch-dashboards:3.8.0 $IMAGE_REGISTRY/appscode-images/opensearch-dashboards:3.8.0
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch:1.3.13 $IMAGE_REGISTRY/appscode-images/opensearch:1.3.13
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch:1.3.20 $IMAGE_REGISTRY/appscode-images/opensearch:1.3.20
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch:2.19.2 $IMAGE_REGISTRY/appscode-images/opensearch:2.19.2
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch:2.5.0 $IMAGE_REGISTRY/appscode-images/opensearch:2.5.0
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch:3.1.0 $IMAGE_REGISTRY/appscode-images/opensearch:3.1.0
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch:3.10.1 $IMAGE_REGISTRY/appscode-images/opensearch:3.10.1
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch:3.4.0 $IMAGE_REGISTRY/appscode-images/opensearch:3.4.0
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/appscode-images/opensearch:3.8.0 $IMAGE_REGISTRY/appscode-images/opensearch:3.8.0
$CMD cp --allow-nondistributable-artifacts --insecure ghcr.io/kubedb/elasticsearch-coordinator:v0.1.0 $IMAGE_REGISTRY/kubedb/elasticsearch-coordinator:v0.1.0
