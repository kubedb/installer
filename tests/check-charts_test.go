/*
Copyright AppsCode Inc. and Contributors

Licensed under the AppsCode Community License 1.0.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://github.com/appscode/licenses/raw/1.0.0/AppsCode-Community-1.0.0.md

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
*/

package main

import (
	"errors"
	"path/filepath"
	"runtime"
	"testing"

	"kmodules.xyz/image-packer/pkg/lib"
)

var ignoreMissingList = []string{
	"container-registry.oracle.com/database/enterprise:21.3.0.0",
	"container-registry.oracle.com/database/observability-exporter:2.2.1",
	"ghcr.io/kubedb/db2-coordinator:*-ubi",
	"docker.io/saplabs/hanaexpress:2.00.076.00.20240701.1",
	"docker.io/saplabs/hanaexpress:2.00.082.00.20250528.1",
}

var archSkipList = []string{
	// Postgres Enterprise by AppsCode is published amd64-only by design; there is
	// no arm64 build. Added late: the 16.9 catalog entries landed in #2425 without
	// this, which has failed Test_CheckImageArchitectures on master since then.
	"ghcr.io/appscode-images/postgres-enterprise:*",
	// The stream9-ext archivers are built FROM postgres-enterprise stream9, which is amd64-only,
	// so postgres-archiver builds them for amd64 only (AMD64_ONLY_DB_PATTERNS in its Makefile).
	"ghcr.io/kubedb/postgres-archiver:*-stream9-ext",
	"ghcr.io/appscode-images/weaviate:1.33.1", // Docker inspect not showing any arm64 image
	"docker.io/floragunncom/sg-elasticsearch:7.9.3-oss-47.1.0",
	"ghcr.io/appscode-images/druid:28.0.1",
	"ghcr.io/appscode-images/druid:30.0.1",
	"ghcr.io/appscode-images/druid:31.0.0",
	"ghcr.io/appscode-images/druid:35.0.1",
	"ghcr.io/appscode-images/druid:36.0.0",
	"ghcr.io/appscode-images/druid:39.0.0",
	"ghcr.io/appscode-images/elastic:6.8.23",
	"ghcr.io/appscode-images/kibana:6.8.23",
	"ghcr.io/appscode-images/mysql:5.7.42-debian",
	"ghcr.io/appscode-images/mysql:5.7.44-oracle",
	"ghcr.io/appscode-images/mysql:8.0.36-debian",
	"ghcr.io/appscode-images/percona-xtradb-cluster:5.7.44",
	"ghcr.io/appscode-images/percona-xtradb-cluster:8.0.40",
	"ghcr.io/appscode-images/percona-xtradb-cluster:8.4.3",
	"ghcr.io/appscode-images/percona-xtradb-cluster:9.7.2",
	"ghcr.io/appscode-images/postgres-documentdb:15-0.102.0-ferretdb-2.0.0",
	"ghcr.io/appscode-images/postgres-documentdb:16-0.102.0-ferretdb-2.0.0",
	"ghcr.io/appscode-images/postgres-documentdb:17-0.102.0-ferretdb-2.0.0",
	"ghcr.io/appscode-images/singlestore-node:alma-8.1.32-e3d3cde6da",
	"ghcr.io/appscode-images/singlestore-node:alma-8.5.30-4f46ab16a5",
	"ghcr.io/appscode-images/singlestore-node:alma-8.5.7-bf633c1a54",
	"ghcr.io/appscode-images/singlestore-node:alma-8.7.10-95e2357384",
	"ghcr.io/appscode-images/singlestore-node:alma-8.7.21-f0b8de04d5",
	"ghcr.io/appscode-images/singlestore-node:alma-8.9.3-bfa36a984a",
	"ghcr.io/appscode-images/singlestore-node:alma-9.0.49-a9357f0a04",
	"ghcr.io/kubedb/db2-coordinator:*",
	"ghcr.io/kubedb/kubedb-migrator-mssqlserver:*",
	"ghcr.io/kubedb/kubedb-migrator-redis:*",
	"ghcr.io/kubedb/mariadb-restic-plugin:*_10.11.6-jammy",
	"ghcr.io/kubedb/mariadb-restic-plugin:*_10.4.32-focal",
	"ghcr.io/kubedb/mariadb-restic-plugin:*_10.6.16-focal",
	"ghcr.io/kubedb/mariadb-restic-plugin:*_11.1.3-jammy",
	"ghcr.io/kubedb/mysql-archiver:*_5.7.44",
	"ghcr.io/kubedb/mysql-init:5.7-v9",
	"ghcr.io/kubedb/mysql-restic-plugin:*_5.7.25",
	"ghcr.io/kubedb/mysql-restic-plugin:*_8.0.21",
	"ghcr.io/kubedb/mysql-restic-plugin:*_8.0.3",
	"ghcr.io/kubedb/mysql-restic-plugin:*_8.4.2",
	"ghcr.io/kubedb/mysql-restic-plugin:*_9.0.1",
	"ghcr.io/kubedb/oracle-ee:21.3.0",
	"ghcr.io/kubedb/oracle-exporter:2.2.1",
	"ghcr.io/kubedb/proxysql-exporter:v1.1.0",
	"ghcr.io/kubedb/singlestore-restic-plugin:*_alma-8.1.32-e3d3cde6da",
	"ghcr.io/kubedb/singlestore-restic-plugin:*_alma-8.5.7-bf633c1a54",
	"docker.io/ibmcom/db2:11.5.8.0",
	"mcr.microsoft.com/mssql/server:2022-CU12-ubuntu-22.04",
	"mcr.microsoft.com/mssql/server:2022-CU14-ubuntu-22.04",
	"mcr.microsoft.com/mssql/server:2022-CU16-ubuntu-22.04",
	"mcr.microsoft.com/mssql/server:2022-CU19-ubuntu-22.04",
	"mcr.microsoft.com/mssql/server:2022-CU22-ubuntu-22.04",
	"mcr.microsoft.com/mssql/server:2025-RTM-ubuntu-22.04",
	"docker.io/mysql/mysql-router:8.0.31",
	"docker.io/percona/percona-server-mongodb:4.2.24",
	"docker.io/percona/percona-server-mongodb:4.4.26",
	"docker.io/percona/percona-server-mongodb:5.0.23",
	"docker.io/percona/percona-server-mongodb:5.0.29",
	"docker.io/percona/percona-server-mongodb:6.0.12",
	"docker.io/percona/percona-server-mongodb:7.0.4",
	"docker.io/postgis/postgis:11-3.3",
	"docker.io/postgis/postgis:12-3.4",
	"docker.io/postgis/postgis:13-3.4",
	"docker.io/postgis/postgis:14-3.4",
	"docker.io/postgis/postgis:15-3.4",
	"docker.io/postgis/postgis:16-3.4",
	"docker.io/saplabs/hanaexpress:2.00.076.00.20240701.1",
	"docker.io/saplabs/hanaexpress:2.00.082.00.20250528.1",
	"docker.io/saplabs/hanaexpress:2.00.088.00.20251110.1",
	"docker.io/singlestore/cluster-in-a-box:alma-8.1.32-e3d3cde6da-4.0.16-1.17.6",
	"docker.io/singlestore/cluster-in-a-box:alma-8.5.22-fe61f40cd1-4.1.0-1.17.11",
	"docker.io/singlestore/cluster-in-a-box:alma-8.5.7-bf633c1a54-4.0.17-1.17.8",
	"docker.io/singlestore/cluster-in-a-box:alma-8.7.10-95e2357384-4.1.0-1.17.14",
}

