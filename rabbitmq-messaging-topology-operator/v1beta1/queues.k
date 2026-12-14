"""
Generated from the messaging-topology-operator queues CRD by scripts/lib/crd-to-kcl.sh.
DO NOT EDIT: re-run the script to regenerate.
"""
import k8s.apimachinery.pkg.apis.meta.v1

schema Queue:
    r"""
    Queue is the Schema for the queues API

    Attributes
    ----------
    apiVersion : str, default is "rabbitmq.com/v1beta1", required
        APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    kind : str, default is "Queue", required
        Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    metadata : v1.ObjectMeta, default is Undefined, optional
        metadata
    spec : QueueV1beta1Spec, default is Undefined, optional
        spec
    status : QueueV1beta1Status, default is Undefined, optional
        status
    """

    apiVersion: "rabbitmq.com/v1beta1" = "rabbitmq.com/v1beta1"

    kind: "Queue" = "Queue"

    metadata?: v1.ObjectMeta

    spec?: QueueV1beta1Spec

    status?: QueueV1beta1Status

schema QueueV1beta1Status:
    r"""
    QueueStatus defines the observed state of Queue

    Attributes
    ----------
    conditions : [QueueV1beta1StatusConditions], default is Undefined, optional
        conditions
    observedGeneration : int, default is Undefined, optional
        observedGeneration is the most recent successful generation observed for this Queue. It corresponds to the
        Queue's generation, which is updated on mutation by the API Server.
    """

    conditions?: [QueueV1beta1StatusConditions]

    observedGeneration?: int

schema QueueV1beta1StatusConditions:
    r"""
    queue v1beta1 status conditions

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

schema QueueV1beta1Spec:
    r"""
    QueueSpec defines the desired state of Queue

    Attributes
    ----------
    arguments : any, default is Undefined, optional
        Queue arguments in the format of KEY: VALUE. e.g. x-delivery-limit: 10000.
        Configuring queues through arguments is not recommended because they cannot be updated once set; we recommend configuring queues through policies instead.
    autoDelete : bool, default is Undefined, optional
        when set to true, queues that have had at least one consumer before are deleted after the last consumer unsubscribes.
    deleteIfEmpty : bool, default is Undefined, optional
        when set to true, queues are deleted only if empty.
    deleteIfUnused : bool, default is Undefined, optional
        when set to true, queues are delete only if they have no consumer.
    deletionPolicy : str, default is "delete", optional
        DeletionPolicy defines the behavior of queue in the RabbitMQ cluster when the corresponding custom resource is deleted.
        Can be set to 'delete' or 'retain'. Default is 'delete'.
    durable : bool, default is Undefined, optional
        When set to false queues does not survive server restart.
    name : str, default is Undefined, required
        Name of the queue; required property.
    rabbitmqClusterReference : QueueV1beta1SpecRabbitmqClusterReference, default is Undefined, required
        rabbitmq cluster reference
    $type : str, default is Undefined, optional
        type
    vhost : str, default is "/", optional
        Default to vhost '/'
    """

    arguments?: any

    autoDelete?: bool

    deleteIfEmpty?: bool

    deleteIfUnused?: bool

    deletionPolicy?: "delete" | "retain" = "delete"

    durable?: bool

    name: str

    rabbitmqClusterReference: QueueV1beta1SpecRabbitmqClusterReference

    $type?: str

    vhost?: str = "/"

schema QueueV1beta1SpecRabbitmqClusterReference:
    r"""
    Reference to the RabbitmqCluster that the queue will be created in.
    Required property.

    Attributes
    ----------
    connectionSecret : QueueV1beta1RabbitmqClusterReferenceConnectionSecret, default is Undefined, optional
        connection secret
    name : str, default is Undefined, optional
        The name of the RabbitMQ cluster to reference.
        Have to set either name or connectionSecret, but not both.
    namespace : str, default is Undefined, optional
        The namespace of the RabbitMQ cluster to reference.
        Defaults to the namespace of the requested resource if omitted.
    """

    connectionSecret?: QueueV1beta1RabbitmqClusterReferenceConnectionSecret

    name?: str

    namespace?: str

schema QueueV1beta1RabbitmqClusterReferenceConnectionSecret:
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

