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

TARBALL=${1:-}
tar -zxvf $TARBALL

CMD="./crane"

$CMD push --allow-nondistributable-artifacts --insecure images/mariadb-maxscale-24.02.9.tar $IMAGE_REGISTRY/mariadb/maxscale:24.02.9
$CMD push --allow-nondistributable-artifacts --insecure images/prom-mysqld-exporter-v0.18.0.tar $IMAGE_REGISTRY/prom/mysqld-exporter:v0.18.0
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-10.10.7-jammy.tar $IMAGE_REGISTRY/appscode-images/mariadb:10.10.7-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-10.11.16-jammy.tar $IMAGE_REGISTRY/appscode-images/mariadb:10.11.16-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-10.11.6-jammy.tar $IMAGE_REGISTRY/appscode-images/mariadb:10.11.6-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-10.4.32-focal.tar $IMAGE_REGISTRY/appscode-images/mariadb:10.4.32-focal
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-10.5.23-focal.tar $IMAGE_REGISTRY/appscode-images/mariadb:10.5.23-focal
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-10.6.16-focal.tar $IMAGE_REGISTRY/appscode-images/mariadb:10.6.16-focal
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-11.0.4-jammy.tar $IMAGE_REGISTRY/appscode-images/mariadb:11.0.4-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-11.1.3-jammy.tar $IMAGE_REGISTRY/appscode-images/mariadb:11.1.3-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-11.2.2-jammy.tar $IMAGE_REGISTRY/appscode-images/mariadb:11.2.2-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-11.3.2-jammy.tar $IMAGE_REGISTRY/appscode-images/mariadb:11.3.2-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-11.4.10-noble.tar $IMAGE_REGISTRY/appscode-images/mariadb:11.4.10-noble
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-11.4.3-noble.tar $IMAGE_REGISTRY/appscode-images/mariadb:11.4.3-noble
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-11.5.2-noble.tar $IMAGE_REGISTRY/appscode-images/mariadb:11.5.2-noble
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-11.6.2-noble.tar $IMAGE_REGISTRY/appscode-images/mariadb:11.6.2-noble
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-11.8.5-noble.tar $IMAGE_REGISTRY/appscode-images/mariadb:11.8.5-noble
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-12.1.2-noble.tar $IMAGE_REGISTRY/appscode-images/mariadb:12.1.2-noble
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-12.3.2-noble.tar $IMAGE_REGISTRY/appscode-images/mariadb:12.3.2-noble
$CMD push --allow-nondistributable-artifacts --insecure images/appscode-images-mariadb-13.1.2-resolute.tar $IMAGE_REGISTRY/appscode-images/mariadb:13.1.2-resolute
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-kubedb-migrator-mariadb-v0.7.0-rc.2.tar $IMAGE_REGISTRY/kubedb/kubedb-migrator-mariadb:v0.7.0-rc.2
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-kubedb-migrator-mariadb-v0.9.0.tar $IMAGE_REGISTRY/kubedb/kubedb-migrator-mariadb:v0.9.0
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.27.0-rc.2_10.10.7-jammy.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.27.0-rc.2_10.10.7-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.27.0-rc.2_10.11.6-jammy.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.27.0-rc.2_10.11.6-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.27.0-rc.2_10.4.32-focal.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.27.0-rc.2_10.4.32-focal
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.27.0-rc.2_10.5.23-focal.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.27.0-rc.2_10.5.23-focal
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.27.0-rc.2_10.6.16-focal.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.27.0-rc.2_10.6.16-focal
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.27.0-rc.2_11.0.4-jammy.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.27.0-rc.2_11.0.4-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.27.0-rc.2_11.1.3-jammy.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.27.0-rc.2_11.1.3-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.27.0-rc.2_11.2.2-jammy.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.27.0-rc.2_11.2.2-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.29.0_10.10.7-jammy.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.29.0_10.10.7-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.29.0_10.11.6-jammy.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.29.0_10.11.6-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.29.0_10.4.32-focal.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.29.0_10.4.32-focal
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.29.0_10.5.23-focal.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.29.0_10.5.23-focal
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.29.0_10.6.16-focal.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.29.0_10.6.16-focal
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.29.0_11.0.4-jammy.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.29.0_11.0.4-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.29.0_11.1.3-jammy.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.29.0_11.1.3-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-archiver-v0.29.0_11.2.2-jammy.tar $IMAGE_REGISTRY/kubedb/mariadb-archiver:v0.29.0_11.2.2-jammy
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-coordinator-v0.47.0-rc.2.tar $IMAGE_REGISTRY/kubedb/mariadb-coordinator:v0.47.0-rc.2
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-coordinator-v0.49.0.tar $IMAGE_REGISTRY/kubedb/mariadb-coordinator:v0.49.0
$CMD push --allow-nondistributable-artifacts --insecure images/kubedb-mariadb-init-0.9.0.tar $IMAGE_REGISTRY/kubedb/mariadb-init:0.9.0
