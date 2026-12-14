"""
Generated from the messaging-topology-operator vhosts CRD by scripts/lib/crd-to-kcl.sh.
DO NOT EDIT: re-run the script to regenerate.
"""
import k8s.apimachinery.pkg.apis.meta.v1

schema Vhost:
    r"""
    Vhost is the Schema for the vhosts API

    Attributes
    ----------
    apiVersion : str, default is "rabbitmq.com/v1beta1", required
        APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    kind : str, default is "Vhost", required
        Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    metadata : v1.ObjectMeta, default is Undefined, optional
        metadata
    spec : VhostV1beta1Spec, default is Undefined, optional
        spec
    status : VhostV1beta1Status, default is Undefined, optional
        status
    """

    apiVersion: "rabbitmq.com/v1beta1" = "rabbitmq.com/v1beta1"

    kind: "Vhost" = "Vhost"

    metadata?: v1.ObjectMeta

    spec?: VhostV1beta1Spec

    status?: VhostV1beta1Status

schema VhostV1beta1Status:
    r"""
    VhostStatus defines the observed state of Vhost

    Attributes
    ----------
    conditions : [VhostV1beta1StatusConditions], default is Undefined, optional
        conditions
    observedGeneration : int, default is Undefined, optional
        observedGeneration is the most recent successful generation observed for this Vhost. It corresponds to the
        Vhost's generation, which is updated on mutation by the API Server.
    """

    conditions?: [VhostV1beta1StatusConditions]

    observedGeneration?: int

schema VhostV1beta1StatusConditions:
    r"""
    vhost v1beta1 status conditions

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

schema VhostV1beta1Spec:
    r"""
    VhostSpec defines the desired state of Vhost

    Attributes
    ----------
    defaultQueueType : str, default is Undefined, optional
        Default queue type for this vhost; can be set to quorum, classic or stream.
        Supported in RabbitMQ 3.11.12 or above.
    deletionPolicy : str, default is "delete", optional
        DeletionPolicy defines the behavior of vhost in the RabbitMQ cluster when the corresponding custom resource is deleted.
        Can be set to 'delete' or 'retain'. Default is 'delete'.
    limits : VhostV1beta1SpecLimits, default is Undefined, optional
        limits
    name : str, default is Undefined, required
        Name of the vhost; see https://www.rabbitmq.com/vhosts.html.
    rabbitmqClusterReference : VhostV1beta1SpecRabbitmqClusterReference, default is Undefined, required
        rabbitmq cluster reference
    tags : [str], default is Undefined, optional
        tags
    tracing : bool, default is Undefined, optional
        tracing
    """

    defaultQueueType?: "quorum" | "classic" | "stream"

    deletionPolicy?: "delete" | "retain" = "delete"

    limits?: VhostV1beta1SpecLimits

    name: str

    rabbitmqClusterReference: VhostV1beta1SpecRabbitmqClusterReference

    tags?: [str]

    tracing?: bool

schema VhostV1beta1SpecRabbitmqClusterReference:
    r"""
    Reference to the RabbitmqCluster that the vhost will be created in.
    Required property.

    Attributes
    ----------
    connectionSecret : VhostV1beta1RabbitmqClusterReferenceConnectionSecret, default is Undefined, optional
        connection secret
    name : str, default is Undefined, optional
        The name of the RabbitMQ cluster to reference.
        Have to set either name or connectionSecret, but not both.
    namespace : str, default is Undefined, optional
        The namespace of the RabbitMQ cluster to reference.
        Defaults to the namespace of the requested resource if omitted.
    """

    connectionSecret?: VhostV1beta1RabbitmqClusterReferenceConnectionSecret

    name?: str

    namespace?: str

schema VhostV1beta1SpecLimits:
    r"""
    Limits defines limits to be applied to the vhost.
    Supported limits include max-connections and max-queues.
    See https://www.rabbitmq.com/docs/vhosts#limits

    Attributes
    ----------
    connections : int, default is Undefined, optional
        connections
    queues : int, default is Undefined, optional
        queues
    """

    connections?: int

    queues?: int

schema VhostV1beta1RabbitmqClusterReferenceConnectionSecret:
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

