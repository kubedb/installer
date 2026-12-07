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

k3s ctr images import images/postgis-postgis-11-3.3.tar
k3s ctr images import images/postgis-postgis-12-3.4.tar
k3s ctr images import images/postgis-postgis-13-3.4.tar
k3s ctr images import images/postgis-postgis-14-3.4.tar
k3s ctr images import images/postgis-postgis-15-3.4.tar
k3s ctr images import images/postgis-postgis-16-3.4.tar
k3s ctr images import images/prometheuscommunity-postgres-exporter-v0.18.1.tar
k3s ctr images import images/timescale-timescaledb-2.14.2-pg13-oss.tar
k3s ctr images import images/timescale-timescaledb-2.14.2-pg14-oss.tar
k3s ctr images import images/timescale-timescaledb-2.14.2-pg15-oss.tar
k3s ctr images import images/timescale-timescaledb-2.14.2-pg16-oss.tar
k3s ctr images import images/appscode-images-postgres-documentdb-15-0.102.0-ferretdb-2.0.0.tar
k3s ctr images import images/appscode-images-postgres-documentdb-16-0.102.0-ferretdb-2.0.0.tar
k3s ctr images import images/appscode-images-postgres-documentdb-17-0.102.0-ferretdb-2.0.0.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.10-alpine.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.10-alpine-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.10-bookworm.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.10-bookworm-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.10-stream9.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.10-stream9-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.15-alpine.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.15-alpine-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.15-bookworm.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.15-bookworm-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.15-stream9.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.15-stream9-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.9-alpine.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.9-alpine-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.9-bookworm.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.9-bookworm-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.9-stream9.tar
k3s ctr images import images/appscode-images-postgres-enterprise-16.9-stream9-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-17.11-alpine.tar
k3s ctr images import images/appscode-images-postgres-enterprise-17.11-alpine-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-17.11-bookworm.tar
k3s ctr images import images/appscode-images-postgres-enterprise-17.11-bookworm-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-17.11-stream9.tar
k3s ctr images import images/appscode-images-postgres-enterprise-17.11-stream9-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-18.6-alpine.tar
k3s ctr images import images/appscode-images-postgres-enterprise-18.6-alpine-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-18.6-bookworm.tar
k3s ctr images import images/appscode-images-postgres-enterprise-18.6-bookworm-ext.tar
k3s ctr images import images/appscode-images-postgres-enterprise-18.6-stream9.tar
k3s ctr images import images/appscode-images-postgres-enterprise-18.6-stream9-ext.tar
k3s ctr images import images/appscode-images-postgres-10.23-alpine.tar
k3s ctr images import images/appscode-images-postgres-10.23-bullseye.tar
k3s ctr images import images/appscode-images-postgres-11.22-alpine.tar
k3s ctr images import images/appscode-images-postgres-11.22-bookworm.tar
k3s ctr images import images/appscode-images-postgres-12.17-alpine.tar
k3s ctr images import images/appscode-images-postgres-12.17-bookworm.tar
k3s ctr images import images/appscode-images-postgres-12.22-alpine.tar
k3s ctr images import images/appscode-images-postgres-12.22-bookworm.tar
k3s ctr images import images/appscode-images-postgres-13.13-alpine.tar
k3s ctr images import images/appscode-images-postgres-13.13-bookworm.tar
k3s ctr images import images/appscode-images-postgres-13.18-alpine.tar
k3s ctr images import images/appscode-images-postgres-13.18-bookworm.tar
k3s ctr images import images/appscode-images-postgres-13.20-alpine.tar
k3s ctr images import images/appscode-images-postgres-13.20-bookworm.tar
k3s ctr images import images/appscode-images-postgres-13.21-alpine.tar
k3s ctr images import images/appscode-images-postgres-13.21-bookworm.tar
k3s ctr images import images/appscode-images-postgres-14.10-alpine.tar
k3s ctr images import images/appscode-images-postgres-14.10-bookworm.tar
k3s ctr images import images/appscode-images-postgres-14.13-alpine.tar
k3s ctr images import images/appscode-images-postgres-14.13-bookworm.tar
k3s ctr images import images/appscode-images-postgres-14.15-alpine.tar
k3s ctr images import images/appscode-images-postgres-14.15-bookworm.tar
k3s ctr images import images/appscode-images-postgres-14.17-alpine.tar
k3s ctr images import images/appscode-images-postgres-14.17-bookworm.tar
k3s ctr images import images/appscode-images-postgres-14.18-alpine.tar
k3s ctr images import images/appscode-images-postgres-14.18-bookworm.tar
k3s ctr images import images/appscode-images-postgres-14.21-alpine.tar
k3s ctr images import images/appscode-images-postgres-14.21-bookworm.tar
k3s ctr images import images/appscode-images-postgres-14.22-alpine.tar
k3s ctr images import images/appscode-images-postgres-14.22-bookworm.tar
k3s ctr images import images/appscode-images-postgres-15.10-alpine.tar
k3s ctr images import images/appscode-images-postgres-15.10-bookworm.tar
k3s ctr images import images/appscode-images-postgres-15.12-alpine.tar
k3s ctr images import images/appscode-images-postgres-15.12-bookworm.tar
k3s ctr images import images/appscode-images-postgres-15.13-alpine.tar
k3s ctr images import images/appscode-images-postgres-15.13-bookworm.tar
k3s ctr images import images/appscode-images-postgres-15.16-alpine.tar
k3s ctr images import images/appscode-images-postgres-15.16-bookworm.tar
k3s ctr images import images/appscode-images-postgres-15.17-alpine.tar
k3s ctr images import images/appscode-images-postgres-15.17-bookworm.tar
k3s ctr images import images/appscode-images-postgres-15.5-alpine.tar
k3s ctr images import images/appscode-images-postgres-15.5-bookworm.tar
k3s ctr images import images/appscode-images-postgres-15.8-alpine.tar
k3s ctr images import images/appscode-images-postgres-15.8-bookworm.tar
k3s ctr images import images/appscode-images-postgres-16.1-alpine.tar
k3s ctr images import images/appscode-images-postgres-16.1-bookworm.tar
k3s ctr images import images/appscode-images-postgres-16.10-alpine.tar
k3s ctr images import images/appscode-images-postgres-16.10-bookworm.tar
k3s ctr images import images/appscode-images-postgres-16.12-alpine.tar
k3s ctr images import images/appscode-images-postgres-16.12-bookworm.tar
k3s ctr images import images/appscode-images-postgres-16.13-alpine.tar
k3s ctr images import images/appscode-images-postgres-16.13-alpine-ext.tar
k3s ctr images import images/appscode-images-postgres-16.13-bookworm.tar
k3s ctr images import images/appscode-images-postgres-16.13-bookworm-ext.tar
k3s ctr images import images/appscode-images-postgres-16.4-alpine.tar
k3s ctr images import images/appscode-images-postgres-16.4-bookworm.tar
k3s ctr images import images/appscode-images-postgres-16.6-alpine.tar
k3s ctr images import images/appscode-images-postgres-16.6-bookworm.tar
k3s ctr images import images/appscode-images-postgres-16.8-alpine.tar
k3s ctr images import images/appscode-images-postgres-16.8-bookworm.tar
k3s ctr images import images/appscode-images-postgres-16.9-alpine.tar
k3s ctr images import images/appscode-images-postgres-16.9-bookworm.tar
k3s ctr images import images/appscode-images-postgres-17.2-alpine.tar
k3s ctr images import images/appscode-images-postgres-17.2-bookworm.tar
k3s ctr images import images/appscode-images-postgres-17.4-alpine.tar
k3s ctr images import images/appscode-images-postgres-17.4-bookworm.tar
k3s ctr images import images/appscode-images-postgres-17.5-alpine.tar
k3s ctr images import images/appscode-images-postgres-17.5-bookworm.tar
k3s ctr images import images/appscode-images-postgres-17.8-alpine.tar
k3s ctr images import images/appscode-images-postgres-17.8-bookworm.tar
k3s ctr images import images/appscode-images-postgres-17.9-alpine.tar
k3s ctr images import images/appscode-images-postgres-17.9-alpine-ext.tar
k3s ctr images import images/appscode-images-postgres-17.9-bookworm.tar
k3s ctr images import images/appscode-images-postgres-17.9-bookworm-ext.tar
k3s ctr images import images/appscode-images-postgres-17.9-percona.tar
k3s ctr images import images/appscode-images-postgres-18.2-alpine.tar
k3s ctr images import images/appscode-images-postgres-18.2-bookworm.tar
k3s ctr images import images/appscode-images-postgres-18.3-alpine.tar
k3s ctr images import images/appscode-images-postgres-18.3-alpine-ext.tar
k3s ctr images import images/appscode-images-postgres-18.3-bookworm.tar
k3s ctr images import images/appscode-images-postgres-18.3-bookworm-ext.tar
k3s ctr images import images/appscode-images-postgres-19.0-alpine.tar
k3s ctr images import images/appscode-images-postgres-19.0-bookworm.tar
k3s ctr images import images/kubedb-kubedb-courier-v0.7.0-rc.2.tar
k3s ctr images import images/kubedb-kubedb-migrator-postgresql-v0.7.0-rc.2.tar
k3s ctr images import images/kubedb-kubedb-migrator-postgresql-v0.9.0.tar
k3s ctr images import images/kubedb-pg-coordinator-v0.51.0-rc.2.tar
k3s ctr images import images/kubedb-pg-coordinator-v0.53.0.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_11.22-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_11.22-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_12.17-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_12.17-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_13.13-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_13.13-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_14.10-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_14.10-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_15.5-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_15.5-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_16.1-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_16.1-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_16.15-stream9-ext.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_17.11-stream9-ext.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_17.2-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_17.2-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_17.9-percona.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_18.2-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_18.2-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.28.0-rc.2_18.6-stream9-ext.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_11.22-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_11.22-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_12.17-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_12.17-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_13.13-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_13.13-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_14.10-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_14.10-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_15.5-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_15.5-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_16.1-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_16.1-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_16.15-stream9-ext.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_17.11-stream9-ext.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_17.2-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_17.2-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_17.9-percona.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_18.2-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_18.2-bookworm.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.30.0_18.6-stream9-ext.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.31.0_19.0-alpine.tar
k3s ctr images import images/kubedb-postgres-archiver-v0.31.0_19.0-bookworm.tar
k3s ctr images import images/kubedb-postgres-init-0.21.0.tar
k3s ctr images import images/kubedb-postgres-init-0.22.0.tar
