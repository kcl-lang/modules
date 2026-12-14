# rabbitmq-messaging-topology-operator

KCL schemas for the custom resources of the [RabbitMQ Messaging Topology Operator](https://github.com/rabbitmq/messaging-topology-operator). They are generated from the operator's CRDs (`config/`), so they match the operator's API.

## Contents

| Version | Kind | Source CRD |
|---|---|---|
| `v1beta1` | `Binding` | `crd/rabbitmq.com_bindings.yaml` |
| `v1beta1` | `Exchange` | `crd/rabbitmq.com_exchanges.yaml` |
| `v1beta1` | `Federation` | `crd/rabbitmq.com_federations.yaml` |
| `v1beta1` | `OperatorPolicy` | `crd/rabbitmq.com_operatorpolicies.yaml` |
| `v1beta1` | `Permission` | `crd/rabbitmq.com_permissions.yaml` |
| `v1beta1` | `Policy` | `crd/rabbitmq.com_policies.yaml` |
| `v1beta1` | `Queue` | `crd/rabbitmq.com_queues.yaml` |
| `v1beta1` | `SchemaReplication` | `crd/rabbitmq.com_schemareplications.yaml` |
| `v1beta1` | `Shovel` | `crd/rabbitmq.com_shovels.yaml` |
| `v1beta1` | `TopicPermission` | `crd/rabbitmq.com_topicpermissions.yaml` |
| `v1beta1` | `User` | `crd/rabbitmq.com_users.yaml` |
| `v1beta1` | `Vhost` | `crd/rabbitmq.com_vhosts.yaml` |
| `v1alpha1` | `SuperStream` | `crd/rabbitmq.com_superstreams.yaml` |

The package is `rabbitmq_crds` (`edition = "v0.13.0"`) and depends on `k8s` 1.31.2. Each served version is a subpackage, so import it as `rabbitmq_crds.v1beta1` or `rabbitmq_crds.v1alpha1`.

Resources reference a RabbitMQ cluster by name through `spec.rabbitmqClusterReference`. The cluster itself is defined with the [rabbitmq](../rabbitmq) module (`RabbitmqCluster`).

## Usage

Add the package as a dependency in your `kcl.mod`, then import the version you need:

```kcl
import rabbitmq_crds.v1beta1 as topo
import rabbitmq_crds.v1alpha1 as topoAlpha

user = topo.User {
    metadata.name = "example-user"
    spec.rabbitmqClusterReference.name = "example"
}

stream = topoAlpha.SuperStream {
    metadata.name = "example-stream"
    spec.name = "example"
    spec.rabbitmqClusterReference.name = "example"
}
```

Rendering this with `kcl run` produces the `User` and `SuperStream` manifests. `SuperStream` also gets its defaults (for example `spec.partitions: 3` and `spec.vhost: /`).

## Maintaining

- Source CRDs: `fetch-and-convert-messaging-topology-crds.sh` fetches the CRDs from the messaging-topology-operator repo and converts them with `kcl import -m crd`.
- This README: the reference below is generated with `kcl doc generate`. Re-run it after changing the schemas and replace the reference section with the new `docs/rabbitmq_crds.md`.

## Reference


## Index

- v1alpha1
  - [SuperStream](#superstream)
  - [SuperStreamV1alpha1RabbitmqClusterReferenceConnectionSecret](#superstreamv1alpha1rabbitmqclusterreferenceconnectionsecret)
  - [SuperStreamV1alpha1Spec](#superstreamv1alpha1spec)
  - [SuperStreamV1alpha1SpecRabbitmqClusterReference](#superstreamv1alpha1specrabbitmqclusterreference)
  - [SuperStreamV1alpha1Status](#superstreamv1alpha1status)
  - [SuperStreamV1alpha1StatusConditions](#superstreamv1alpha1statusconditions)
- v1beta1
  - [Binding](#binding)
  - [BindingV1beta1RabbitmqClusterReferenceConnectionSecret](#bindingv1beta1rabbitmqclusterreferenceconnectionsecret)
  - [BindingV1beta1Spec](#bindingv1beta1spec)
  - [BindingV1beta1SpecRabbitmqClusterReference](#bindingv1beta1specrabbitmqclusterreference)
  - [BindingV1beta1Status](#bindingv1beta1status)
  - [BindingV1beta1StatusConditions](#bindingv1beta1statusconditions)
  - [Exchange](#exchange)
  - [ExchangeV1beta1RabbitmqClusterReferenceConnectionSecret](#exchangev1beta1rabbitmqclusterreferenceconnectionsecret)
  - [ExchangeV1beta1Spec](#exchangev1beta1spec)
  - [ExchangeV1beta1SpecRabbitmqClusterReference](#exchangev1beta1specrabbitmqclusterreference)
  - [ExchangeV1beta1Status](#exchangev1beta1status)
  - [ExchangeV1beta1StatusConditions](#exchangev1beta1statusconditions)
  - [Federation](#federation)
  - [FederationV1beta1RabbitmqClusterReferenceConnectionSecret](#federationv1beta1rabbitmqclusterreferenceconnectionsecret)
  - [FederationV1beta1Spec](#federationv1beta1spec)
  - [FederationV1beta1SpecRabbitmqClusterReference](#federationv1beta1specrabbitmqclusterreference)
  - [FederationV1beta1SpecURISecret](#federationv1beta1specurisecret)
  - [FederationV1beta1Status](#federationv1beta1status)
  - [FederationV1beta1StatusConditions](#federationv1beta1statusconditions)
  - [OperatorPolicy](#operatorpolicy)
  - [OperatorPolicyV1beta1RabbitmqClusterReferenceConnectionSecret](#operatorpolicyv1beta1rabbitmqclusterreferenceconnectionsecret)
  - [OperatorPolicyV1beta1Spec](#operatorpolicyv1beta1spec)
  - [OperatorPolicyV1beta1SpecRabbitmqClusterReference](#operatorpolicyv1beta1specrabbitmqclusterreference)
  - [OperatorPolicyV1beta1Status](#operatorpolicyv1beta1status)
  - [OperatorPolicyV1beta1StatusConditions](#operatorpolicyv1beta1statusconditions)
  - [Permission](#permission)
  - [PermissionV1beta1RabbitmqClusterReferenceConnectionSecret](#permissionv1beta1rabbitmqclusterreferenceconnectionsecret)
  - [PermissionV1beta1Spec](#permissionv1beta1spec)
  - [PermissionV1beta1SpecPermissions](#permissionv1beta1specpermissions)
  - [PermissionV1beta1SpecRabbitmqClusterReference](#permissionv1beta1specrabbitmqclusterreference)
  - [PermissionV1beta1SpecUserReference](#permissionv1beta1specuserreference)
  - [PermissionV1beta1Status](#permissionv1beta1status)
  - [PermissionV1beta1StatusConditions](#permissionv1beta1statusconditions)
  - [Policy](#policy)
  - [PolicyV1beta1RabbitmqClusterReferenceConnectionSecret](#policyv1beta1rabbitmqclusterreferenceconnectionsecret)
  - [PolicyV1beta1Spec](#policyv1beta1spec)
  - [PolicyV1beta1SpecRabbitmqClusterReference](#policyv1beta1specrabbitmqclusterreference)
  - [PolicyV1beta1Status](#policyv1beta1status)
  - [PolicyV1beta1StatusConditions](#policyv1beta1statusconditions)
  - [Queue](#queue)
  - [QueueV1beta1RabbitmqClusterReferenceConnectionSecret](#queuev1beta1rabbitmqclusterreferenceconnectionsecret)
  - [QueueV1beta1Spec](#queuev1beta1spec)
  - [QueueV1beta1SpecRabbitmqClusterReference](#queuev1beta1specrabbitmqclusterreference)
  - [QueueV1beta1Status](#queuev1beta1status)
  - [QueueV1beta1StatusConditions](#queuev1beta1statusconditions)
  - [SchemaReplication](#schemareplication)
  - [SchemaReplicationV1beta1RabbitmqClusterReferenceConnectionSecret](#schemareplicationv1beta1rabbitmqclusterreferenceconnectionsecret)
  - [SchemaReplicationV1beta1SecretBackendVault](#schemareplicationv1beta1secretbackendvault)
  - [SchemaReplicationV1beta1Spec](#schemareplicationv1beta1spec)
  - [SchemaReplicationV1beta1SpecRabbitmqClusterReference](#schemareplicationv1beta1specrabbitmqclusterreference)
  - [SchemaReplicationV1beta1SpecSecretBackend](#schemareplicationv1beta1specsecretbackend)
  - [SchemaReplicationV1beta1SpecUpstreamSecret](#schemareplicationv1beta1specupstreamsecret)
  - [SchemaReplicationV1beta1Status](#schemareplicationv1beta1status)
  - [SchemaReplicationV1beta1StatusConditions](#schemareplicationv1beta1statusconditions)
  - [Shovel](#shovel)
  - [ShovelV1beta1RabbitmqClusterReferenceConnectionSecret](#shovelv1beta1rabbitmqclusterreferenceconnectionsecret)
  - [ShovelV1beta1Spec](#shovelv1beta1spec)
  - [ShovelV1beta1SpecRabbitmqClusterReference](#shovelv1beta1specrabbitmqclusterreference)
  - [ShovelV1beta1SpecURISecret](#shovelv1beta1specurisecret)
  - [ShovelV1beta1Status](#shovelv1beta1status)
  - [ShovelV1beta1StatusConditions](#shovelv1beta1statusconditions)
  - [TopicPermission](#topicpermission)
  - [TopicPermissionV1beta1RabbitmqClusterReferenceConnectionSecret](#topicpermissionv1beta1rabbitmqclusterreferenceconnectionsecret)
  - [TopicPermissionV1beta1Spec](#topicpermissionv1beta1spec)
  - [TopicPermissionV1beta1SpecPermissions](#topicpermissionv1beta1specpermissions)
  - [TopicPermissionV1beta1SpecRabbitmqClusterReference](#topicpermissionv1beta1specrabbitmqclusterreference)
  - [TopicPermissionV1beta1SpecUserReference](#topicpermissionv1beta1specuserreference)
  - [TopicPermissionV1beta1Status](#topicpermissionv1beta1status)
  - [TopicPermissionV1beta1StatusConditions](#topicpermissionv1beta1statusconditions)
  - [User](#user)
  - [UserV1beta1RabbitmqClusterReferenceConnectionSecret](#userv1beta1rabbitmqclusterreferenceconnectionsecret)
  - [UserV1beta1Spec](#userv1beta1spec)
  - [UserV1beta1SpecImportCredentialsSecret](#userv1beta1specimportcredentialssecret)
  - [UserV1beta1SpecLimits](#userv1beta1speclimits)
  - [UserV1beta1SpecRabbitmqClusterReference](#userv1beta1specrabbitmqclusterreference)
  - [UserV1beta1Status](#userv1beta1status)
  - [UserV1beta1StatusConditions](#userv1beta1statusconditions)
  - [UserV1beta1StatusCredentials](#userv1beta1statuscredentials)
  - [Vhost](#vhost)
  - [VhostV1beta1RabbitmqClusterReferenceConnectionSecret](#vhostv1beta1rabbitmqclusterreferenceconnectionsecret)
  - [VhostV1beta1Spec](#vhostv1beta1spec)
  - [VhostV1beta1SpecLimits](#vhostv1beta1speclimits)
  - [VhostV1beta1SpecRabbitmqClusterReference](#vhostv1beta1specrabbitmqclusterreference)
  - [VhostV1beta1Status](#vhostv1beta1status)
  - [VhostV1beta1StatusConditions](#vhostv1beta1statusconditions)

## Schemas

### SuperStream

SuperStream is the Schema for the queues API

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**apiVersion** `required` `readOnly`|"rabbitmq.com/v1alpha1"|APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources|"rabbitmq.com/v1alpha1"|
|**kind** `required` `readOnly`|"SuperStream"|Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds|"SuperStream"|
|**metadata**|[ObjectMeta](#objectmeta)|metadata||
|**spec**|[SuperStreamV1alpha1Spec](#superstreamv1alpha1spec)|spec||
|**status**|[SuperStreamV1alpha1Status](#superstreamv1alpha1status)|status||
### SuperStreamV1alpha1RabbitmqClusterReferenceConnectionSecret

Secret contains the http management uri for the RabbitMQ cluster. The Secret must contain the key `uri`, `username` and `password` or operator will error. Have to set either name or connectionSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### SuperStreamV1alpha1Spec

SuperStreamSpec defines the desired state of SuperStream

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name** `required`|str|Name of the queue; required property.||
|**partitions**|int|Number of partitions to create within this super stream.<br />Defaults to '3'.|3|
|**rabbitmqClusterReference** `required`|[SuperStreamV1alpha1SpecRabbitmqClusterReference](#superstreamv1alpha1specrabbitmqclusterreference)|rabbitmq cluster reference||
|**routingKeys**|[str]|Routing keys to use for each of the partitions in the SuperStream<br />If unset, the routing keys for the partitions will be set to the index of the partitions||
|**vhost**|str|Default to vhost '/'; cannot be updated|"/"|
### SuperStreamV1alpha1SpecRabbitmqClusterReference

Reference to the RabbitmqCluster that the SuperStream will be created in. Required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connectionSecret**|[SuperStreamV1alpha1RabbitmqClusterReferenceConnectionSecret](#superstreamv1alpha1rabbitmqclusterreferenceconnectionsecret)|connection secret||
|**name**|str|The name of the RabbitMQ cluster to reference.<br />Have to set either name or connectionSecret, but not both.||
|**namespace**|str|The namespace of the RabbitMQ cluster to reference.<br />Defaults to the namespace of the requested resource if omitted.||
### SuperStreamV1alpha1Status

SuperStreamStatus defines the observed state of SuperStream

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**conditions**|[[SuperStreamV1alpha1StatusConditions](#superstreamv1alpha1statusconditions)]|conditions||
|**observedGeneration**|int|observedGeneration is the most recent successful generation observed for this SuperStream. It corresponds to the<br />SuperStream's generation, which is updated on mutation by the API Server.||
|**partitions**|[str]|Partitions are a list of the stream queue names which form the partitions of this SuperStream.||
### SuperStreamV1alpha1StatusConditions

super stream v1alpha1 status conditions

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**lastTransitionTime**|str|The last time this Condition status changed.||
|**message**|str|Full text reason for current status of the condition.||
|**reason**|str|One word, camel-case reason for current status of the condition.||
|**status** `required`|str|True, False, or Unknown||
|**type** `required`|str|||
### Binding

Binding is the Schema for the bindings API

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**apiVersion** `required` `readOnly`|"rabbitmq.com/v1beta1"|APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources|"rabbitmq.com/v1beta1"|
|**kind** `required` `readOnly`|"Binding"|Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds|"Binding"|
|**metadata**|[ObjectMeta](#objectmeta)|metadata||
|**spec**|[BindingV1beta1Spec](#bindingv1beta1spec)|spec||
|**status**|[BindingV1beta1Status](#bindingv1beta1status)|status||
### BindingV1beta1RabbitmqClusterReferenceConnectionSecret

Secret contains the http management uri for the RabbitMQ cluster. The Secret must contain the key `uri`, `username` and `password` or operator will error. Have to set either name or connectionSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### BindingV1beta1Spec

BindingSpec defines the desired state of Binding

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**arguments**|any|Cannot be updated||
|**destination**|str|Cannot be updated||
|**destinationType**|"exchange" | "queue"|Cannot be updated||
|**rabbitmqClusterReference** `required`|[BindingV1beta1SpecRabbitmqClusterReference](#bindingv1beta1specrabbitmqclusterreference)|rabbitmq cluster reference||
|**routingKey**|str|Cannot be updated||
|**source**|str|Cannot be updated||
|**vhost**|str|Default to vhost '/'; cannot be updated|"/"|
### BindingV1beta1SpecRabbitmqClusterReference

Reference to the RabbitmqCluster that the binding will be created in. Required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connectionSecret**|[BindingV1beta1RabbitmqClusterReferenceConnectionSecret](#bindingv1beta1rabbitmqclusterreferenceconnectionsecret)|connection secret||
|**name**|str|The name of the RabbitMQ cluster to reference.<br />Have to set either name or connectionSecret, but not both.||
|**namespace**|str|The namespace of the RabbitMQ cluster to reference.<br />Defaults to the namespace of the requested resource if omitted.||
### BindingV1beta1Status

BindingStatus defines the observed state of Binding

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**conditions**|[[BindingV1beta1StatusConditions](#bindingv1beta1statusconditions)]|conditions||
|**observedGeneration**|int|observedGeneration is the most recent successful generation observed for this Binding. It corresponds to the<br />Binding's generation, which is updated on mutation by the API Server.||
### BindingV1beta1StatusConditions

binding v1beta1 status conditions

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**lastTransitionTime**|str|The last time this Condition status changed.||
|**message**|str|Full text reason for current status of the condition.||
|**reason**|str|One word, camel-case reason for current status of the condition.||
|**status** `required`|str|True, False, or Unknown||
|**type** `required`|str|||
### Exchange

Exchange is the Schema for the exchanges API

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**apiVersion** `required` `readOnly`|"rabbitmq.com/v1beta1"|APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources|"rabbitmq.com/v1beta1"|
|**kind** `required` `readOnly`|"Exchange"|Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds|"Exchange"|
|**metadata**|[ObjectMeta](#objectmeta)|metadata||
|**spec**|[ExchangeV1beta1Spec](#exchangev1beta1spec)|spec||
|**status**|[ExchangeV1beta1Status](#exchangev1beta1status)|status||
### ExchangeV1beta1RabbitmqClusterReferenceConnectionSecret

Secret contains the http management uri for the RabbitMQ cluster. The Secret must contain the key `uri`, `username` and `password` or operator will error. Have to set either name or connectionSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### ExchangeV1beta1Spec

ExchangeSpec defines the desired state of Exchange

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**arguments**|any|arguments||
|**autoDelete**|bool|Cannot be updated||
|**durable**|bool|Cannot be updated||
|**name** `required`|str|Required property; cannot be updated||
|**rabbitmqClusterReference** `required`|[ExchangeV1beta1SpecRabbitmqClusterReference](#exchangev1beta1specrabbitmqclusterreference)|rabbitmq cluster reference||
|**type**|str||"direct"|
|**vhost**|str|Default to vhost '/'; cannot be updated|"/"|
### ExchangeV1beta1SpecRabbitmqClusterReference

Reference to the RabbitmqCluster that the exchange will be created in. Required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connectionSecret**|[ExchangeV1beta1RabbitmqClusterReferenceConnectionSecret](#exchangev1beta1rabbitmqclusterreferenceconnectionsecret)|connection secret||
|**name**|str|The name of the RabbitMQ cluster to reference.<br />Have to set either name or connectionSecret, but not both.||
|**namespace**|str|The namespace of the RabbitMQ cluster to reference.<br />Defaults to the namespace of the requested resource if omitted.||
### ExchangeV1beta1Status

ExchangeStatus defines the observed state of Exchange

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**conditions**|[[ExchangeV1beta1StatusConditions](#exchangev1beta1statusconditions)]|conditions||
|**observedGeneration**|int|observedGeneration is the most recent successful generation observed for this Exchange. It corresponds to the<br />Exchange's generation, which is updated on mutation by the API Server.||
### ExchangeV1beta1StatusConditions

exchange v1beta1 status conditions

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**lastTransitionTime**|str|The last time this Condition status changed.||
|**message**|str|Full text reason for current status of the condition.||
|**reason**|str|One word, camel-case reason for current status of the condition.||
|**status** `required`|str|True, False, or Unknown||
|**type** `required`|str|||
### Federation

Federation is the Schema for the federations API

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**apiVersion** `required` `readOnly`|"rabbitmq.com/v1beta1"|APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources|"rabbitmq.com/v1beta1"|
|**kind** `required` `readOnly`|"Federation"|Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds|"Federation"|
|**metadata**|[ObjectMeta](#objectmeta)|metadata||
|**spec**|[FederationV1beta1Spec](#federationv1beta1spec)|spec||
|**status**|[FederationV1beta1Status](#federationv1beta1status)|status||
### FederationV1beta1RabbitmqClusterReferenceConnectionSecret

Secret contains the http management uri for the RabbitMQ cluster. The Secret must contain the key `uri`, `username` and `password` or operator will error. Have to set either name or connectionSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### FederationV1beta1Spec

FederationSpec defines the desired state of Federation For how to configure federation upstreams, see: https://www.rabbitmq.com/federation-reference.html.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**ackMode**|"on-confirm" | "on-publish" | "no-ack"|ack mode||
|**deletionPolicy**|"delete" | "retain"|DeletionPolicy defines the behavior of federation in the RabbitMQ cluster when the corresponding custom resource is deleted.<br />Can be set to 'delete' or 'retain'. Default is 'delete'.|"delete"|
|**exchange**|str|exchange||
|**expires**|int|expires||
|**maxHops**|int|max hops||
|**messageTTL**|int|message TTL||
|**name** `required`|str|Required property; cannot be updated||
|**prefetch-count**|int|||
|**queue**|str|queue||
|**queueType**|"classic" | "quorum"|The queue type of the internal upstream queue used by exchange federation.<br />Defaults to classic (a single replica queue type). Set to quorum to use a replicated queue type.<br />Changing the queue type will delete and recreate the upstream queue by default.<br />This may lead to messages getting lost or not routed anywhere during the re-declaration.<br />To avoid that, set resource-cleanup-mode key to never.<br />This requires manually deleting the old upstream queue so that it can be recreated with the new type.||
|**rabbitmqClusterReference** `required`|[FederationV1beta1SpecRabbitmqClusterReference](#federationv1beta1specrabbitmqclusterreference)|rabbitmq cluster reference||
|**reconnectDelay**|int|Time in seconds to wait before reconnecting after a federation link goes down.<br />Defaults to 1, matching the RabbitMQ default. Setting this to 0 reconnects with no<br />delay, which can produce a reconnection storm against an unavailable upstream.|1|
|**resourceCleanupMode**|"default" | "never"|Whether to delete the internal upstream queue when federation links stop.<br />By default, the internal upstream queue is deleted immediately when a federation link stops.<br />Set to never to keep the upstream queue around and collect messages even when changing federation configuration.||
|**trustUserId**|bool|trust user Id||
|**uriSecret** `required`|[FederationV1beta1SpecURISecret](#federationv1beta1specurisecret)|uri secret||
|**vhost**|str|Default to vhost '/'; cannot be updated|"/"|
### FederationV1beta1SpecRabbitmqClusterReference

Reference to the RabbitmqCluster that this federation upstream will be created in. Required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connectionSecret**|[FederationV1beta1RabbitmqClusterReferenceConnectionSecret](#federationv1beta1rabbitmqclusterreferenceconnectionsecret)|connection secret||
|**name**|str|The name of the RabbitMQ cluster to reference.<br />Have to set either name or connectionSecret, but not both.||
|**namespace**|str|The namespace of the RabbitMQ cluster to reference.<br />Defaults to the namespace of the requested resource if omitted.||
### FederationV1beta1SpecURISecret

Secret contains the AMQP URI(s) for the upstream. The Secret must contain the key `uri` or operator will error. `uri` should be one or multiple uris separated by ','. Required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### FederationV1beta1Status

FederationStatus defines the observed state of Federation

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**conditions**|[[FederationV1beta1StatusConditions](#federationv1beta1statusconditions)]|conditions||
|**observedGeneration**|int|observedGeneration is the most recent successful generation observed for this Federation. It corresponds to the<br />Federation's generation, which is updated on mutation by the API Server.||
### FederationV1beta1StatusConditions

federation v1beta1 status conditions

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**lastTransitionTime**|str|The last time this Condition status changed.||
|**message**|str|Full text reason for current status of the condition.||
|**reason**|str|One word, camel-case reason for current status of the condition.||
|**status** `required`|str|True, False, or Unknown||
|**type** `required`|str|||
### OperatorPolicy

OperatorPolicy is the Schema for the operator policies API

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**apiVersion** `required` `readOnly`|"rabbitmq.com/v1beta1"|APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources|"rabbitmq.com/v1beta1"|
|**kind** `required` `readOnly`|"OperatorPolicy"|Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds|"OperatorPolicy"|
|**metadata**|[ObjectMeta](#objectmeta)|metadata||
|**spec**|[OperatorPolicyV1beta1Spec](#operatorpolicyv1beta1spec)|spec||
|**status**|[OperatorPolicyV1beta1Status](#operatorpolicyv1beta1status)|status||
### OperatorPolicyV1beta1RabbitmqClusterReferenceConnectionSecret

Secret contains the http management uri for the RabbitMQ cluster. The Secret must contain the key `uri`, `username` and `password` or operator will error. Have to set either name or connectionSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### OperatorPolicyV1beta1Spec

OperatorPolicySpec defines the desired state of OperatorPolicy https://www.rabbitmq.com/parameters.html#operator-policies

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**applyTo**|"queues" | "classic_queues" | "quorum_queues" | "streams"|What this operator policy applies to: 'queues', 'classic_queues', 'quorum_queues', 'streams'.<br />Default to 'queues'.|"queues"|
|**definition** `required`|any|OperatorPolicy definition. Required property.||
|**name** `required`|str|Required property; cannot be updated||
|**pattern** `required`|str|Regular expression pattern used to match queues, e.g. "^my-queue$".<br />Required property.||
|**priority**|int|Default to '0'.<br />In the event that more than one operator policy can match a given queue, the operator policy with the greatest priority applies.|0|
|**rabbitmqClusterReference** `required`|[OperatorPolicyV1beta1SpecRabbitmqClusterReference](#operatorpolicyv1beta1specrabbitmqclusterreference)|rabbitmq cluster reference||
|**vhost**|str|Default to vhost '/'; cannot be updated|"/"|
### OperatorPolicyV1beta1SpecRabbitmqClusterReference

Reference to the RabbitmqCluster that the operator policy will be created in. Required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connectionSecret**|[OperatorPolicyV1beta1RabbitmqClusterReferenceConnectionSecret](#operatorpolicyv1beta1rabbitmqclusterreferenceconnectionsecret)|connection secret||
|**name**|str|The name of the RabbitMQ cluster to reference.<br />Have to set either name or connectionSecret, but not both.||
|**namespace**|str|The namespace of the RabbitMQ cluster to reference.<br />Defaults to the namespace of the requested resource if omitted.||
### OperatorPolicyV1beta1Status

OperatorPolicyStatus defines the observed state of OperatorPolicy

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**conditions**|[[OperatorPolicyV1beta1StatusConditions](#operatorpolicyv1beta1statusconditions)]|conditions||
|**observedGeneration**|int|observedGeneration is the most recent successful generation observed for this OperatorPolicy. It corresponds to the<br />OperatorPolicy's generation, which is updated on mutation by the API Server.||
### OperatorPolicyV1beta1StatusConditions

operator policy v1beta1 status conditions

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**lastTransitionTime**|str|The last time this Condition status changed.||
|**message**|str|Full text reason for current status of the condition.||
|**reason**|str|One word, camel-case reason for current status of the condition.||
|**status** `required`|str|True, False, or Unknown||
|**type** `required`|str|||
### Permission

Permission is the Schema for the permissions API

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**apiVersion** `required` `readOnly`|"rabbitmq.com/v1beta1"|APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources|"rabbitmq.com/v1beta1"|
|**kind** `required` `readOnly`|"Permission"|Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds|"Permission"|
|**metadata**|[ObjectMeta](#objectmeta)|metadata||
|**spec**|[PermissionV1beta1Spec](#permissionv1beta1spec)|spec||
|**status**|[PermissionV1beta1Status](#permissionv1beta1status)|status||
### PermissionV1beta1RabbitmqClusterReferenceConnectionSecret

Secret contains the http management uri for the RabbitMQ cluster. The Secret must contain the key `uri`, `username` and `password` or operator will error. Have to set either name or connectionSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### PermissionV1beta1Spec

PermissionSpec defines the desired state of Permission

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**permissions** `required`|[PermissionV1beta1SpecPermissions](#permissionv1beta1specpermissions)|permissions||
|**rabbitmqClusterReference** `required`|[PermissionV1beta1SpecRabbitmqClusterReference](#permissionv1beta1specrabbitmqclusterreference)|rabbitmq cluster reference||
|**user**|str|Name of an existing user; must provide user or userReference, else create/update will fail; cannot be updated||
|**userReference**|[PermissionV1beta1SpecUserReference](#permissionv1beta1specuserreference)|user reference||
|**vhost** `required`|str|Name of an existing vhost; required property; cannot be updated||
### PermissionV1beta1SpecPermissions

Permissions to grant to the user in the specific vhost; required property. See RabbitMQ doc for more information: https://www.rabbitmq.com/access-control.html#user-management

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**configure**|str|configure||
|**read**|str|read||
|**write**|str|write||
### PermissionV1beta1SpecRabbitmqClusterReference

Reference to the RabbitmqCluster that both the provided user and vhost are. Required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connectionSecret**|[PermissionV1beta1RabbitmqClusterReferenceConnectionSecret](#permissionv1beta1rabbitmqclusterreferenceconnectionsecret)|connection secret||
|**name**|str|The name of the RabbitMQ cluster to reference.<br />Have to set either name or connectionSecret, but not both.||
|**namespace**|str|The namespace of the RabbitMQ cluster to reference.<br />Defaults to the namespace of the requested resource if omitted.||
### PermissionV1beta1SpecUserReference

Reference to an existing user.rabbitmq.com object; must provide user or userReference, else create/update will fail; cannot be updated

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### PermissionV1beta1Status

PermissionStatus defines the observed state of Permission

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**conditions**|[[PermissionV1beta1StatusConditions](#permissionv1beta1statusconditions)]|conditions||
|**observedGeneration**|int|observedGeneration is the most recent successful generation observed for this Permission. It corresponds to the<br />Permission's generation, which is updated on mutation by the API Server.||
### PermissionV1beta1StatusConditions

permission v1beta1 status conditions

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**lastTransitionTime**|str|The last time this Condition status changed.||
|**message**|str|Full text reason for current status of the condition.||
|**reason**|str|One word, camel-case reason for current status of the condition.||
|**status** `required`|str|True, False, or Unknown||
|**type** `required`|str|||
### Policy

Policy is the Schema for the policies API

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**apiVersion** `required` `readOnly`|"rabbitmq.com/v1beta1"|APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources|"rabbitmq.com/v1beta1"|
|**kind** `required` `readOnly`|"Policy"|Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds|"Policy"|
|**metadata**|[ObjectMeta](#objectmeta)|metadata||
|**spec**|[PolicyV1beta1Spec](#policyv1beta1spec)|spec||
|**status**|[PolicyV1beta1Status](#policyv1beta1status)|status||
### PolicyV1beta1RabbitmqClusterReferenceConnectionSecret

Secret contains the http management uri for the RabbitMQ cluster. The Secret must contain the key `uri`, `username` and `password` or operator will error. Have to set either name or connectionSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### PolicyV1beta1Spec

PolicySpec defines the desired state of Policy https://www.rabbitmq.com/parameters.html#policies

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**applyTo**|"queues" | "classic_queues" | "quorum_queues" | "streams" | "exchanges" | "all"|What this policy applies to: 'queues', 'classic_queues', 'quorum_queues', 'streams', 'exchanges', or 'all'.<br />Default to 'all'.|"all"|
|**definition** `required`|any|Policy definition. Required property.||
|**name** `required`|str|Required property; cannot be updated||
|**pattern** `required`|str|Regular expression pattern used to match queues and exchanges, e.g. "^amq.".<br />Required property.||
|**priority**|int|Default to '0'.<br />In the event that more than one policy can match a given exchange or queue, the policy with the greatest priority applies.|0|
|**rabbitmqClusterReference** `required`|[PolicyV1beta1SpecRabbitmqClusterReference](#policyv1beta1specrabbitmqclusterreference)|rabbitmq cluster reference||
|**vhost**|str|Default to vhost '/'; cannot be updated|"/"|
### PolicyV1beta1SpecRabbitmqClusterReference

Reference to the RabbitmqCluster that the policy will be created in. Required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connectionSecret**|[PolicyV1beta1RabbitmqClusterReferenceConnectionSecret](#policyv1beta1rabbitmqclusterreferenceconnectionsecret)|connection secret||
|**name**|str|The name of the RabbitMQ cluster to reference.<br />Have to set either name or connectionSecret, but not both.||
|**namespace**|str|The namespace of the RabbitMQ cluster to reference.<br />Defaults to the namespace of the requested resource if omitted.||
### PolicyV1beta1Status

PolicyStatus defines the observed state of Policy

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**conditions**|[[PolicyV1beta1StatusConditions](#policyv1beta1statusconditions)]|conditions||
|**observedGeneration**|int|observedGeneration is the most recent successful generation observed for this Policy. It corresponds to the<br />Policy's generation, which is updated on mutation by the API Server.||
### PolicyV1beta1StatusConditions

policy v1beta1 status conditions

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**lastTransitionTime**|str|The last time this Condition status changed.||
|**message**|str|Full text reason for current status of the condition.||
|**reason**|str|One word, camel-case reason for current status of the condition.||
|**status** `required`|str|True, False, or Unknown||
|**type** `required`|str|||
### Queue

Queue is the Schema for the queues API

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**apiVersion** `required` `readOnly`|"rabbitmq.com/v1beta1"|APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources|"rabbitmq.com/v1beta1"|
|**kind** `required` `readOnly`|"Queue"|Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds|"Queue"|
|**metadata**|[ObjectMeta](#objectmeta)|metadata||
|**spec**|[QueueV1beta1Spec](#queuev1beta1spec)|spec||
|**status**|[QueueV1beta1Status](#queuev1beta1status)|status||
### QueueV1beta1RabbitmqClusterReferenceConnectionSecret

Secret contains the http management uri for the RabbitMQ cluster. The Secret must contain the key `uri`, `username` and `password` or operator will error. Have to set either name or connectionSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### QueueV1beta1Spec

QueueSpec defines the desired state of Queue

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**arguments**|any|Queue arguments in the format of KEY: VALUE. e.g. x-delivery-limit: 10000.<br />Configuring queues through arguments is not recommended because they cannot be updated once set; we recommend configuring queues through policies instead.||
|**autoDelete**|bool|when set to true, queues that have had at least one consumer before are deleted after the last consumer unsubscribes.||
|**deleteIfEmpty**|bool|when set to true, queues are deleted only if empty.||
|**deleteIfUnused**|bool|when set to true, queues are delete only if they have no consumer.||
|**deletionPolicy**|"delete" | "retain"|DeletionPolicy defines the behavior of queue in the RabbitMQ cluster when the corresponding custom resource is deleted.<br />Can be set to 'delete' or 'retain'. Default is 'delete'.|"delete"|
|**durable**|bool|When set to false queues does not survive server restart.||
|**name** `required`|str|Name of the queue; required property.||
|**rabbitmqClusterReference** `required`|[QueueV1beta1SpecRabbitmqClusterReference](#queuev1beta1specrabbitmqclusterreference)|rabbitmq cluster reference||
|**type**|str|||
|**vhost**|str|Default to vhost '/'|"/"|
### QueueV1beta1SpecRabbitmqClusterReference

Reference to the RabbitmqCluster that the queue will be created in. Required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connectionSecret**|[QueueV1beta1RabbitmqClusterReferenceConnectionSecret](#queuev1beta1rabbitmqclusterreferenceconnectionsecret)|connection secret||
|**name**|str|The name of the RabbitMQ cluster to reference.<br />Have to set either name or connectionSecret, but not both.||
|**namespace**|str|The namespace of the RabbitMQ cluster to reference.<br />Defaults to the namespace of the requested resource if omitted.||
### QueueV1beta1Status

QueueStatus defines the observed state of Queue

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**conditions**|[[QueueV1beta1StatusConditions](#queuev1beta1statusconditions)]|conditions||
|**observedGeneration**|int|observedGeneration is the most recent successful generation observed for this Queue. It corresponds to the<br />Queue's generation, which is updated on mutation by the API Server.||
### QueueV1beta1StatusConditions

queue v1beta1 status conditions

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**lastTransitionTime**|str|The last time this Condition status changed.||
|**message**|str|Full text reason for current status of the condition.||
|**reason**|str|One word, camel-case reason for current status of the condition.||
|**status** `required`|str|True, False, or Unknown||
|**type** `required`|str|||
### SchemaReplication

SchemaReplication is the Schema for the schemareplications API This feature requires Tanzu RabbitMQ with schema replication plugin. For more information, see: https://tanzu.vmware.com/rabbitmq and https://www.rabbitmq.com/definitions-standby.html.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**apiVersion** `required` `readOnly`|"rabbitmq.com/v1beta1"|APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources|"rabbitmq.com/v1beta1"|
|**kind** `required` `readOnly`|"SchemaReplication"|Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds|"SchemaReplication"|
|**metadata**|[ObjectMeta](#objectmeta)|metadata||
|**spec**|[SchemaReplicationV1beta1Spec](#schemareplicationv1beta1spec)|spec||
|**status**|[SchemaReplicationV1beta1Status](#schemareplicationv1beta1status)|status||
### SchemaReplicationV1beta1RabbitmqClusterReferenceConnectionSecret

Secret contains the http management uri for the RabbitMQ cluster. The Secret must contain the key `uri`, `username` and `password` or operator will error. Have to set either name or connectionSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### SchemaReplicationV1beta1SecretBackendVault

schema replication v1beta1 secret backend vault

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**secretPath**|str|Path in Vault to access a KV (Key-Value) secret with the fields username and password to be used for replication.<br />For example "secret/data/rabbitmq/config".<br />Optional; if not provided, username and password will come from upstreamSecret instead.<br />Have to set either secretBackend.vault.secretPath or upstreamSecret, but not both.||
### SchemaReplicationV1beta1Spec

SchemaReplicationSpec defines the desired state of SchemaReplication

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**endpoints**|str|endpoints should be one or multiple endpoints separated by ','.<br />Must provide either spec.endpoints or endpoints in spec.upstreamSecret.<br />When endpoints are provided in both spec.endpoints and spec.upstreamSecret, spec.endpoints takes<br />precedence.||
|**rabbitmqClusterReference** `required`|[SchemaReplicationV1beta1SpecRabbitmqClusterReference](#schemareplicationv1beta1specrabbitmqclusterreference)|rabbitmq cluster reference||
|**secretBackend**|[SchemaReplicationV1beta1SpecSecretBackend](#schemareplicationv1beta1specsecretbackend)|secret backend||
|**upstreamSecret**|[SchemaReplicationV1beta1SpecUpstreamSecret](#schemareplicationv1beta1specupstreamsecret)|upstream secret||
### SchemaReplicationV1beta1SpecRabbitmqClusterReference

Reference to the RabbitmqCluster that schema replication would be set for. Must be an existing cluster.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connectionSecret**|[SchemaReplicationV1beta1RabbitmqClusterReferenceConnectionSecret](#schemareplicationv1beta1rabbitmqclusterreferenceconnectionsecret)|connection secret||
|**name**|str|The name of the RabbitMQ cluster to reference.<br />Have to set either name or connectionSecret, but not both.||
|**namespace**|str|The namespace of the RabbitMQ cluster to reference.<br />Defaults to the namespace of the requested resource if omitted.||
### SchemaReplicationV1beta1SpecSecretBackend

Set to fetch user credentials from K8s external secret stores to be used for schema replication.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**vault**|[SchemaReplicationV1beta1SecretBackendVault](#schemareplicationv1beta1secretbackendvault)|vault||
### SchemaReplicationV1beta1SpecUpstreamSecret

Defines a Secret which contains credentials to be used for schema replication. The Secret must contain the keys `username` and `password` in its Data field, or operator will error. Have to set either secretBackend.vault.secretPath or spec.upstreamSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### SchemaReplicationV1beta1Status

SchemaReplicationStatus defines the observed state of SchemaReplication

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**conditions**|[[SchemaReplicationV1beta1StatusConditions](#schemareplicationv1beta1statusconditions)]|conditions||
|**observedGeneration**|int|observedGeneration is the most recent successful generation observed for this Queue. It corresponds to the<br />Queue's generation, which is updated on mutation by the API Server.||
### SchemaReplicationV1beta1StatusConditions

schema replication v1beta1 status conditions

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**lastTransitionTime**|str|The last time this Condition status changed.||
|**message**|str|Full text reason for current status of the condition.||
|**reason**|str|One word, camel-case reason for current status of the condition.||
|**status** `required`|str|True, False, or Unknown||
|**type** `required`|str|||
### Shovel

Shovel is the Schema for the shovels API

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**apiVersion** `required` `readOnly`|"rabbitmq.com/v1beta1"|APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources|"rabbitmq.com/v1beta1"|
|**kind** `required` `readOnly`|"Shovel"|Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds|"Shovel"|
|**metadata**|[ObjectMeta](#objectmeta)|metadata||
|**spec**|[ShovelV1beta1Spec](#shovelv1beta1spec)|spec||
|**status**|[ShovelV1beta1Status](#shovelv1beta1status)|status||
### ShovelV1beta1RabbitmqClusterReferenceConnectionSecret

Secret contains the http management uri for the RabbitMQ cluster. The Secret must contain the key `uri`, `username` and `password` or operator will error. Have to set either name or connectionSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### ShovelV1beta1Spec

ShovelSpec defines the desired state of Shovel For how to configure Shovel, see: https://www.rabbitmq.com/shovel.html.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**ackMode**|"on-confirm" | "on-publish" | "no-ack"|ack mode||
|**addForwardHeaders**|bool|add forward headers||
|**deleteAfter**|str|delete after||
|**deletionPolicy**|"delete" | "retain"|DeletionPolicy defines the behavior of shovel in the RabbitMQ cluster when the corresponding custom resource is deleted.<br />Can be set to 'delete' or 'retain'. Default is 'delete'.|"delete"|
|**destAddForwardHeaders**|bool|dest add forward headers||
|**destAddTimestampHeader**|bool|dest add timestamp header||
|**destAddress**|str|amqp10 configuration; required if destProtocol is amqp10||
|**destApplicationProperties**|any|amqp10 configuration||
|**destExchange**|str|amqp091 configuration||
|**destExchangeKey**|str|amqp091 configuration||
|**destMessageAnnotations**|any|amqp10 configuration||
|**destProperties**|any|amqp10 configuration||
|**destProtocol**|"amqp091" | "amqp10"|dest protocol||
|**destPublishProperties**|any|amqp091 configuration||
|**destQueue**|str|amqp091 configuration||
|**destQueueArgs**|any|dest queue args||
|**name** `required`|str|Required property; cannot be updated||
|**prefetchCount**|int|prefetch count||
|**rabbitmqClusterReference** `required`|[ShovelV1beta1SpecRabbitmqClusterReference](#shovelv1beta1specrabbitmqclusterreference)|rabbitmq cluster reference||
|**reconnectDelay**|int|reconnect delay||
|**srcAddress**|str|amqp10 configuration; required if srcProtocol is amqp10||
|**srcConsumerArgs**|any|amqp091 configuration||
|**srcDeleteAfter**|str|src delete after||
|**srcExchange**|str|amqp091 configuration||
|**srcExchangeKey**|str|amqp091 configuration||
|**srcPrefetchCount**|int|src prefetch count||
|**srcProtocol**|"amqp091" | "amqp10"|src protocol||
|**srcQueue**|str|amqp091 configuration||
|**srcQueueArgs**|any|src queue args||
|**uriSecret** `required`|[ShovelV1beta1SpecURISecret](#shovelv1beta1specurisecret)|uri secret||
|**vhost**|str|Default to vhost '/'; cannot be updated|"/"|
### ShovelV1beta1SpecRabbitmqClusterReference

Reference to the RabbitmqCluster that this Shovel will be created in. Required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connectionSecret**|[ShovelV1beta1RabbitmqClusterReferenceConnectionSecret](#shovelv1beta1rabbitmqclusterreferenceconnectionsecret)|connection secret||
|**name**|str|The name of the RabbitMQ cluster to reference.<br />Have to set either name or connectionSecret, but not both.||
|**namespace**|str|The namespace of the RabbitMQ cluster to reference.<br />Defaults to the namespace of the requested resource if omitted.||
### ShovelV1beta1SpecURISecret

Secret contains the AMQP URI(s) to configure Shovel destination and source. The Secret must contain the key `destUri` and `srcUri` or operator will error. Both fields should be one or multiple uris separated by ','. Required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### ShovelV1beta1Status

ShovelStatus defines the observed state of Shovel

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**conditions**|[[ShovelV1beta1StatusConditions](#shovelv1beta1statusconditions)]|conditions||
|**observedGeneration**|int|observedGeneration is the most recent successful generation observed for this Shovel. It corresponds to the<br />Shovel's generation, which is updated on mutation by the API Server.||
### ShovelV1beta1StatusConditions

shovel v1beta1 status conditions

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**lastTransitionTime**|str|The last time this Condition status changed.||
|**message**|str|Full text reason for current status of the condition.||
|**reason**|str|One word, camel-case reason for current status of the condition.||
|**status** `required`|str|True, False, or Unknown||
|**type** `required`|str|||
### TopicPermission

TopicPermission is the Schema for the topicpermissions API

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**apiVersion** `required` `readOnly`|"rabbitmq.com/v1beta1"|APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources|"rabbitmq.com/v1beta1"|
|**kind** `required` `readOnly`|"TopicPermission"|Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds|"TopicPermission"|
|**metadata**|[ObjectMeta](#objectmeta)|metadata||
|**spec**|[TopicPermissionV1beta1Spec](#topicpermissionv1beta1spec)|spec||
|**status**|[TopicPermissionV1beta1Status](#topicpermissionv1beta1status)|status||
### TopicPermissionV1beta1RabbitmqClusterReferenceConnectionSecret

Secret contains the http management uri for the RabbitMQ cluster. The Secret must contain the key `uri`, `username` and `password` or operator will error. Have to set either name or connectionSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### TopicPermissionV1beta1Spec

TopicPermissionSpec defines the desired state of TopicPermission

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**permissions** `required`|[TopicPermissionV1beta1SpecPermissions](#topicpermissionv1beta1specpermissions)|permissions||
|**rabbitmqClusterReference** `required`|[TopicPermissionV1beta1SpecRabbitmqClusterReference](#topicpermissionv1beta1specrabbitmqclusterreference)|rabbitmq cluster reference||
|**user**|str|Name of an existing user; must provide user or userReference, else create/update will fail; cannot be updated.||
|**userReference**|[TopicPermissionV1beta1SpecUserReference](#topicpermissionv1beta1specuserreference)|user reference||
|**vhost** `required`|str|Name of an existing vhost; required property; cannot be updated.||
### TopicPermissionV1beta1SpecPermissions

Permissions to grant to the user to a topic exchange; required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**exchange** `required`|str|Name of a topic exchange; required property; cannot be updated.||
|**read**|str|read||
|**write**|str|write||
### TopicPermissionV1beta1SpecRabbitmqClusterReference

Reference to the RabbitmqCluster that both the provided user and vhost are. Required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connectionSecret**|[TopicPermissionV1beta1RabbitmqClusterReferenceConnectionSecret](#topicpermissionv1beta1rabbitmqclusterreferenceconnectionsecret)|connection secret||
|**name**|str|The name of the RabbitMQ cluster to reference.<br />Have to set either name or connectionSecret, but not both.||
|**namespace**|str|The namespace of the RabbitMQ cluster to reference.<br />Defaults to the namespace of the requested resource if omitted.||
### TopicPermissionV1beta1SpecUserReference

Reference to an existing user.rabbitmq.com object; must provide user or userReference, else create/update will fail; cannot be updated.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### TopicPermissionV1beta1Status

TopicPermissionStatus defines the observed state of TopicPermission

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**conditions**|[[TopicPermissionV1beta1StatusConditions](#topicpermissionv1beta1statusconditions)]|conditions||
|**observedGeneration**|int|observedGeneration is the most recent successful generation observed for this TopicPermission. It corresponds to the<br />TopicPermission's generation, which is updated on mutation by the API Server.||
### TopicPermissionV1beta1StatusConditions

topic permission v1beta1 status conditions

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**lastTransitionTime**|str|The last time this Condition status changed.||
|**message**|str|Full text reason for current status of the condition.||
|**reason**|str|One word, camel-case reason for current status of the condition.||
|**status** `required`|str|True, False, or Unknown||
|**type** `required`|str|||
### User

User is the Schema for the users API.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**apiVersion** `required` `readOnly`|"rabbitmq.com/v1beta1"|APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources|"rabbitmq.com/v1beta1"|
|**kind** `required` `readOnly`|"User"|Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds|"User"|
|**metadata**|[ObjectMeta](#objectmeta)|metadata||
|**spec**|[UserV1beta1Spec](#userv1beta1spec)|spec||
|**status**|[UserV1beta1Status](#userv1beta1status)|status||
### UserV1beta1RabbitmqClusterReferenceConnectionSecret

Secret contains the http management uri for the RabbitMQ cluster. The Secret must contain the key `uri`, `username` and `password` or operator will error. Have to set either name or connectionSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### UserV1beta1Spec

Spec configures the desired state of the User object.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**importCredentialsSecret**|[UserV1beta1SpecImportCredentialsSecret](#userv1beta1specimportcredentialssecret)|import credentials secret||
|**limits**|[UserV1beta1SpecLimits](#userv1beta1speclimits)|limits||
|**rabbitmqClusterReference** `required`|[UserV1beta1SpecRabbitmqClusterReference](#userv1beta1specrabbitmqclusterreference)|rabbitmq cluster reference||
|**tags**|[str]|List of permissions tags to associate with the user. This determines the level of<br />access to the RabbitMQ management UI granted to the user. Omitting this field will<br />lead to a user than can still connect to the cluster through messaging protocols,<br />but cannot perform any management actions.<br />For more information, see https://www.rabbitmq.com/management.html#permissions.||
|**usernameFromMeta**|bool|When true, the User's metadata.name is used as the RabbitMQ username and a random password is<br />generated. Both are stored in the operator-owned Secret `<metadata.name>-user-credentials`.<br />Cannot be set together with importCredentialsSecret. Defaults to false.||
### UserV1beta1SpecImportCredentialsSecret

Defines a Secret containing the credentials for the User. If this field is omitted, random a username and password will be generated. The Secret must have the following keys in its Data field:  * `username` – Must be present or the import will fail. * `passwordHash` – The SHA-512 hash of the password. If the hash is an empty string, a passwordless user will be created. For more information, see https://www.rabbitmq.com/docs/passwords. * `password` – Plain-text password. Will be used only if the `passwordHash` key is missing.  The Operator watches this Secret and re-syncs the User's credentials to RabbitMQ whenever it changes, so updating the Secret's `password`/`passwordHash` rotates the User's password.  To only choose the username and have the Operator generate the password, set `usernameFromMeta` instead. Cannot be set together with `usernameFromMeta`.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### UserV1beta1SpecLimits

Limits to apply to a user to restrict the number of connections and channels the user can create. These limits can be used as guard rails in environments where applications cannot be trusted and monitored in detail, for example, when RabbitMQ clusters are offered as a service. See https://www.rabbitmq.com/docs/user-limits.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**channels**|int|Limits how many AMQP 0.9.1 channels the user can open.||
|**connections**|int|Limits how many connections the user can open.||
### UserV1beta1SpecRabbitmqClusterReference

Reference to the RabbitmqCluster that the user will be created for. This cluster must exist for the User object to be created.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connectionSecret**|[UserV1beta1RabbitmqClusterReferenceConnectionSecret](#userv1beta1rabbitmqclusterreferenceconnectionsecret)|connection secret||
|**name**|str|The name of the RabbitMQ cluster to reference.<br />Have to set either name or connectionSecret, but not both.||
|**namespace**|str|The namespace of the RabbitMQ cluster to reference.<br />Defaults to the namespace of the requested resource if omitted.||
### UserV1beta1Status

Status exposes the observed state of the User object.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**conditions**|[[UserV1beta1StatusConditions](#userv1beta1statusconditions)]|conditions||
|**credentials**|[UserV1beta1StatusCredentials](#userv1beta1statuscredentials)|credentials||
|**observedGeneration**|int|observedGeneration is the most recent successful generation observed for this User. It corresponds to the<br />User's generation, which is updated on mutation by the API Server.||
|**username** `required`|str|Provide rabbitmq Username||
### UserV1beta1StatusConditions

user v1beta1 status conditions

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**lastTransitionTime**|str|The last time this Condition status changed.||
|**message**|str|Full text reason for current status of the condition.||
|**reason**|str|One word, camel-case reason for current status of the condition.||
|**status** `required`|str|True, False, or Unknown||
|**type** `required`|str|||
### UserV1beta1StatusCredentials

Provides a reference to a Secret object containing the user credentials.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### Vhost

Vhost is the Schema for the vhosts API

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**apiVersion** `required` `readOnly`|"rabbitmq.com/v1beta1"|APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources|"rabbitmq.com/v1beta1"|
|**kind** `required` `readOnly`|"Vhost"|Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds|"Vhost"|
|**metadata**|[ObjectMeta](#objectmeta)|metadata||
|**spec**|[VhostV1beta1Spec](#vhostv1beta1spec)|spec||
|**status**|[VhostV1beta1Status](#vhostv1beta1status)|status||
### VhostV1beta1RabbitmqClusterReferenceConnectionSecret

Secret contains the http management uri for the RabbitMQ cluster. The Secret must contain the key `uri`, `username` and `password` or operator will error. Have to set either name or connectionSecret, but not both.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**name**|str|Name of the referent.<br />This field is effectively required, but due to backwards compatibility is<br />allowed to be empty. Instances of this type with an empty value here are<br />almost certainly wrong.<br />More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names|""|
### VhostV1beta1Spec

VhostSpec defines the desired state of Vhost

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**defaultQueueType**|"quorum" | "classic" | "stream"|Default queue type for this vhost; can be set to quorum, classic or stream.<br />Supported in RabbitMQ 3.11.12 or above.||
|**deletionPolicy**|"delete" | "retain"|DeletionPolicy defines the behavior of vhost in the RabbitMQ cluster when the corresponding custom resource is deleted.<br />Can be set to 'delete' or 'retain'. Default is 'delete'.|"delete"|
|**limits**|[VhostV1beta1SpecLimits](#vhostv1beta1speclimits)|limits||
|**name** `required`|str|Name of the vhost; see https://www.rabbitmq.com/vhosts.html.||
|**rabbitmqClusterReference** `required`|[VhostV1beta1SpecRabbitmqClusterReference](#vhostv1beta1specrabbitmqclusterreference)|rabbitmq cluster reference||
|**tags**|[str]|tags||
|**tracing**|bool|tracing||
### VhostV1beta1SpecLimits

Limits defines limits to be applied to the vhost. Supported limits include max-connections and max-queues. See https://www.rabbitmq.com/docs/vhosts#limits

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connections**|int|connections||
|**queues**|int|queues||
### VhostV1beta1SpecRabbitmqClusterReference

Reference to the RabbitmqCluster that the vhost will be created in. Required property.

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**connectionSecret**|[VhostV1beta1RabbitmqClusterReferenceConnectionSecret](#vhostv1beta1rabbitmqclusterreferenceconnectionsecret)|connection secret||
|**name**|str|The name of the RabbitMQ cluster to reference.<br />Have to set either name or connectionSecret, but not both.||
|**namespace**|str|The namespace of the RabbitMQ cluster to reference.<br />Defaults to the namespace of the requested resource if omitted.||
### VhostV1beta1Status

VhostStatus defines the observed state of Vhost

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**conditions**|[[VhostV1beta1StatusConditions](#vhostv1beta1statusconditions)]|conditions||
|**observedGeneration**|int|observedGeneration is the most recent successful generation observed for this Vhost. It corresponds to the<br />Vhost's generation, which is updated on mutation by the API Server.||
### VhostV1beta1StatusConditions

vhost v1beta1 status conditions

#### Attributes

| name | type | description | default value |
| --- | --- | --- | --- |
|**lastTransitionTime**|str|The last time this Condition status changed.||
|**message**|str|Full text reason for current status of the condition.||
|**reason**|str|One word, camel-case reason for current status of the condition.||
|**status** `required`|str|True, False, or Unknown||
|**type** `required`|str|||
<!-- Auto generated by kcl-doc tool, please do not edit. -->
