## Introduction

`clickhouse-com-operator` module contains definitions for the CRDs of the official [ClickHouse Kubernetes operator](https://github.com/ClickHouse/clickhouse-operator): `ClickHouseCluster` and `KeeperCluster` in the `clickhouse.com/v1alpha1` API group.

It is generated from the CRDs of the operator release `v0.0.8`.

For the Altinity operator (the `clickhouse.altinity.com` API group), use the [`clickhouse-operator`](https://artifacthub.io/packages/kcl/kcl-module/clickhouse-operator) module instead.

## Usage

```shell
kcl mod add clickhouse-com-operator:0.0.8
```

```python
import clickhouse_com_operator.clickhouse_com.v1alpha1 as ch

keeper = ch.KeeperClusterV1alpha1 {
    metadata.name = "sample"
    spec = {
        replicas = 3
        dataVolumeClaimSpec.resources.requests = {storage = "1Gi"}
    }
}

cluster = ch.ClickHouseClusterV1alpha1 {
    metadata.name = "sample"
    spec = {
        replicas = 2
        dataVolumeClaimSpec.resources.requests = {storage = "1Gi"}
        keeperClusterRef.name = "sample"
    }
}
```

## Resource

+ Code sources are [here](https://github.com/kcl-lang/modules/tree/main/clickhouse-com-operator)
+ The CRDs are [here](https://github.com/ClickHouse/clickhouse-operator/tree/v0.0.8/config/crd/bases)
