"""
Generated from the messaging-topology-operator shovels CRD by scripts/lib/crd-to-kcl.sh.
DO NOT EDIT: re-run the script to regenerate.
"""
import k8s.apimachinery.pkg.apis.meta.v1

schema Shovel:
    r"""
    Shovel is the Schema for the shovels API

    Attributes
    ----------
    apiVersion : str, default is "rabbitmq.com/v1beta1", required
        APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    kind : str, default is "Shovel", required
        Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    metadata : v1.ObjectMeta, default is Undefined, optional
        metadata
    spec : ShovelV1beta1Spec, default is Undefined, optional
        spec
    status : ShovelV1beta1Status, default is Undefined, optional
        status
    """

    apiVersion: "rabbitmq.com/v1beta1" = "rabbitmq.com/v1beta1"

    kind: "Shovel" = "Shovel"

    metadata?: v1.ObjectMeta

    spec?: ShovelV1beta1Spec

    status?: ShovelV1beta1Status

schema ShovelV1beta1Status:
    r"""
    ShovelStatus defines the observed state of Shovel

    Attributes
    ----------
    conditions : [ShovelV1beta1StatusConditions], default is Undefined, optional
        conditions
    observedGeneration : int, default is Undefined, optional
        observedGeneration is the most recent successful generation observed for this Shovel. It corresponds to the
        Shovel's generation, which is updated on mutation by the API Server.
    """

    conditions?: [ShovelV1beta1StatusConditions]

    observedGeneration?: int

schema ShovelV1beta1StatusConditions:
    r"""
    shovel v1beta1 status conditions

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

schema ShovelV1beta1Spec:
    r"""
    ShovelSpec defines the desired state of Shovel
    For how to configure Shovel, see: https://www.rabbitmq.com/shovel.html.

    Attributes
    ----------
    ackMode : str, default is Undefined, optional
        ack mode
    addForwardHeaders : bool, default is Undefined, optional
        add forward headers
    deleteAfter : str, default is Undefined, optional
        delete after
    deletionPolicy : str, default is "delete", optional
        DeletionPolicy defines the behavior of shovel in the RabbitMQ cluster when the corresponding custom resource is deleted.
        Can be set to 'delete' or 'retain'. Default is 'delete'.
    destAddForwardHeaders : bool, default is Undefined, optional
        dest add forward headers
    destAddTimestampHeader : bool, default is Undefined, optional
        dest add timestamp header
    destAddress : str, default is Undefined, optional
        amqp10 configuration; required if destProtocol is amqp10
    destApplicationProperties : any, default is Undefined, optional
        amqp10 configuration
    destExchange : str, default is Undefined, optional
        amqp091 configuration
    destExchangeKey : str, default is Undefined, optional
        amqp091 configuration
    destMessageAnnotations : any, default is Undefined, optional
        amqp10 configuration
    destProperties : any, default is Undefined, optional
        amqp10 configuration
    destProtocol : str, default is Undefined, optional
        dest protocol
    destPublishProperties : any, default is Undefined, optional
        amqp091 configuration
    destQueue : str, default is Undefined, optional
        amqp091 configuration
    destQueueArgs : any, default is Undefined, optional
        dest queue args
    name : str, default is Undefined, required
        Required property; cannot be updated
    prefetchCount : int, default is Undefined, optional
        prefetch count
    rabbitmqClusterReference : ShovelV1beta1SpecRabbitmqClusterReference, default is Undefined, required
        rabbitmq cluster reference
    reconnectDelay : int, default is Undefined, optional
        reconnect delay
    srcAddress : str, default is Undefined, optional
        amqp10 configuration; required if srcProtocol is amqp10
    srcConsumerArgs : any, default is Undefined, optional
        amqp091 configuration
    srcDeleteAfter : str, default is Undefined, optional
        src delete after
    srcExchange : str, default is Undefined, optional
        amqp091 configuration
    srcExchangeKey : str, default is Undefined, optional
        amqp091 configuration
    srcPrefetchCount : int, default is Undefined, optional
        src prefetch count
    srcProtocol : str, default is Undefined, optional
        src protocol
    srcQueue : str, default is Undefined, optional
        amqp091 configuration
    srcQueueArgs : any, default is Undefined, optional
        src queue args
    uriSecret : ShovelV1beta1SpecURISecret, default is Undefined, required
        uri secret
    vhost : str, default is "/", optional
        Default to vhost '/'; cannot be updated
    """

    ackMode?: "on-confirm" | "on-publish" | "no-ack"

    addForwardHeaders?: bool

    deleteAfter?: str

    deletionPolicy?: "delete" | "retain" = "delete"

    destAddForwardHeaders?: bool

    destAddTimestampHeader?: bool

    destAddress?: str

    destApplicationProperties?: any

    destExchange?: str

    destExchangeKey?: str

    destMessageAnnotations?: any

    destProperties?: any

    destProtocol?: "amqp091" | "amqp10"

    destPublishProperties?: any

    destQueue?: str

    destQueueArgs?: any

    name: str

    prefetchCount?: int

    rabbitmqClusterReference: ShovelV1beta1SpecRabbitmqClusterReference

    reconnectDelay?: int

    srcAddress?: str

    srcConsumerArgs?: any

    srcDeleteAfter?: str

    srcExchange?: str

    srcExchangeKey?: str

    srcPrefetchCount?: int

    srcProtocol?: "amqp091" | "amqp10"

    srcQueue?: str

    srcQueueArgs?: any

    uriSecret: ShovelV1beta1SpecURISecret

    vhost?: str = "/"

schema ShovelV1beta1SpecURISecret:
    r"""
    Secret contains the AMQP URI(s) to configure Shovel destination and source.
    The Secret must contain the key `destUri` and `srcUri` or operator will error.
    Both fields should be one or multiple uris separated by ','.
    Required property.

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

schema ShovelV1beta1SpecRabbitmqClusterReference:
    r"""
    Reference to the RabbitmqCluster that this Shovel will be created in.
    Required property.

    Attributes
    ----------
    connectionSecret : ShovelV1beta1RabbitmqClusterReferenceConnectionSecret, default is Undefined, optional
        connection secret
    name : str, default is Undefined, optional
        The name of the RabbitMQ cluster to reference.
        Have to set either name or connectionSecret, but not both.
    namespace : str, default is Undefined, optional
        The namespace of the RabbitMQ cluster to reference.
        Defaults to the namespace of the requested resource if omitted.
    """

    connectionSecret?: ShovelV1beta1RabbitmqClusterReferenceConnectionSecret

    name?: str

    namespace?: str

schema ShovelV1beta1RabbitmqClusterReferenceConnectionSecret:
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