func Test_CheckImageArchitectures(t *testing.T) {
	dir, err := rootDir()
	if err != nil {
		t.Error(err)
	}
	if err := lib.CheckImageArchitectures([]string{
		filepath.Join(dir, "catalog", "imagelist.yaml"),
	}, archSkipList, ignoreMissingList); err != nil {
		t.Errorf("CheckImageArchitectures() error = %v", err)
	}
}

func Test_CheckUBIImageArchitectures(t *testing.T) {
	dir, err := rootDir()
	if err != nil {
		t.Error(err)
	}

	const (
		ubiAll = `global:
  distro:
    ubi: all`
		ubiOperator = `distro:
  ubi: operator`
		ubiCatalog = `distro:
  ubi: catalog`
	)
	values := map[string]string{
		"kubedb":                   ubiAll,
		"kubedb-autoscaler":        ubiOperator,
		"kubedb-catalog":           ubiCatalog,
		"kubedb-crd-manager":       ubiOperator,
		"kubedb-dashboard":         ubiOperator,
		"kubedb-gitops":            ubiOperator,
		"kubedb-kubestash-catalog": ubiCatalog,
		"kubedb-ops-manager":       ubiOperator,
		"kubedb-opscenter":         ubiAll,
		"kubedb-provisioner":       ubiOperator,
		"kubedb-schema-manager":    ubiOperator,
		"kubedb-ui-server":         ubiOperator,
		"kubedb-webhook-server":    ubiOperator,
	}
	if err := lib.CheckHelmChartImageArchitectures(filepath.Join(dir, "charts"), values, archSkipList, ignoreMissingList); err != nil {
		t.Errorf("CheckUBIImageArchitectures() error = %v", err)
	}
}

func rootDir() (string, error) {
	_, file, _, ok := runtime.Caller(1)
	if !ok {
		return "", errors.New("failed to locate root dir")
	}

	return filepath.Clean(filepath.Join(filepath.Dir(file), "..")), nil
}
