"""
Generated from the messaging-topology-operator federations CRD by scripts/lib/crd-to-kcl.sh.
DO NOT EDIT: re-run the script to regenerate.
"""
import k8s.apimachinery.pkg.apis.meta.v1

schema Federation:
    r"""
    Federation is the Schema for the federations API

    Attributes
    ----------
    apiVersion : str, default is "rabbitmq.com/v1beta1", required
        APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    kind : str, default is "Federation", required
        Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    metadata : v1.ObjectMeta, default is Undefined, optional
        metadata
    spec : FederationV1beta1Spec, default is Undefined, optional
        spec
    status : FederationV1beta1Status, default is Undefined, optional
        status
    """

    apiVersion: "rabbitmq.com/v1beta1" = "rabbitmq.com/v1beta1"

    kind: "Federation" = "Federation"

    metadata?: v1.ObjectMeta

    spec?: FederationV1beta1Spec

    status?: FederationV1beta1Status

schema FederationV1beta1Status:
    r"""
    FederationStatus defines the observed state of Federation

    Attributes
    ----------
    conditions : [FederationV1beta1StatusConditions], default is Undefined, optional
        conditions
    observedGeneration : int, default is Undefined, optional
        observedGeneration is the most recent successful generation observed for this Federation. It corresponds to the
        Federation's generation, which is updated on mutation by the API Server.
    """

    conditions?: [FederationV1beta1StatusConditions]

    observedGeneration?: int

schema FederationV1beta1StatusConditions:
    r"""
    federation v1beta1 status conditions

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

schema FederationV1beta1Spec:
    r"""
    FederationSpec defines the desired state of Federation
    For how to configure federation upstreams, see: https://www.rabbitmq.com/federation-reference.html.

    Attributes
    ----------
    ackMode : str, default is Undefined, optional
        ack mode
    deletionPolicy : str, default is "delete", optional
        DeletionPolicy defines the behavior of federation in the RabbitMQ cluster when the corresponding custom resource is deleted.
        Can be set to 'delete' or 'retain'. Default is 'delete'.
    exchange : str, default is Undefined, optional
        exchange
    expires : int, default is Undefined, optional
        expires
    maxHops : int, default is Undefined, optional
        max hops
    messageTTL : int, default is Undefined, optional
        message TTL
    name : str, default is Undefined, required
        Required property; cannot be updated
    "prefetch-count" : int, default is Undefined, optional
        prefetch count
    queue : str, default is Undefined, optional
        queue
    queueType : str, default is Undefined, optional
        The queue type of the internal upstream queue used by exchange federation.
        Defaults to classic (a single replica queue type). Set to quorum to use a replicated queue type.
        Changing the queue type will delete and recreate the upstream queue by default.
        This may lead to messages getting lost or not routed anywhere during the re-declaration.
        To avoid that, set resource-cleanup-mode key to never.
        This requires manually deleting the old upstream queue so that it can be recreated with the new type.
    rabbitmqClusterReference : FederationV1beta1SpecRabbitmqClusterReference, default is Undefined, required
        rabbitmq cluster reference
    reconnectDelay : int, default is 1, optional
        Time in seconds to wait before reconnecting after a federation link goes down.
        Defaults to 1, matching the RabbitMQ default. Setting this to 0 reconnects with no
        delay, which can produce a reconnection storm against an unavailable upstream.
    resourceCleanupMode : str, default is Undefined, optional
        Whether to delete the internal upstream queue when federation links stop.
        By default, the internal upstream queue is deleted immediately when a federation link stops.
        Set to never to keep the upstream queue around and collect messages even when changing federation configuration.
    trustUserId : bool, default is Undefined, optional
        trust user Id
    uriSecret : FederationV1beta1SpecURISecret, default is Undefined, required
        uri secret
    vhost : str, default is "/", optional
        Default to vhost '/'; cannot be updated
    """

    ackMode?: "on-confirm" | "on-publish" | "no-ack"

    deletionPolicy?: "delete" | "retain" = "delete"

    exchange?: str

    expires?: int

    maxHops?: int

    messageTTL?: int

    name: str

    "prefetch-count"?: int

    queue?: str

    queueType?: "classic" | "quorum"

    rabbitmqClusterReference: FederationV1beta1SpecRabbitmqClusterReference

    reconnectDelay?: int = 1

    resourceCleanupMode?: "default" | "never"

    trustUserId?: bool

    uriSecret: FederationV1beta1SpecURISecret

    vhost?: str = "/"

schema FederationV1beta1SpecURISecret:
    r"""
    Secret contains the AMQP URI(s) for the upstream.
    The Secret must contain the key `uri` or operator will error.
    `uri` should be one or multiple uris separated by ','.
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

schema FederationV1beta1SpecRabbitmqClusterReference:
    r"""
    Reference to the RabbitmqCluster that this federation upstream will be created in.
    Required property.

    Attributes
    ----------
    connectionSecret : FederationV1beta1RabbitmqClusterReferenceConnectionSecret, default is Undefined, optional
        connection secret
    name : str, default is Undefined, optional
        The name of the RabbitMQ cluster to reference.
        Have to set either name or connectionSecret, but not both.
    namespace : str, default is Undefined, optional
        The namespace of the RabbitMQ cluster to reference.
        Defaults to the namespace of the requested resource if omitted.
    """

    connectionSecret?: FederationV1beta1RabbitmqClusterReferenceConnectionSecret

    name?: str

    namespace?: str

schema FederationV1beta1RabbitmqClusterReferenceConnectionSecret:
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

