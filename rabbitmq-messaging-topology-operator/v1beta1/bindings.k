"""
Generated from the messaging-topology-operator bindings CRD by ./lib/crd-to-kcl.sh.
DO NOT EDIT: re-run `fetcht-and-convert-messaging-topology-crds.sh .` to regenerate.
"""
import k8s.apimachinery.pkg.apis.meta.v1

schema Binding:
    r"""
    Binding is the Schema for the bindings API

    Attributes
    ----------
    apiVersion : str, default is "rabbitmq.com/v1beta1", required
        APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    kind : str, default is "Binding", required
        Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    metadata : v1.ObjectMeta, default is Undefined, optional
        metadata
    spec : BindingV1beta1Spec, default is Undefined, optional
        spec
    status : BindingV1beta1Status, default is Undefined, optional
        status
    """

    apiVersion: "rabbitmq.com/v1beta1" = "rabbitmq.com/v1beta1"

    kind: "Binding" = "Binding"

    metadata?: v1.ObjectMeta

    spec?: BindingV1beta1Spec

    status?: BindingV1beta1Status

schema BindingV1beta1Status:
    r"""
    BindingStatus defines the observed state of Binding

    Attributes
    ----------
    conditions : [BindingV1beta1StatusConditions], default is Undefined, optional
        conditions
    observedGeneration : int, default is Undefined, optional
        observedGeneration is the most recent successful generation observed for this Binding. It corresponds to the
        Binding's generation, which is updated on mutation by the API Server.
    """

    conditions?: [BindingV1beta1StatusConditions]

    observedGeneration?: int

schema BindingV1beta1StatusConditions:
    r"""
    binding v1beta1 status conditions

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

schema BindingV1beta1Spec:
    r"""
    BindingSpec defines the desired state of Binding

    Attributes
    ----------
    arguments : any, default is Undefined, optional
        Cannot be updated
    destination : str, default is Undefined, optional
        Cannot be updated
    destinationType : str, default is Undefined, optional
        Cannot be updated
    rabbitmqClusterReference : BindingV1beta1SpecRabbitmqClusterReference, default is Undefined, required
        rabbitmq cluster reference
    routingKey : str, default is Undefined, optional
        Cannot be updated
    source : str, default is Undefined, optional
        Cannot be updated
    vhost : str, default is "/", optional
        Default to vhost '/'; cannot be updated
    """

    arguments?: any

    destination?: str

    destinationType?: "exchange" | "queue"

    rabbitmqClusterReference: BindingV1beta1SpecRabbitmqClusterReference

    routingKey?: str

    source?: str

    vhost?: str = "/"

schema BindingV1beta1SpecRabbitmqClusterReference:
    r"""
    Reference to the RabbitmqCluster that the binding will be created in.
    Required property.

    Attributes
    ----------
    connectionSecret : BindingV1beta1RabbitmqClusterReferenceConnectionSecret, default is Undefined, optional
        connection secret
    name : str, default is Undefined, optional
        The name of the RabbitMQ cluster to reference.
        Have to set either name or connectionSecret, but not both.
    namespace : str, default is Undefined, optional
        The namespace of the RabbitMQ cluster to reference.
        Defaults to the namespace of the requested resource if omitted.
    """

    connectionSecret?: BindingV1beta1RabbitmqClusterReferenceConnectionSecret

    name?: str

    namespace?: str

schema BindingV1beta1RabbitmqClusterReferenceConnectionSecret:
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

