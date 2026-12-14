"""
Generated from the messaging-topology-operator superstreams CRD by scripts/lib/crd-to-kcl.sh.
DO NOT EDIT: re-run the script to regenerate.
"""
import k8s.apimachinery.pkg.apis.meta.v1

schema SuperStream:
    r"""
    SuperStream is the Schema for the queues API

    Attributes
    ----------
    apiVersion : str, default is "rabbitmq.com/v1alpha1", required
        APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    kind : str, default is "SuperStream", required
        Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    metadata : v1.ObjectMeta, default is Undefined, optional
        metadata
    spec : SuperStreamV1alpha1Spec, default is Undefined, optional
        spec
    status : SuperStreamV1alpha1Status, default is Undefined, optional
        status
    """

    apiVersion: "rabbitmq.com/v1alpha1" = "rabbitmq.com/v1alpha1"

    kind: "SuperStream" = "SuperStream"

    metadata?: v1.ObjectMeta

    spec?: SuperStreamV1alpha1Spec

    status?: SuperStreamV1alpha1Status

schema SuperStreamV1alpha1Status:
    r"""
    SuperStreamStatus defines the observed state of SuperStream

    Attributes
    ----------
    conditions : [SuperStreamV1alpha1StatusConditions], default is Undefined, optional
        conditions
    observedGeneration : int, default is Undefined, optional
        observedGeneration is the most recent successful generation observed for this SuperStream. It corresponds to the
        SuperStream's generation, which is updated on mutation by the API Server.
    partitions : [str], default is Undefined, optional
        Partitions are a list of the stream queue names which form the partitions of this SuperStream.
    """

    conditions?: [SuperStreamV1alpha1StatusConditions]

    observedGeneration?: int

    partitions?: [str]

schema SuperStreamV1alpha1StatusConditions:
    r"""
    super stream v1alpha1 status conditions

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

schema SuperStreamV1alpha1Spec:
    r"""
    SuperStreamSpec defines the desired state of SuperStream

    Attributes
    ----------
    name : str, default is Undefined, required
        Name of the queue; required property.
    partitions : int, default is 3, optional
        Number of partitions to create within this super stream.
        Defaults to '3'.
    rabbitmqClusterReference : SuperStreamV1alpha1SpecRabbitmqClusterReference, default is Undefined, required
        rabbitmq cluster reference
    routingKeys : [str], default is Undefined, optional
        Routing keys to use for each of the partitions in the SuperStream
        If unset, the routing keys for the partitions will be set to the index of the partitions
    vhost : str, default is "/", optional
        Default to vhost '/'; cannot be updated
    """

    name: str

    partitions?: int = 3

    rabbitmqClusterReference: SuperStreamV1alpha1SpecRabbitmqClusterReference

    routingKeys?: [str]

    vhost?: str = "/"

schema SuperStreamV1alpha1SpecRabbitmqClusterReference:
    r"""
    Reference to the RabbitmqCluster that the SuperStream will be created in.
    Required property.

    Attributes
    ----------
    connectionSecret : SuperStreamV1alpha1RabbitmqClusterReferenceConnectionSecret, default is Undefined, optional
        connection secret
    name : str, default is Undefined, optional
        The name of the RabbitMQ cluster to reference.
        Have to set either name or connectionSecret, but not both.
    namespace : str, default is Undefined, optional
        The namespace of the RabbitMQ cluster to reference.
        Defaults to the namespace of the requested resource if omitted.
    """

    connectionSecret?: SuperStreamV1alpha1RabbitmqClusterReferenceConnectionSecret

    name?: str

    namespace?: str

schema SuperStreamV1alpha1RabbitmqClusterReferenceConnectionSecret:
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

