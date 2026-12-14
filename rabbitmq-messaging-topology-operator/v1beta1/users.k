"""
Generated from the messaging-topology-operator users CRD by scripts/lib/crd-to-kcl.sh.
DO NOT EDIT: re-run the script to regenerate.
"""
import k8s.apimachinery.pkg.apis.meta.v1

schema User:
    r"""
    User is the Schema for the users API.

    Attributes
    ----------
    apiVersion : str, default is "rabbitmq.com/v1beta1", required
        APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    kind : str, default is "User", required
        Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    metadata : v1.ObjectMeta, default is Undefined, optional
        metadata
    spec : UserV1beta1Spec, default is Undefined, optional
        spec
    status : UserV1beta1Status, default is Undefined, optional
        status
    """

    apiVersion: "rabbitmq.com/v1beta1" = "rabbitmq.com/v1beta1"

    kind: "User" = "User"

    metadata?: v1.ObjectMeta

    spec?: UserV1beta1Spec

    status?: UserV1beta1Status

schema UserV1beta1Status:
    r"""
    Status exposes the observed state of the User object.

    Attributes
    ----------
    conditions : [UserV1beta1StatusConditions], default is Undefined, optional
        conditions
    credentials : UserV1beta1StatusCredentials, default is Undefined, optional
        credentials
    observedGeneration : int, default is Undefined, optional
        observedGeneration is the most recent successful generation observed for this User. It corresponds to the
        User's generation, which is updated on mutation by the API Server.
    username : str, default is Undefined, required
        Provide rabbitmq Username
    """

    conditions?: [UserV1beta1StatusConditions]

    credentials?: UserV1beta1StatusCredentials

    observedGeneration?: int

    username: str

schema UserV1beta1StatusCredentials:
    r"""
    Provides a reference to a Secret object containing the user credentials.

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

schema UserV1beta1StatusConditions:
    r"""
    user v1beta1 status conditions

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

schema UserV1beta1Spec:
    r"""
    Spec configures the desired state of the User object.

    Attributes
    ----------
    importCredentialsSecret : UserV1beta1SpecImportCredentialsSecret, default is Undefined, optional
        import credentials secret
    limits : UserV1beta1SpecLimits, default is Undefined, optional
        limits
    rabbitmqClusterReference : UserV1beta1SpecRabbitmqClusterReference, default is Undefined, required
        rabbitmq cluster reference
    tags : [str], default is Undefined, optional
        List of permissions tags to associate with the user. This determines the level of
        access to the RabbitMQ management UI granted to the user. Omitting this field will
        lead to a user than can still connect to the cluster through messaging protocols,
        but cannot perform any management actions.
        For more information, see https://www.rabbitmq.com/management.html#permissions.
    usernameFromMeta : bool, default is Undefined, optional
        When true, the User's metadata.name is used as the RabbitMQ username and a random password is
        generated. Both are stored in the operator-owned Secret `<metadata.name>-user-credentials`.
        Cannot be set together with importCredentialsSecret. Defaults to false.
    """

    importCredentialsSecret?: UserV1beta1SpecImportCredentialsSecret

    limits?: UserV1beta1SpecLimits

    rabbitmqClusterReference: UserV1beta1SpecRabbitmqClusterReference

    tags?: [str]

    usernameFromMeta?: bool

schema UserV1beta1SpecRabbitmqClusterReference:
    r"""
    Reference to the RabbitmqCluster that the user will be created for. This cluster must
    exist for the User object to be created.

    Attributes
    ----------
    connectionSecret : UserV1beta1RabbitmqClusterReferenceConnectionSecret, default is Undefined, optional
        connection secret
    name : str, default is Undefined, optional
        The name of the RabbitMQ cluster to reference.
        Have to set either name or connectionSecret, but not both.
    namespace : str, default is Undefined, optional
        The namespace of the RabbitMQ cluster to reference.
        Defaults to the namespace of the requested resource if omitted.
    """

    connectionSecret?: UserV1beta1RabbitmqClusterReferenceConnectionSecret

    name?: str

    namespace?: str

schema UserV1beta1SpecLimits:
    r"""
    Limits to apply to a user to restrict the number of connections and channels
    the user can create. These limits can be used as guard rails in environments
    where applications cannot be trusted and monitored in detail, for example,
    when RabbitMQ clusters are offered as a service. See https://www.rabbitmq.com/docs/user-limits.

    Attributes
    ----------
    channels : int, default is Undefined, optional
        Limits how many AMQP 0.9.1 channels the user can open.
    connections : int, default is Undefined, optional
        Limits how many connections the user can open.
    """

    channels?: int

    connections?: int

schema UserV1beta1SpecImportCredentialsSecret:
    r"""
    Defines a Secret containing the credentials for the User. If this field is omitted, random a username and
    password will be generated. The Secret must have the following keys in its Data field:

     * `username` – Must be present or the import will fail.
     * `passwordHash` – The SHA-512 hash of the password. If the hash is an empty string, a passwordless user
       will be created. For more information, see https://www.rabbitmq.com/docs/passwords.
     * `password` – Plain-text password. Will be used only if the `passwordHash` key is missing.

    The Operator watches this Secret and re-syncs the User's credentials to RabbitMQ whenever it changes,
    so updating the Secret's `password`/`passwordHash` rotates the User's password.

    To only choose the username and have the Operator generate the password, set `usernameFromMeta` instead.
    Cannot be set together with `usernameFromMeta`.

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

schema UserV1beta1RabbitmqClusterReferenceConnectionSecret:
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

