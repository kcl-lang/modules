"""
Generated from the messaging-topology-operator schemareplications CRD by scripts/lib/crd-to-kcl.sh.
DO NOT EDIT: re-run the script to regenerate.
"""
import k8s.apimachinery.pkg.apis.meta.v1

schema SchemaReplication:
    r"""
    SchemaReplication is the Schema for the schemareplications API
    This feature requires Tanzu RabbitMQ with schema replication plugin.
    For more information, see: https://tanzu.vmware.com/rabbitmq and https://www.rabbitmq.com/definitions-standby.html.

    Attributes
    ----------
    apiVersion : str, default is "rabbitmq.com/v1beta1", required
        APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    kind : str, default is "SchemaReplication", required
        Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    metadata : v1.ObjectMeta, default is Undefined, optional
        metadata
    spec : SchemaReplicationV1beta1Spec, default is Undefined, optional
        spec
    status : SchemaReplicationV1beta1Status, default is Undefined, optional
        status
    """

    apiVersion: "rabbitmq.com/v1beta1" = "rabbitmq.com/v1beta1"

    kind: "SchemaReplication" = "SchemaReplication"

    metadata?: v1.ObjectMeta

    spec?: SchemaReplicationV1beta1Spec

    status?: SchemaReplicationV1beta1Status

schema SchemaReplicationV1beta1Status:
    r"""
    SchemaReplicationStatus defines the observed state of SchemaReplication

    Attributes
    ----------
    conditions : [SchemaReplicationV1beta1StatusConditions], default is Undefined, optional
        conditions
    observedGeneration : int, default is Undefined, optional
        observedGeneration is the most recent successful generation observed for this Queue. It corresponds to the
        Queue's generation, which is updated on mutation by the API Server.
    """

    conditions?: [SchemaReplicationV1beta1StatusConditions]

    observedGeneration?: int

schema SchemaReplicationV1beta1StatusConditions:
    r"""
    schema replication v1beta1 status conditions

    Attributes
    ----------
    lastTransitionTime : str, default is Undefined, optional
        The last time this Condition status changed.
    message : str, default is Undefined, optional
        Full text reason for current status of the condition.
    reason : str, default is Undefined, optional
        One word, camel-case reason for current status of the condition.
    status : str, default is Undefined, required
        True, False, or Unknown
    $type : str, default is Undefined, required
        Type indicates the scope of the custom resource status addressed by the condition.
    """

    lastTransitionTime?: str

    message?: str

    reason?: str

    status: str

    $type: str

schema SchemaReplicationV1beta1Spec:
    r"""
    SchemaReplicationSpec defines the desired state of SchemaReplication

    Attributes
    ----------
    endpoints : str, default is Undefined, optional
        endpoints should be one or multiple endpoints separated by ','.
        Must provide either spec.endpoints or endpoints in spec.upstreamSecret.
        When endpoints are provided in both spec.endpoints and spec.upstreamSecret, spec.endpoints takes
        precedence.
    rabbitmqClusterReference : SchemaReplicationV1beta1SpecRabbitmqClusterReference, default is Undefined, required
        rabbitmq cluster reference
    secretBackend : SchemaReplicationV1beta1SpecSecretBackend, default is Undefined, optional
        secret backend
    upstreamSecret : SchemaReplicationV1beta1SpecUpstreamSecret, default is Undefined, optional
        upstream secret
    """

    endpoints?: str

    rabbitmqClusterReference: SchemaReplicationV1beta1SpecRabbitmqClusterReference

    secretBackend?: SchemaReplicationV1beta1SpecSecretBackend

    upstreamSecret?: SchemaReplicationV1beta1SpecUpstreamSecret

schema SchemaReplicationV1beta1SpecUpstreamSecret:
    r"""
    Defines a Secret which contains credentials to be used for schema replication.
    The Secret must contain the keys `username` and `password` in its Data field, or operator will error.
    Have to set either secretBackend.vault.secretPath or spec.upstreamSecret, but not both.

    Attributes
    ----------
    name : str, default is Undefined, optional
        Name of the referent.
        This field is effectively required, but due to backwards compatibility is
        allowed to be empty. Instances of this type with an empty value here are
        almost certainly wrong.
        More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
    """

    name?: str = ""

schema SchemaReplicationV1beta1SpecSecretBackend:
    r"""
    Set to fetch user credentials from K8s external secret stores to be used for schema replication.

    Attributes
    ----------
    vault : SchemaReplicationV1beta1SecretBackendVault, default is Undefined, optional
        vault
    """

    vault?: SchemaReplicationV1beta1SecretBackendVault

schema SchemaReplicationV1beta1SpecRabbitmqClusterReference:
    r"""
    Reference to the RabbitmqCluster that schema replication would be set for. Must be an existing cluster.

    Attributes
    ----------
    connectionSecret : SchemaReplicationV1beta1RabbitmqClusterReferenceConnectionSecret, default is Undefined, optional
        connection secret
    name : str, default is Undefined, optional
        The name of the RabbitMQ cluster to reference.
        Have to set either name or connectionSecret, but not both.
    namespace : str, default is Undefined, optional
        The namespace of the RabbitMQ cluster to reference.
        Defaults to the namespace of the requested resource if omitted.
    """

    connectionSecret?: SchemaReplicationV1beta1RabbitmqClusterReferenceConnectionSecret

    name?: str

    namespace?: str

schema SchemaReplicationV1beta1SecretBackendVault:
    r"""
    schema replication v1beta1 secret backend vault

    Attributes
    ----------
    secretPath : str, default is Undefined, optional
        Path in Vault to access a KV (Key-Value) secret with the fields username and password to be used for replication.
        For example "secret/data/rabbitmq/config".
        Optional; if not provided, username and password will come from upstreamSecret instead.
        Have to set either secretBackend.vault.secretPath or upstreamSecret, but not both.
    """

    secretPath?: str

schema SchemaReplicationV1beta1RabbitmqClusterReferenceConnectionSecret:
    r"""
    Secret contains the http management uri for the RabbitMQ cluster.
    The Secret must contain the key `uri`, `username` and `password` or operator will error.
    Have to set either name or connectionSecret, but not both.

    Attributes
    ----------
    name : str, default is Undefined, optional
        Name of the referent.
        This field is effectively required, but due to backwards compatibility is
        allowed to be empty. Instances of this type with an empty value here are
        almost certainly wrong.
        More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
    """

    name?: str = ""

