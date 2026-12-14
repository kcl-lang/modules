"""
Generated from the cluster-operator rabbitmqclusters CRD by ./lib/crd-to-kcl.sh.
DO NOT EDIT: re-run `fetch-and-convert-cluster-operator-crds.sh .` to regenerate.
"""
import k8s.apimachinery.pkg.apis.meta.v1
import regex

schema RabbitmqCluster:
    r"""
    RabbitmqCluster is the Schema for the RabbitmqCluster API. Each instance of this object
    corresponds to a single RabbitMQ cluster.

    Attributes
    ----------
    apiVersion : str, default is "rabbitmq.com/v1beta1", required
        APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    kind : str, default is "RabbitmqCluster", required
        Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    metadata : v1.ObjectMeta, default is Undefined, optional
        metadata
    spec : RabbitmqClusterV1beta1Spec, default is Undefined, optional
        spec
    status : RabbitmqClusterV1beta1Status, default is Undefined, optional
        status
    """

    apiVersion: "rabbitmq.com/v1beta1" = "rabbitmq.com/v1beta1"

    kind: "RabbitmqCluster" = "RabbitmqCluster"

    metadata?: v1.ObjectMeta

    spec?: RabbitmqClusterV1beta1Spec

    status?: RabbitmqClusterV1beta1Status

schema RabbitmqClusterV1beta1VolumesVsphereVolume:
    r"""
    rabbitmq cluster v1beta1 volumes vsphere volume

    Attributes
    ----------
    fsType : str, default is Undefined, optional
        fs type
    storagePolicyID : str, default is Undefined, optional
        storage policy ID
    storagePolicyName : str, default is Undefined, optional
        storage policy name
    volumePath : str, default is Undefined, required
        volume path
    """

    fsType?: str

    storagePolicyID?: str

    storagePolicyName?: str

    volumePath: str

schema RabbitmqClusterV1beta1VolumesStorageos:
    r"""
    rabbitmq cluster v1beta1 volumes storageos

    Attributes
    ----------
    fsType : str, default is Undefined, optional
        fs type
    readOnly : bool, default is Undefined, optional
        read only
    secretRef : RabbitmqClusterV1beta1StorageosSecretRef, default is Undefined, optional
        secret ref
    volumeName : str, default is Undefined, optional
        volume name
    volumeNamespace : str, default is Undefined, optional
        volume namespace
    """

    fsType?: str

    readOnly?: bool

    secretRef?: RabbitmqClusterV1beta1StorageosSecretRef

    volumeName?: str

    volumeNamespace?: str

schema RabbitmqClusterV1beta1VolumesSecret:
    r"""
    rabbitmq cluster v1beta1 volumes secret

    Attributes
    ----------
    defaultMode : int, default is Undefined, optional
        default mode
    defaultUser : int, default is Undefined, optional
        default user
    items : [RabbitmqClusterV1beta1SpecVolumesSecret], default is Undefined, optional
        items
    optional : bool, default is Undefined, optional
        optional
    secretName : str, default is Undefined, optional
        secret name
    """

    defaultMode?: int

    defaultUser?: int

    items?: [RabbitmqClusterV1beta1SpecVolumesSecret]

    optional?: bool

    secretName?: str

schema RabbitmqClusterV1beta1VolumesScaleIO:
    r"""
    rabbitmq cluster v1beta1 volumes scale i o

    Attributes
    ----------
    fsType : str, default is "xfs", optional
        fs type
    gateway : str, default is Undefined, required
        gateway
    protectionDomain : str, default is Undefined, optional
        protection domain
    readOnly : bool, default is Undefined, optional
        read only
    secretRef : RabbitmqClusterV1beta1ScaleIOSecretRef, default is Undefined, required
        secret ref
    sslEnabled : bool, default is Undefined, optional
        ssl enabled
    storageMode : str, default is "ThinProvisioned", optional
        storage mode
    storagePool : str, default is Undefined, optional
        storage pool
    system : str, default is Undefined, required
        system
    volumeName : str, default is Undefined, optional
        volume name
    """

    fsType?: str = "xfs"

    gateway: str

    protectionDomain?: str

    readOnly?: bool

    secretRef: RabbitmqClusterV1beta1ScaleIOSecretRef

    sslEnabled?: bool

    storageMode?: str = "ThinProvisioned"

    storagePool?: str

    system: str

    volumeName?: str

schema RabbitmqClusterV1beta1VolumesRbd:
    r"""
    rabbitmq cluster v1beta1 volumes rbd

    Attributes
    ----------
    fsType : str, default is Undefined, optional
        fs type
    image : str, default is Undefined, required
        image
    keyring : str, default is "/etc/ceph/keyring", optional
        keyring
    monitors : [str], default is Undefined, required
        monitors
    pool : str, default is "rbd", optional
        pool
    readOnly : bool, default is Undefined, optional
        read only
    secretRef : RabbitmqClusterV1beta1RbdSecretRef, default is Undefined, optional
        secret ref
    user : str, default is "admin", optional
        user
    """

    fsType?: str

    image: str

    keyring?: str = "/etc/ceph/keyring"

    monitors: [str]

    pool?: str = "rbd"

    readOnly?: bool

    secretRef?: RabbitmqClusterV1beta1RbdSecretRef

    user?: str = "admin"

schema RabbitmqClusterV1beta1VolumesQuobyte:
    r"""
    rabbitmq cluster v1beta1 volumes quobyte

    Attributes
    ----------
    group : str, default is Undefined, optional
        group
    readOnly : bool, default is Undefined, optional
        read only
    registry : str, default is Undefined, required
        registry
    tenant : str, default is Undefined, optional
        tenant
    user : str, default is Undefined, optional
        user
    volume : str, default is Undefined, required
        volume
    """

    group?: str

    readOnly?: bool

    registry: str

    tenant?: str

    user?: str

    volume: str

schema RabbitmqClusterV1beta1VolumesProjected:
    r"""
    rabbitmq cluster v1beta1 volumes projected

    Attributes
    ----------
    defaultMode : int, default is Undefined, optional
        default mode
    defaultUser : int, default is Undefined, optional
        default user
    sources : [RabbitmqClusterV1beta1ProjectedSources], default is Undefined, optional
        sources
    """

    defaultMode?: int

    defaultUser?: int

    sources?: [RabbitmqClusterV1beta1ProjectedSources]

schema RabbitmqClusterV1beta1VolumesPortworxVolume:
    r"""
    rabbitmq cluster v1beta1 volumes portworx volume

    Attributes
    ----------
    fsType : str, default is Undefined, optional
        fs type
    readOnly : bool, default is Undefined, optional
        read only
    volumeID : str, default is Undefined, required
        volume ID
    """

    fsType?: str

    readOnly?: bool

    volumeID: str

schema RabbitmqClusterV1beta1VolumesPhotonPersistentDisk:
    r"""
    rabbitmq cluster v1beta1 volumes photon persistent disk

    Attributes
    ----------
    fsType : str, default is Undefined, optional
        fs type
    pdID : str, default is Undefined, required
        pd ID
    """

    fsType?: str

    pdID: str

schema RabbitmqClusterV1beta1VolumesPersistentVolumeClaim:
    r"""
    rabbitmq cluster v1beta1 volumes persistent volume claim

    Attributes
    ----------
    claimName : str, default is Undefined, required
        claim name
    readOnly : bool, default is Undefined, optional
        read only
    """

    claimName: str

    readOnly?: bool

schema RabbitmqClusterV1beta1VolumesNfs:
    r"""
    rabbitmq cluster v1beta1 volumes nfs

    Attributes
    ----------
    path : str, default is Undefined, required
        path
    readOnly : bool, default is Undefined, optional
        read only
    server : str, default is Undefined, required
        server
    """

    path: str

    readOnly?: bool

    server: str

schema RabbitmqClusterV1beta1VolumesIscsi:
    r"""
    rabbitmq cluster v1beta1 volumes iscsi

    Attributes
    ----------
    chapAuthDiscovery : bool, default is Undefined, optional
        chap auth discovery
    chapAuthSession : bool, default is Undefined, optional
        chap auth session
    fsType : str, default is Undefined, optional
        fs type
    initiatorName : str, default is Undefined, optional
        initiator name
    iqn : str, default is Undefined, required
        iqn
    iscsiInterface : str, default is "default", optional
        iscsi interface
    lun : int, default is Undefined, required
        lun
    portals : [str], default is Undefined, optional
        portals
    readOnly : bool, default is Undefined, optional
        read only
    secretRef : RabbitmqClusterV1beta1IscsiSecretRef, default is Undefined, optional
        secret ref
    targetPortal : str, default is Undefined, required
        target portal
    """

    chapAuthDiscovery?: bool

    chapAuthSession?: bool

    fsType?: str

    initiatorName?: str

    iqn: str

    iscsiInterface?: str = "default"

    lun: int

    portals?: [str]

    readOnly?: bool

    secretRef?: RabbitmqClusterV1beta1IscsiSecretRef

    targetPortal: str

schema RabbitmqClusterV1beta1VolumesImage:
    r"""
    rabbitmq cluster v1beta1 volumes image

    Attributes
    ----------
    pullPolicy : str, default is Undefined, optional
        pull policy
    reference : str, default is Undefined, optional
        reference
    """

    pullPolicy?: str

    reference?: str

schema RabbitmqClusterV1beta1VolumesHostPath:
    r"""
    rabbitmq cluster v1beta1 volumes host path

    Attributes
    ----------
    path : str, default is Undefined, required
        path
    $type : str, default is Undefined, optional
        type
    """

    path: str

    $type?: str

schema RabbitmqClusterV1beta1VolumesGlusterfs:
    r"""
    rabbitmq cluster v1beta1 volumes glusterfs

    Attributes
    ----------
    endpoints : str, default is Undefined, required
        endpoints
    path : str, default is Undefined, required
        path
    readOnly : bool, default is Undefined, optional
        read only
    """

    endpoints: str

    path: str

    readOnly?: bool

schema RabbitmqClusterV1beta1VolumesGitRepo:
    r"""
    rabbitmq cluster v1beta1 volumes git repo

    Attributes
    ----------
    directory : str, default is Undefined, optional
        directory
    repository : str, default is Undefined, required
        repository
    revision : str, default is Undefined, optional
        revision
    """

    directory?: str

    repository: str

    revision?: str

schema RabbitmqClusterV1beta1VolumesGcePersistentDisk:
    r"""
    rabbitmq cluster v1beta1 volumes gce persistent disk

    Attributes
    ----------
    fsType : str, default is Undefined, optional
        fs type
    partition : int, default is Undefined, optional
        partition
    pdName : str, default is Undefined, required
        pd name
    readOnly : bool, default is Undefined, optional
        read only
    """

    fsType?: str

    partition?: int

    pdName: str

    readOnly?: bool

schema RabbitmqClusterV1beta1VolumesFlocker:
    r"""
    rabbitmq cluster v1beta1 volumes flocker

    Attributes
    ----------
    datasetName : str, default is Undefined, optional
        dataset name
    datasetUUID : str, default is Undefined, optional
        dataset UUID
    """

    datasetName?: str

    datasetUUID?: str

schema RabbitmqClusterV1beta1VolumesFlexVolume:
    r"""
    rabbitmq cluster v1beta1 volumes flex volume

    Attributes
    ----------
    driver : str, default is Undefined, required
        driver
    fsType : str, default is Undefined, optional
        fs type
    options : {str:str}, default is Undefined, optional
        options
    readOnly : bool, default is Undefined, optional
        read only
    secretRef : RabbitmqClusterV1beta1FlexVolumeSecretRef, default is Undefined, optional
        secret ref
    """

    driver: str

    fsType?: str

    options?: {str:str}

    readOnly?: bool

    secretRef?: RabbitmqClusterV1beta1FlexVolumeSecretRef

schema RabbitmqClusterV1beta1VolumesFc:
    r"""
    rabbitmq cluster v1beta1 volumes fc

    Attributes
    ----------
    fsType : str, default is Undefined, optional
        fs type
    lun : int, default is Undefined, optional
        lun
    readOnly : bool, default is Undefined, optional
        read only
    targetWWNs : [str], default is Undefined, optional
        target w w ns
    wwids : [str], default is Undefined, optional
        wwids
    """

    fsType?: str

    lun?: int

    readOnly?: bool

    targetWWNs?: [str]

    wwids?: [str]

schema RabbitmqClusterV1beta1VolumesEphemeral:
    r"""
    rabbitmq cluster v1beta1 volumes ephemeral

    Attributes
    ----------
    volumeClaimTemplate : RabbitmqClusterV1beta1EphemeralVolumeClaimTemplate, default is Undefined, optional
        volume claim template
    """

    volumeClaimTemplate?: RabbitmqClusterV1beta1EphemeralVolumeClaimTemplate

schema RabbitmqClusterV1beta1VolumesEmptyDir:
    r"""
    rabbitmq cluster v1beta1 volumes empty dir

    Attributes
    ----------
    medium : str, default is Undefined, optional
        medium
    mode : int, default is Undefined, optional
        mode
    sizeLimit : int | str, default is Undefined, optional
        size limit
    """

    medium?: str

    mode?: int

    sizeLimit?: int | str

    check:
        _regex_match(str(sizeLimit), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if sizeLimit

schema RabbitmqClusterV1beta1VolumesDownwardAPI:
    r"""
    rabbitmq cluster v1beta1 volumes downward API

    Attributes
    ----------
    defaultMode : int, default is Undefined, optional
        default mode
    defaultUser : int, default is Undefined, optional
        default user
    items : [RabbitmqClusterV1beta1SpecVolumesDownwardAPI], default is Undefined, optional
        items
    """

    defaultMode?: int

    defaultUser?: int

    items?: [RabbitmqClusterV1beta1SpecVolumesDownwardAPI]

_regex_match = regex.match

schema RabbitmqClusterV1beta1VolumesCsi:
    r"""
    rabbitmq cluster v1beta1 volumes csi

    Attributes
    ----------
    driver : str, default is Undefined, required
        driver
    fsType : str, default is Undefined, optional
        fs type
    nodePublishSecretRef : RabbitmqClusterV1beta1CsiNodePublishSecretRef, default is Undefined, optional
        node publish secret ref
    readOnly : bool, default is Undefined, optional
        read only
    volumeAttributes : {str:str}, default is Undefined, optional
        volume attributes
    """

    driver: str

    fsType?: str

    nodePublishSecretRef?: RabbitmqClusterV1beta1CsiNodePublishSecretRef

    readOnly?: bool

    volumeAttributes?: {str:str}

schema RabbitmqClusterV1beta1VolumesConfigMap:
    r"""
    rabbitmq cluster v1beta1 volumes config map

    Attributes
    ----------
    defaultMode : int, default is Undefined, optional
        default mode
    defaultUser : int, default is Undefined, optional
        default user
    items : [RabbitmqClusterV1beta1SpecVolumesConfigMap], default is Undefined, optional
        items
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    defaultMode?: int

    defaultUser?: int

    items?: [RabbitmqClusterV1beta1SpecVolumesConfigMap]

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1VolumesCinder:
    r"""
    rabbitmq cluster v1beta1 volumes cinder

    Attributes
    ----------
    fsType : str, default is Undefined, optional
        fs type
    readOnly : bool, default is Undefined, optional
        read only
    secretRef : RabbitmqClusterV1beta1CinderSecretRef, default is Undefined, optional
        secret ref
    volumeID : str, default is Undefined, required
        volume ID
    """

    fsType?: str

    readOnly?: bool

    secretRef?: RabbitmqClusterV1beta1CinderSecretRef

    volumeID: str

schema RabbitmqClusterV1beta1VolumesCephfs:
    r"""
    rabbitmq cluster v1beta1 volumes cephfs

    Attributes
    ----------
    monitors : [str], default is Undefined, required
        monitors
    path : str, default is Undefined, optional
        path
    readOnly : bool, default is Undefined, optional
        read only
    secretFile : str, default is Undefined, optional
        secret file
    secretRef : RabbitmqClusterV1beta1CephfsSecretRef, default is Undefined, optional
        secret ref
    user : str, default is Undefined, optional
        user
    """

    monitors: [str]

    path?: str

    readOnly?: bool

    secretFile?: str

    secretRef?: RabbitmqClusterV1beta1CephfsSecretRef

    user?: str

schema RabbitmqClusterV1beta1VolumesAzureFile:
    r"""
    rabbitmq cluster v1beta1 volumes azure file

    Attributes
    ----------
    readOnly : bool, default is Undefined, optional
        read only
    secretName : str, default is Undefined, required
        secret name
    shareName : str, default is Undefined, required
        share name
    """

    readOnly?: bool

    secretName: str

    shareName: str

schema RabbitmqClusterV1beta1VolumesAzureDisk:
    r"""
    rabbitmq cluster v1beta1 volumes azure disk

    Attributes
    ----------
    cachingMode : str, default is Undefined, optional
        caching mode
    diskName : str, default is Undefined, required
        disk name
    diskURI : str, default is Undefined, required
        disk URI
    fsType : str, default is "ext4", optional
        fs type
    kind : str, default is Undefined, optional
        kind
    readOnly : bool, default is Undefined, optional
        read only
    """

    cachingMode?: str

    diskName: str

    diskURI: str

    fsType?: str = "ext4"

    kind?: str

    readOnly?: bool = False

schema RabbitmqClusterV1beta1VolumesAwsElasticBlockStore:
    r"""
    rabbitmq cluster v1beta1 volumes aws elastic block store

    Attributes
    ----------
    fsType : str, default is Undefined, optional
        fs type
    partition : int, default is Undefined, optional
        partition
    readOnly : bool, default is Undefined, optional
        read only
    volumeID : str, default is Undefined, required
        volume ID
    """

    fsType?: str

    partition?: int

    readOnly?: bool

    volumeID: str

schema RabbitmqClusterV1beta1VolumeClaimTemplatesSpec:
    r"""
    rabbitmq cluster v1beta1 volume claim templates spec

    Attributes
    ----------
    accessModes : [str], default is Undefined, optional
        access modes
    dataSource : RabbitmqClusterV1beta1VolumeClaimTemplatesSpecDataSource, default is Undefined, optional
        data source
    dataSourceRef : RabbitmqClusterV1beta1VolumeClaimTemplatesSpecDataSourceRef, default is Undefined, optional
        data source ref
    resources : RabbitmqClusterV1beta1VolumeClaimTemplatesSpecResources, default is Undefined, optional
        resources
    selector : RabbitmqClusterV1beta1VolumeClaimTemplatesSpecSelector, default is Undefined, optional
        selector
    storageClassName : str, default is Undefined, optional
        storage class name
    volumeAttributesClassName : str, default is Undefined, optional
        volume attributes class name
    volumeMode : str, default is Undefined, optional
        volume mode
    volumeName : str, default is Undefined, optional
        volume name
    """

    accessModes?: [str]

    dataSource?: RabbitmqClusterV1beta1VolumeClaimTemplatesSpecDataSource

    dataSourceRef?: RabbitmqClusterV1beta1VolumeClaimTemplatesSpecDataSourceRef

    resources?: RabbitmqClusterV1beta1VolumeClaimTemplatesSpecResources

    selector?: RabbitmqClusterV1beta1VolumeClaimTemplatesSpecSelector

    storageClassName?: str

    volumeAttributesClassName?: str

    volumeMode?: str

    volumeName?: str

schema RabbitmqClusterV1beta1VolumeClaimTemplatesSpecSelector:
    r"""
    rabbitmq cluster v1beta1 volume claim templates spec selector

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1VolumeClaimTemplatesSpecSelectorMatchExpressions], default is Undefined, optional
        match expressions
    matchLabels : {str:str}, default is Undefined, optional
        match labels
    """

    matchExpressions?: [RabbitmqClusterV1beta1VolumeClaimTemplatesSpecSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1VolumeClaimTemplatesSpecSelectorMatchExpressions:
    r"""
    rabbitmq cluster v1beta1 volume claim templates spec selector match expressions

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1VolumeClaimTemplatesSpecResources:
    r"""
    rabbitmq cluster v1beta1 volume claim templates spec resources

    Attributes
    ----------
    limits : {str:int | str}, default is Undefined, optional
        limits
    requests : {str:int | str}, default is Undefined, optional
        requests
    """

    limits?: {str:int | str}

    requests?: {str:int | str}

    check:
        all _, k in limits { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if limits
        all _, k in requests { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if requests

schema RabbitmqClusterV1beta1VolumeClaimTemplatesSpecDataSource:
    r"""
    rabbitmq cluster v1beta1 volume claim templates spec data source

    Attributes
    ----------
    apiGroup : str, default is Undefined, optional
        api group
    kind : str, default is Undefined, required
        kind
    name : str, default is Undefined, required
        name
    """

    apiGroup?: str

    kind: str

    name: str

_regex_match = regex.match

schema RabbitmqClusterV1beta1VolumeClaimTemplatesSpecDataSourceRef:
    r"""
    rabbitmq cluster v1beta1 volume claim templates spec data source ref

    Attributes
    ----------
    apiGroup : str, default is Undefined, optional
        api group
    kind : str, default is Undefined, required
        kind
    name : str, default is Undefined, required
        name
    namespace : str, default is Undefined, optional
        namespace
    """

    apiGroup?: str

    kind: str

    name: str

    namespace?: str

schema RabbitmqClusterV1beta1VolumeClaimTemplatesMetadata:
    r"""
    rabbitmq cluster v1beta1 volume claim templates metadata

    Attributes
    ----------
    annotations : {str:str}, default is Undefined, optional
        annotations
    labels : {str:str}, default is Undefined, optional
        labels
    name : str, default is Undefined, optional
        name
    namespace : str, default is Undefined, optional
        namespace
    """

    annotations?: {str:str}

    labels?: {str:str}

    name?: str

    namespace?: str

schema RabbitmqClusterV1beta1VolumeClaimTemplateSpec:
    r"""
    rabbitmq cluster v1beta1 volume claim template spec

    Attributes
    ----------
    accessModes : [str], default is Undefined, optional
        access modes
    dataSource : RabbitmqClusterV1beta1SpecDataSource, default is Undefined, optional
        data source
    dataSourceRef : RabbitmqClusterV1beta1SpecDataSourceRef, default is Undefined, optional
        data source ref
    resources : RabbitmqClusterV1beta1VolumeClaimTemplateSpecResources, default is Undefined, optional
        resources
    selector : RabbitmqClusterV1beta1VolumeClaimTemplateSpecSelector, default is Undefined, optional
        selector
    storageClassName : str, default is Undefined, optional
        storage class name
    volumeAttributesClassName : str, default is Undefined, optional
        volume attributes class name
    volumeMode : str, default is Undefined, optional
        volume mode
    volumeName : str, default is Undefined, optional
        volume name
    """

    accessModes?: [str]

    dataSource?: RabbitmqClusterV1beta1SpecDataSource

    dataSourceRef?: RabbitmqClusterV1beta1SpecDataSourceRef

    resources?: RabbitmqClusterV1beta1VolumeClaimTemplateSpecResources

    selector?: RabbitmqClusterV1beta1VolumeClaimTemplateSpecSelector

    storageClassName?: str

    volumeAttributesClassName?: str

    volumeMode?: str

    volumeName?: str

schema RabbitmqClusterV1beta1VolumeClaimTemplateSpecSelector:
    r"""
    rabbitmq cluster v1beta1 volume claim template spec selector

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1SpecSelectorMatchExpressions], default is Undefined, optional
        match expressions
    matchLabels : {str:str}, default is Undefined, optional
        match labels
    """

    matchExpressions?: [RabbitmqClusterV1beta1SpecSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1VolumeClaimTemplateSpecResources:
    r"""
    rabbitmq cluster v1beta1 volume claim template spec resources

    Attributes
    ----------
    limits : {str:int | str}, default is Undefined, optional
        limits
    requests : {str:int | str}, default is Undefined, optional
        requests
    """

    limits?: {str:int | str}

    requests?: {str:int | str}

    check:
        all _, k in limits { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if limits
        all _, k in requests { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if requests

schema RabbitmqClusterV1beta1VaultTLS:
    r"""
    rabbitmq cluster v1beta1 vault TLS

    Attributes
    ----------
    altNames : str, default is Undefined, optional
        Specifies the requested Subject Alternative Names (SANs), in a comma-delimited list.
        These will be appended to the SANs added by the cluster-operator.
        The cluster-operator will add SANs:
        "<RabbitmqCluster name>-server-<index>.<RabbitmqCluster name>-nodes.<namespace>" for each pod,
        e.g. "myrabbit-server-0.myrabbit-nodes.default".
    commonName : str, default is Undefined, optional
        Specifies the requested certificate Common Name (CN).
        Defaults to <serviceName>.<namespace>.svc if not provided.
    ipSans : str, default is Undefined, optional
        Specifies the requested IP Subject Alternative Names, in a comma-delimited list.
    pkiIssuerPath : str, default is Undefined, optional
        Path in Vault PKI engine.
        For example "pki/issue/hashicorp-com".
        required
    pkiRootPath : str, default is Undefined, optional
        Specifies an optional path to retrieve the root CA from vault.  Useful if certificates are issued by an intermediate CA
    """

    altNames?: str

    commonName?: str

    ipSans?: str

    pkiIssuerPath?: str

    pkiRootPath?: str

_regex_match = regex.match

schema RabbitmqClusterV1beta1ValueFromSecretKeyRef:
    r"""
    rabbitmq cluster v1beta1 value from secret key ref

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    key: str

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1ValueFromResourceFieldRef:
    r"""
    rabbitmq cluster v1beta1 value from resource field ref

    Attributes
    ----------
    containerName : str, default is Undefined, optional
        container name
    divisor : int | str, default is Undefined, optional
        divisor
    resource : str, default is Undefined, required
        resource
    """

    containerName?: str

    divisor?: int | str

    resource: str

    check:
        _regex_match(str(divisor), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if divisor

schema RabbitmqClusterV1beta1ValueFromFileKeyRef:
    r"""
    rabbitmq cluster v1beta1 value from file key ref

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    optional : bool, default is Undefined, optional
        optional
    path : str, default is Undefined, required
        path
    volumeName : str, default is Undefined, required
        volume name
    """

    key: str

    optional?: bool = False

    path: str

    volumeName: str

_regex_match = regex.match

schema RabbitmqClusterV1beta1ValueFromFieldRef:
    r"""
    rabbitmq cluster v1beta1 value from field ref

    Attributes
    ----------
    apiVersion : str, default is Undefined, optional
        api version
    fieldPath : str, default is Undefined, required
        field path
    """

    apiVersion?: str

    fieldPath: str

schema RabbitmqClusterV1beta1ValueFromConfigMapKeyRef:
    r"""
    rabbitmq cluster v1beta1 value from config map key ref

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    key: str

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1UpdateStrategyRollingUpdate:
    r"""
    rabbitmq cluster v1beta1 update strategy rolling update

    Attributes
    ----------
    maxUnavailable : int | str, default is Undefined, optional
        max unavailable
    partition : int, default is Undefined, optional
        partition
    """

    maxUnavailable?: int | str

    partition?: int

schema RabbitmqClusterV1beta1TopologySpreadConstraintsLabelSelector:
    r"""
    rabbitmq cluster v1beta1 topology spread constraints label selector

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1TopologySpreadConstraintsLabelSelectorMatchExpressions], default is Undefined, optional
        match expressions
    matchLabels : {str:str}, default is Undefined, optional
        match labels
    """

    matchExpressions?: [RabbitmqClusterV1beta1TopologySpreadConstraintsLabelSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1TopologySpreadConstraintsLabelSelectorMatchExpressions:
    r"""
    rabbitmq cluster v1beta1 topology spread constraints label selector match expressions

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1TLSInterNode:
    r"""
    Automate inter-node (Erlang distribution) mTLS using the cert-manager CSI driver.
    Requires cert-manager and the cert-manager-csi-driver to be installed in the cluster.

    Attributes
    ----------
    enabled : bool, default is Undefined, optional
        Enables inter-node mTLS using the cert-manager CSI driver.
    issuerRef : RabbitmqClusterV1beta1InterNodeIssuerRef, default is Undefined, required
        issuer ref
    """

    enabled?: bool = False

    issuerRef: RabbitmqClusterV1beta1InterNodeIssuerRef

schema RabbitmqClusterV1beta1TemplateSpec:
    r"""
    rabbitmq cluster v1beta1 template spec

    Attributes
    ----------
    activeDeadlineSeconds : int, default is Undefined, optional
        active deadline seconds
    affinity : RabbitmqClusterV1beta1TemplateSpecAffinity, default is Undefined, optional
        affinity
    automountServiceAccountToken : bool, default is Undefined, optional
        automount service account token
    containers : [RabbitmqClusterV1beta1SpecContainers], default is Undefined, required
        containers
    dnsConfig : RabbitmqClusterV1beta1SpecDNSConfig, default is Undefined, optional
        dns config
    dnsPolicy : str, default is Undefined, optional
        dns policy
    enableServiceLinks : bool, default is Undefined, optional
        enable service links
    ephemeralContainers : [RabbitmqClusterV1beta1SpecEphemeralContainers], default is Undefined, optional
        ephemeral containers
    evictionResponders : [RabbitmqClusterV1beta1SpecEvictionResponders], default is Undefined, optional
        eviction responders
    hostAliases : [RabbitmqClusterV1beta1SpecHostAliases], default is Undefined, optional
        host aliases
    hostIPC : bool, default is Undefined, optional
        host IP c
    hostNetwork : bool, default is Undefined, optional
        host network
    hostPID : bool, default is Undefined, optional
        host p ID
    hostUsers : bool, default is Undefined, optional
        host users
    hostname : str, default is Undefined, optional
        hostname
    hostnameOverride : str, default is Undefined, optional
        hostname override
    imagePullSecrets : [RabbitmqClusterV1beta1TemplateSpecImagePullSecrets], default is Undefined, optional
        image pull secrets
    initContainers : [RabbitmqClusterV1beta1SpecInitContainers], default is Undefined, optional
        init containers
    nodeName : str, default is Undefined, optional
        node name
    nodeSelector : {str:str}, default is Undefined, optional
        node selector
    os : RabbitmqClusterV1beta1SpecOs, default is Undefined, optional
        os
    overhead : {str:int | str}, default is Undefined, optional
        overhead
    preemptionPolicy : str, default is Undefined, optional
        preemption policy
    priority : int, default is Undefined, optional
        priority
    priorityClassName : str, default is Undefined, optional
        priority class name
    readinessGates : [RabbitmqClusterV1beta1SpecReadinessGates], default is Undefined, optional
        readiness gates
    resourceClaims : [RabbitmqClusterV1beta1SpecResourceClaims], default is Undefined, optional
        resource claims
    resources : RabbitmqClusterV1beta1SpecResources, default is Undefined, optional
        resources
    restartPolicy : str, default is Undefined, optional
        restart policy
    runtimeClassName : str, default is Undefined, optional
        runtime class name
    schedulerName : str, default is Undefined, optional
        scheduler name
    schedulingGates : [RabbitmqClusterV1beta1SpecSchedulingGates], default is Undefined, optional
        scheduling gates
    schedulingGroup : RabbitmqClusterV1beta1SpecSchedulingGroup, default is Undefined, optional
        scheduling group
    securityContext : RabbitmqClusterV1beta1SpecSecurityContext, default is Undefined, optional
        security context
    serviceAccount : str, default is Undefined, optional
        service account
    serviceAccountName : str, default is Undefined, optional
        service account name
    setHostnameAsFQDN : bool, default is Undefined, optional
        set hostname as f q d n
    shareProcessNamespace : bool, default is Undefined, optional
        share process namespace
    subdomain : str, default is Undefined, optional
        subdomain
    terminationGracePeriodSeconds : int, default is Undefined, optional
        termination grace period seconds
    tolerations : [RabbitmqClusterV1beta1SpecTolerations], default is Undefined, optional
        tolerations
    topologySpreadConstraints : [RabbitmqClusterV1beta1SpecTopologySpreadConstraints], default is Undefined, optional
        topology spread constraints
    volumes : [RabbitmqClusterV1beta1SpecVolumes], default is Undefined, optional
        volumes
    """

    activeDeadlineSeconds?: int

    affinity?: RabbitmqClusterV1beta1TemplateSpecAffinity

    automountServiceAccountToken?: bool

    containers: [RabbitmqClusterV1beta1SpecContainers]

    dnsConfig?: RabbitmqClusterV1beta1SpecDNSConfig

    dnsPolicy?: str

    enableServiceLinks?: bool

    ephemeralContainers?: [RabbitmqClusterV1beta1SpecEphemeralContainers]

    evictionResponders?: [RabbitmqClusterV1beta1SpecEvictionResponders]

    hostAliases?: [RabbitmqClusterV1beta1SpecHostAliases]

    hostIPC?: bool

    hostNetwork?: bool

    hostPID?: bool

    hostUsers?: bool

    hostname?: str

    hostnameOverride?: str

    imagePullSecrets?: [RabbitmqClusterV1beta1TemplateSpecImagePullSecrets]

    initContainers?: [RabbitmqClusterV1beta1SpecInitContainers]

    nodeName?: str

    nodeSelector?: {str:str}

    os?: RabbitmqClusterV1beta1SpecOs

    overhead?: {str:int | str}

    preemptionPolicy?: str

    priority?: int

    priorityClassName?: str

    readinessGates?: [RabbitmqClusterV1beta1SpecReadinessGates]

    resourceClaims?: [RabbitmqClusterV1beta1SpecResourceClaims]

    resources?: RabbitmqClusterV1beta1SpecResources

    restartPolicy?: str

    runtimeClassName?: str

    schedulerName?: str

    schedulingGates?: [RabbitmqClusterV1beta1SpecSchedulingGates]

    schedulingGroup?: RabbitmqClusterV1beta1SpecSchedulingGroup

    securityContext?: RabbitmqClusterV1beta1SpecSecurityContext

    serviceAccount?: str

    serviceAccountName?: str

    setHostnameAsFQDN?: bool

    shareProcessNamespace?: bool

    subdomain?: str

    terminationGracePeriodSeconds?: int

    tolerations?: [RabbitmqClusterV1beta1SpecTolerations]

    topologySpreadConstraints?: [RabbitmqClusterV1beta1SpecTopologySpreadConstraints]

    volumes?: [RabbitmqClusterV1beta1SpecVolumes]

    check:
        len(evictionResponders) <= 10 if evictionResponders
        all _, k in overhead { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if overhead

schema RabbitmqClusterV1beta1TemplateSpecImagePullSecrets:
    r"""
    rabbitmq cluster v1beta1 template spec image pull secrets

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    """

    name?: str = ""

_regex_match = regex.match

schema RabbitmqClusterV1beta1TemplateSpecAffinity:
    r"""
    rabbitmq cluster v1beta1 template spec affinity

    Attributes
    ----------
    nodeAffinity : RabbitmqClusterV1beta1SpecAffinityNodeAffinity, default is Undefined, optional
        node affinity
    podAffinity : RabbitmqClusterV1beta1SpecAffinityPodAffinity, default is Undefined, optional
        pod affinity
    podAntiAffinity : RabbitmqClusterV1beta1SpecAffinityPodAntiAffinity, default is Undefined, optional
        pod anti affinity
    """

    nodeAffinity?: RabbitmqClusterV1beta1SpecAffinityNodeAffinity

    podAffinity?: RabbitmqClusterV1beta1SpecAffinityPodAffinity

    podAntiAffinity?: RabbitmqClusterV1beta1SpecAffinityPodAntiAffinity

schema RabbitmqClusterV1beta1TemplateMetadata:
    r"""
    rabbitmq cluster v1beta1 template metadata

    Attributes
    ----------
    annotations : {str:str}, default is Undefined, optional
        annotations
    labels : {str:str}, default is Undefined, optional
        labels
    name : str, default is Undefined, optional
        name
    namespace : str, default is Undefined, optional
        namespace
    """

    annotations?: {str:str}

    labels?: {str:str}

    name?: str

    namespace?: str

schema RabbitmqClusterV1beta1StorageosSecretRef:
    r"""
    rabbitmq cluster v1beta1 storageos secret ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    """

    name?: str = ""

schema RabbitmqClusterV1beta1Status:
    r"""
    Status presents the observed state of RabbitmqCluster

    Attributes
    ----------
    binding : RabbitmqClusterV1beta1StatusBinding, default is Undefined, optional
        binding
    conditions : [RabbitmqClusterV1beta1StatusConditions], default is Undefined, required
        Set of Conditions describing the current state of the RabbitmqCluster
    defaultUser : RabbitmqClusterV1beta1StatusDefaultUser, default is Undefined, optional
        default user
    deprecatedFeaturesUsed : [str], default is Undefined, optional
        DeprecatedFeaturesUsed exposes whether there are deprecated features in-use in a RabbitMQ server.
    observedGeneration : int, default is Undefined, optional
        observedGeneration is the most recent successful generation observed for this RabbitmqCluster. It corresponds to the
        RabbitmqCluster's generation, which is updated on mutation by the API Server.
    quorumStatus : str, default is Undefined, optional
        QuorumStatus indicates whether any node in the cluster is quorum critical.
        Format: "<status> [(<details>)]"
        Examples:
          - "ok" - no nodes are quorum critical
          - "ok (1 unavailable)" - no critical nodes, but 1 node unreachable
          - "quorum-critical: pod-0" - pod-0 is quorum critical
          - "quorum-critical: pod-0, pod-2 (1 unavailable)" - multiple critical pods
          - "unavailable" - all nodes unreachable or StatefulSet not ready
    replicas : int, default is Undefined, optional
        Replicas is the number of RabbitMQ pods currently running, as reported by
        the StatefulSet. It backs the status of the /scale subresource.
    """

    binding?: RabbitmqClusterV1beta1StatusBinding

    conditions: [RabbitmqClusterV1beta1StatusConditions]

    defaultUser?: RabbitmqClusterV1beta1StatusDefaultUser

    deprecatedFeaturesUsed?: [str]

    observedGeneration?: int

    quorumStatus?: str

    replicas?: int

schema RabbitmqClusterV1beta1StatusDefaultUser:
    r"""
    Identifying information on internal resources

    Attributes
    ----------
    secretReference : RabbitmqClusterV1beta1DefaultUserSecretReference, default is Undefined, optional
        secret reference
    serviceReference : RabbitmqClusterV1beta1DefaultUserServiceReference, default is Undefined, optional
        service reference
    """

    secretReference?: RabbitmqClusterV1beta1DefaultUserSecretReference

    serviceReference?: RabbitmqClusterV1beta1DefaultUserServiceReference

schema RabbitmqClusterV1beta1StatusConditions:
    r"""
    rabbitmq cluster v1beta1 status conditions

    Attributes
    ----------
    lastTransitionTime : str, default is Undefined, optional
        The last time this Condition type changed.
    message : str, default is Undefined, optional
        Full text reason for current status of the condition.
    reason : str, default is Undefined, optional
        One word, camel-case reason for current status of the condition.
    status : str, default is Undefined, required
        True, False, or Unknown
    $type : str, default is Undefined, required
        Type indicates the scope of RabbitmqCluster status addressed by the condition.
    """

    lastTransitionTime?: str

    message?: str

    reason?: str

    status: str

    $type: str

schema RabbitmqClusterV1beta1StatusBinding:
    r"""
    Binding exposes a secret containing the binding information for this
    RabbitmqCluster. It implements the service binding Provisioned Service
    duck type. See: https://github.com/servicebinding/spec#provisioned-service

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

schema RabbitmqClusterV1beta1StatefulSetSpec:
    r"""
    rabbitmq cluster v1beta1 stateful set spec

    Attributes
    ----------
    minReadySeconds : int, default is Undefined, optional
        min ready seconds
    persistentVolumeClaimRetentionPolicy : RabbitmqClusterV1beta1SpecPersistentVolumeClaimRetentionPolicy, default is Undefined, optional
        persistent volume claim retention policy
    podManagementPolicy : str, default is Undefined, optional
        pod management policy
    replicas : int, default is Undefined, optional
        replicas
    selector : RabbitmqClusterV1beta1SpecSelector, default is Undefined, optional
        selector
    serviceName : str, default is Undefined, optional
        service name
    template : RabbitmqClusterV1beta1SpecTemplate, default is Undefined, optional
        template
    updateStrategy : RabbitmqClusterV1beta1SpecUpdateStrategy, default is Undefined, optional
        update strategy
    volumeClaimTemplates : [RabbitmqClusterV1beta1SpecVolumeClaimTemplates], default is Undefined, optional
        volume claim templates
    """

    minReadySeconds?: int

    persistentVolumeClaimRetentionPolicy?: RabbitmqClusterV1beta1SpecPersistentVolumeClaimRetentionPolicy

    podManagementPolicy?: str

    replicas?: int

    selector?: RabbitmqClusterV1beta1SpecSelector

    serviceName?: str

    template?: RabbitmqClusterV1beta1SpecTemplate

    updateStrategy?: RabbitmqClusterV1beta1SpecUpdateStrategy

    volumeClaimTemplates?: [RabbitmqClusterV1beta1SpecVolumeClaimTemplates]

schema RabbitmqClusterV1beta1StatefulSetMetadata:
    r"""
    rabbitmq cluster v1beta1 stateful set metadata

    Attributes
    ----------
    annotations : {str:str}, default is Undefined, optional
        annotations
    labels : {str:str}, default is Undefined, optional
        labels
    """

    annotations?: {str:str}

    labels?: {str:str}

schema RabbitmqClusterV1beta1StartupProbeTCPSocket:
    r"""
    rabbitmq cluster v1beta1 startup probe TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1StartupProbeHTTPGet:
    r"""
    rabbitmq cluster v1beta1 startup probe HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1StartupProbeHTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1StartupProbeHTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1StartupProbeHTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 startup probe HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1StartupProbeGrpc:
    r"""
    rabbitmq cluster v1beta1 startup probe grpc

    Attributes
    ----------
    mode : str, default is Undefined, optional
        mode
    port : int, default is Undefined, required
        port
    service : str, default is Undefined, optional
        service
    """

    mode?: str

    port: int

    service?: str = ""

schema RabbitmqClusterV1beta1StartupProbeExec:
    r"""
    rabbitmq cluster v1beta1 startup probe exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1Spec:
    r"""
    Spec is the desired state of the RabbitmqCluster Custom Resource.

    Attributes
    ----------
    affinity : RabbitmqClusterV1beta1SpecAffinity, default is Undefined, optional
        affinity
    autoEnableAllFeatureFlags : bool, default is Undefined, optional
        Set to true to automatically enable all feature flags after each upgrade
        For more information, see https://www.rabbitmq.com/docs/feature-flags
    delayStartSeconds : int, default is 30, optional
        DelayStartSeconds is the time the init container (`setup-container`) will sleep before terminating.
        This effectively delays the time between starting the Pod and starting the `rabbitmq` container.
        RabbitMQ relies on up-to-date DNS entries early during peer discovery.
        The purpose of this artificial delay is to ensure that DNS entries are up-to-date when booting RabbitMQ.
        For more information, see https://github.com/kubernetes/kubernetes/issues/92559
        If your Kubernetes DNS backend is configured with a low DNS cache value or publishes not ready addresses
        promptly, you can decrase this value or set it to 0.
    image : str, default is Undefined, optional
        Image is the name of the RabbitMQ docker image to use for RabbitMQ nodes in the RabbitmqCluster.
        Must be provided together with ImagePullSecrets in order to use an image in a private registry.
    imagePullSecrets : [RabbitmqClusterV1beta1SpecImagePullSecrets], default is Undefined, optional
        List of Secret resource containing access credentials to the registry for the RabbitMQ image. Required if the docker registry is private.
    override : RabbitmqClusterV1beta1SpecOverride, default is Undefined, optional
        override
    persistence : RabbitmqClusterV1beta1SpecPersistence, default is Undefined, optional
        persistence
    rabbitmq : RabbitmqClusterV1beta1SpecRabbitmq, default is Undefined, optional
        rabbitmq
    replicas : int, default is 1, optional
        Replicas is the number of nodes in the RabbitMQ cluster. Each node is deployed as a Replica in a StatefulSet. Only 1, 3, 5 replicas clusters are tested.
        This value should be an odd number to ensure the resultant cluster can establish exactly one quorum of nodes
        in the event of a fragmenting network partition.
    resources : RabbitmqClusterV1beta1SpecResources2, default is Undefined, optional
        resources
    secretBackend : RabbitmqClusterV1beta1SpecSecretBackend, default is Undefined, optional
        secret backend
    service : RabbitmqClusterV1beta1SpecService, default is Undefined, optional
        service
    skipPostDeploySteps : bool, default is Undefined, optional
        If unset, or set to false, the cluster will run `rabbitmq-queues rebalance all` whenever the cluster is updated.
        Set to true to prevent the operator rebalancing queue leaders after a cluster update.
        Has no effect if the cluster only consists of one node.
        For more information, see https://www.rabbitmq.com/rabbitmq-queues.8.html#rebalance
    terminationGracePeriodSeconds : int, default is 604800, optional
        TerminationGracePeriodSeconds is the timeout that each rabbitmqcluster pod will have to terminate gracefully.
        It defaults to 604800 seconds ( a week long) to ensure that the container preStop lifecycle hook can finish running.
        For more information, see: https://github.com/rabbitmq/cluster-operator/blob/main/docs/design/20200520-graceful-pod-termination.md
    tls : RabbitmqClusterV1beta1SpecTLS, default is Undefined, optional
        tls
    tolerations : [RabbitmqClusterV1beta1SpecTolerations2], default is Undefined, optional
        Tolerations is the list of Toleration resources attached to each Pod in the RabbitmqCluster.
    """

    affinity?: RabbitmqClusterV1beta1SpecAffinity

    autoEnableAllFeatureFlags?: bool

    delayStartSeconds?: int = 30

    image?: str

    imagePullSecrets?: [RabbitmqClusterV1beta1SpecImagePullSecrets]

    override?: RabbitmqClusterV1beta1SpecOverride

    persistence?: RabbitmqClusterV1beta1SpecPersistence

    rabbitmq?: RabbitmqClusterV1beta1SpecRabbitmq

    replicas?: int = 1

    resources?: RabbitmqClusterV1beta1SpecResources2

    secretBackend?: RabbitmqClusterV1beta1SpecSecretBackend

    service?: RabbitmqClusterV1beta1SpecService

    skipPostDeploySteps?: bool

    terminationGracePeriodSeconds?: int = 604800

    tls?: RabbitmqClusterV1beta1SpecTLS

    tolerations?: [RabbitmqClusterV1beta1SpecTolerations2]

    check:
        delayStartSeconds >= 0 if delayStartSeconds not in [None, Undefined]
        replicas >= 0 if replicas not in [None, Undefined]
        terminationGracePeriodSeconds >= 0 if terminationGracePeriodSeconds not in [None, Undefined]

schema RabbitmqClusterV1beta1SpecVolumes:
    r"""
    rabbitmq cluster v1beta1 spec volumes

    Attributes
    ----------
    awsElasticBlockStore : RabbitmqClusterV1beta1VolumesAwsElasticBlockStore, default is Undefined, optional
        aws elastic block store
    azureDisk : RabbitmqClusterV1beta1VolumesAzureDisk, default is Undefined, optional
        azure disk
    azureFile : RabbitmqClusterV1beta1VolumesAzureFile, default is Undefined, optional
        azure file
    cephfs : RabbitmqClusterV1beta1VolumesCephfs, default is Undefined, optional
        cephfs
    cinder : RabbitmqClusterV1beta1VolumesCinder, default is Undefined, optional
        cinder
    configMap : RabbitmqClusterV1beta1VolumesConfigMap, default is Undefined, optional
        config map
    csi : RabbitmqClusterV1beta1VolumesCsi, default is Undefined, optional
        csi
    downwardAPI : RabbitmqClusterV1beta1VolumesDownwardAPI, default is Undefined, optional
        downward API
    emptyDir : RabbitmqClusterV1beta1VolumesEmptyDir, default is Undefined, optional
        empty dir
    ephemeral : RabbitmqClusterV1beta1VolumesEphemeral, default is Undefined, optional
        ephemeral
    fc : RabbitmqClusterV1beta1VolumesFc, default is Undefined, optional
        fc
    flexVolume : RabbitmqClusterV1beta1VolumesFlexVolume, default is Undefined, optional
        flex volume
    flocker : RabbitmqClusterV1beta1VolumesFlocker, default is Undefined, optional
        flocker
    gcePersistentDisk : RabbitmqClusterV1beta1VolumesGcePersistentDisk, default is Undefined, optional
        gce persistent disk
    gitRepo : RabbitmqClusterV1beta1VolumesGitRepo, default is Undefined, optional
        git repo
    glusterfs : RabbitmqClusterV1beta1VolumesGlusterfs, default is Undefined, optional
        glusterfs
    hostPath : RabbitmqClusterV1beta1VolumesHostPath, default is Undefined, optional
        host path
    image : RabbitmqClusterV1beta1VolumesImage, default is Undefined, optional
        image
    iscsi : RabbitmqClusterV1beta1VolumesIscsi, default is Undefined, optional
        iscsi
    name : str, default is Undefined, required
        name
    nfs : RabbitmqClusterV1beta1VolumesNfs, default is Undefined, optional
        nfs
    persistentVolumeClaim : RabbitmqClusterV1beta1VolumesPersistentVolumeClaim, default is Undefined, optional
        persistent volume claim
    photonPersistentDisk : RabbitmqClusterV1beta1VolumesPhotonPersistentDisk, default is Undefined, optional
        photon persistent disk
    portworxVolume : RabbitmqClusterV1beta1VolumesPortworxVolume, default is Undefined, optional
        portworx volume
    projected : RabbitmqClusterV1beta1VolumesProjected, default is Undefined, optional
        projected
    quobyte : RabbitmqClusterV1beta1VolumesQuobyte, default is Undefined, optional
        quobyte
    rbd : RabbitmqClusterV1beta1VolumesRbd, default is Undefined, optional
        rbd
    scaleIO : RabbitmqClusterV1beta1VolumesScaleIO, default is Undefined, optional
        scale i o
    secret : RabbitmqClusterV1beta1VolumesSecret, default is Undefined, optional
        secret
    storageos : RabbitmqClusterV1beta1VolumesStorageos, default is Undefined, optional
        storageos
    vsphereVolume : RabbitmqClusterV1beta1VolumesVsphereVolume, default is Undefined, optional
        vsphere volume
    """

    awsElasticBlockStore?: RabbitmqClusterV1beta1VolumesAwsElasticBlockStore

    azureDisk?: RabbitmqClusterV1beta1VolumesAzureDisk

    azureFile?: RabbitmqClusterV1beta1VolumesAzureFile

    cephfs?: RabbitmqClusterV1beta1VolumesCephfs

    cinder?: RabbitmqClusterV1beta1VolumesCinder

    configMap?: RabbitmqClusterV1beta1VolumesConfigMap

    csi?: RabbitmqClusterV1beta1VolumesCsi

    downwardAPI?: RabbitmqClusterV1beta1VolumesDownwardAPI

    emptyDir?: RabbitmqClusterV1beta1VolumesEmptyDir

    ephemeral?: RabbitmqClusterV1beta1VolumesEphemeral

    fc?: RabbitmqClusterV1beta1VolumesFc

    flexVolume?: RabbitmqClusterV1beta1VolumesFlexVolume

    flocker?: RabbitmqClusterV1beta1VolumesFlocker

    gcePersistentDisk?: RabbitmqClusterV1beta1VolumesGcePersistentDisk

    gitRepo?: RabbitmqClusterV1beta1VolumesGitRepo

    glusterfs?: RabbitmqClusterV1beta1VolumesGlusterfs

    hostPath?: RabbitmqClusterV1beta1VolumesHostPath

    image?: RabbitmqClusterV1beta1VolumesImage

    iscsi?: RabbitmqClusterV1beta1VolumesIscsi

    name: str

    nfs?: RabbitmqClusterV1beta1VolumesNfs

    persistentVolumeClaim?: RabbitmqClusterV1beta1VolumesPersistentVolumeClaim

    photonPersistentDisk?: RabbitmqClusterV1beta1VolumesPhotonPersistentDisk

    portworxVolume?: RabbitmqClusterV1beta1VolumesPortworxVolume

    projected?: RabbitmqClusterV1beta1VolumesProjected

    quobyte?: RabbitmqClusterV1beta1VolumesQuobyte

    rbd?: RabbitmqClusterV1beta1VolumesRbd

    scaleIO?: RabbitmqClusterV1beta1VolumesScaleIO

    secret?: RabbitmqClusterV1beta1VolumesSecret

    storageos?: RabbitmqClusterV1beta1VolumesStorageos

    vsphereVolume?: RabbitmqClusterV1beta1VolumesVsphereVolume

schema RabbitmqClusterV1beta1SpecVolumesSecret:
    r"""
    rabbitmq cluster v1beta1 spec volumes secret

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    mode : int, default is Undefined, optional
        mode
    path : str, default is Undefined, required
        path
    user : int, default is Undefined, optional
        user
    """

    key: str

    mode?: int

    path: str

    user?: int

schema RabbitmqClusterV1beta1SpecVolumesDownwardAPI:
    r"""
    rabbitmq cluster v1beta1 spec volumes downward API

    Attributes
    ----------
    fieldRef : RabbitmqClusterV1beta1DownwardAPIFieldRef, default is Undefined, optional
        field ref
    mode : int, default is Undefined, optional
        mode
    path : str, default is Undefined, required
        path
    resourceFieldRef : RabbitmqClusterV1beta1DownwardAPIResourceFieldRef, default is Undefined, optional
        resource field ref
    user : int, default is Undefined, optional
        user
    """

    fieldRef?: RabbitmqClusterV1beta1DownwardAPIFieldRef

    mode?: int

    path: str

    resourceFieldRef?: RabbitmqClusterV1beta1DownwardAPIResourceFieldRef

    user?: int

schema RabbitmqClusterV1beta1SpecVolumesConfigMap:
    r"""
    rabbitmq cluster v1beta1 spec volumes config map

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    mode : int, default is Undefined, optional
        mode
    path : str, default is Undefined, required
        path
    user : int, default is Undefined, optional
        user
    """

    key: str

    mode?: int

    path: str

    user?: int

schema RabbitmqClusterV1beta1SpecVolumeClaimTemplates:
    r"""
    rabbitmq cluster v1beta1 spec volume claim templates

    Attributes
    ----------
    apiVersion : str, default is Undefined, optional
        api version
    kind : str, default is Undefined, optional
        kind
    metadata : RabbitmqClusterV1beta1VolumeClaimTemplatesMetadata, default is Undefined, optional
        metadata
    spec : RabbitmqClusterV1beta1VolumeClaimTemplatesSpec, default is Undefined, optional
        spec
    """

    apiVersion?: str

    kind?: str

    metadata?: RabbitmqClusterV1beta1VolumeClaimTemplatesMetadata

    spec?: RabbitmqClusterV1beta1VolumeClaimTemplatesSpec

schema RabbitmqClusterV1beta1SpecUpdateStrategy:
    r"""
    rabbitmq cluster v1beta1 spec update strategy

    Attributes
    ----------
    rollingUpdate : RabbitmqClusterV1beta1UpdateStrategyRollingUpdate, default is Undefined, optional
        rolling update
    $type : str, default is Undefined, optional
        type
    """

    rollingUpdate?: RabbitmqClusterV1beta1UpdateStrategyRollingUpdate

    $type?: str

schema RabbitmqClusterV1beta1SpecTopologySpreadConstraints:
    r"""
    rabbitmq cluster v1beta1 spec topology spread constraints

    Attributes
    ----------
    labelSelector : RabbitmqClusterV1beta1TopologySpreadConstraintsLabelSelector, default is Undefined, optional
        label selector
    matchLabelKeys : [str], default is Undefined, optional
        match label keys
    maxSkew : int, default is Undefined, required
        max skew
    minDomains : int, default is Undefined, optional
        min domains
    nodeAffinityPolicy : str, default is Undefined, optional
        node affinity policy
    nodeTaintsPolicy : str, default is Undefined, optional
        node taints policy
    topologyKey : str, default is Undefined, required
        topology key
    whenUnsatisfiable : str, default is Undefined, required
        when unsatisfiable
    """

    labelSelector?: RabbitmqClusterV1beta1TopologySpreadConstraintsLabelSelector

    matchLabelKeys?: [str]

    maxSkew: int

    minDomains?: int

    nodeAffinityPolicy?: str

    nodeTaintsPolicy?: str

    topologyKey: str

    whenUnsatisfiable: str

schema RabbitmqClusterV1beta1SpecTolerations2:
    r"""
    The pod this Toleration is attached to tolerates any taint that matches
    the triple <key,value,effect> using the matching operator <operator>.

    Attributes
    ----------
    effect : str, default is Undefined, optional
        Effect indicates the taint effect to match. Empty means match all taint effects.
        When specified, allowed values are NoSchedule, PreferNoSchedule and NoExecute.
    key : str, default is Undefined, optional
        Key is the taint key that the toleration applies to. Empty means match all taint keys.
        If the key is empty, operator must be Exists; this combination means to match all values and all keys.
    operator : str, default is Undefined, optional
        Operator represents a key's relationship to the value.
        Valid operators are Exists, Equal, Lt, and Gt. Defaults to Equal.
        Exists is equivalent to wildcard for value, so that a pod can
        tolerate all taints of a particular category.
        Lt and Gt perform numeric comparisons (requires feature gate TaintTolerationComparisonOperators).
    tolerationSeconds : int, default is Undefined, optional
        TolerationSeconds represents the period of time the toleration (which must be
        of effect NoExecute, otherwise this field is ignored) tolerates the taint. By default,
        it is not set, which means tolerate the taint forever (do not evict). Zero and
        negative values will be treated as 0 (evict immediately) by the system.
    value : str, default is Undefined, optional
        Value is the taint value the toleration matches to.
        If the operator is Exists, the value should be empty, otherwise just a regular string.
    """

    effect?: str

    key?: str

    operator?: str

    tolerationSeconds?: int

    value?: str

schema RabbitmqClusterV1beta1SpecTolerations:
    r"""
    rabbitmq cluster v1beta1 spec tolerations

    Attributes
    ----------
    effect : str, default is Undefined, optional
        effect
    key : str, default is Undefined, optional
        key
    operator : str, default is Undefined, optional
        operator
    tolerationSeconds : int, default is Undefined, optional
        toleration seconds
    value : str, default is Undefined, optional
        value
    """

    effect?: str

    key?: str

    operator?: str

    tolerationSeconds?: int

    value?: str

schema RabbitmqClusterV1beta1SpecTLS:
    r"""
    TLS-related configuration for the RabbitMQ cluster.

    Attributes
    ----------
    caSecretName : str, default is Undefined, optional
        Name of a Secret in the same Namespace as the RabbitmqCluster, containing the Certificate Authority's public certificate for TLS.
        The Secret must store this as ca.crt.
        This Secret can be created by running `kubectl create secret generic ca-secret --from-file=ca.crt=path/to/ca.crt`
        Used for mTLS.
    disableNonTLSListeners : bool, default is Undefined, optional
        When set to true, the RabbitmqCluster disables non-TLS listeners for RabbitMQ, management plugin and for any enabled plugins in the following list: stomp, mqtt, web_stomp, web_mqtt, web_amqp.
        Only TLS-enabled clients will be able to connect.
    interNode : RabbitmqClusterV1beta1TLSInterNode, default is Undefined, optional
        inter node
    secretName : str, default is Undefined, optional
        Name of a Secret in the same Namespace as the RabbitmqCluster, containing the server's private key & public certificate for TLS.
        The Secret must store these as tls.key and tls.crt, respectively.
        This Secret can be created by running `kubectl create secret tls tls-secret --cert=path/to/tls.crt --key=path/to/tls.key`
    """

    caSecretName?: str

    disableNonTLSListeners?: bool

    interNode?: RabbitmqClusterV1beta1TLSInterNode

    secretName?: str

schema RabbitmqClusterV1beta1SpecTemplate:
    r"""
    rabbitmq cluster v1beta1 spec template

    Attributes
    ----------
    metadata : RabbitmqClusterV1beta1TemplateMetadata, default is Undefined, optional
        metadata
    spec : RabbitmqClusterV1beta1TemplateSpec, default is Undefined, optional
        spec
    """

    metadata?: RabbitmqClusterV1beta1TemplateMetadata

    spec?: RabbitmqClusterV1beta1TemplateSpec

schema RabbitmqClusterV1beta1SpecSessionAffinityConfig:
    r"""
    rabbitmq cluster v1beta1 spec session affinity config

    Attributes
    ----------
    clientIP : RabbitmqClusterV1beta1SessionAffinityConfigClientIP, default is Undefined, optional
        client IP
    """

    clientIP?: RabbitmqClusterV1beta1SessionAffinityConfigClientIP

schema RabbitmqClusterV1beta1SpecService:
    r"""
    The desired state of the Kubernetes Service to create for the cluster.

    Attributes
    ----------
    annotations : {str:str}, default is Undefined, optional
        Annotations to add to the Service.
    ipFamilyPolicy : str, default is Undefined, optional
        IPFamilyPolicy represents the dual-stack-ness requested or required by a Service
        See also: https://pkg.go.dev/k8s.io/api/core/v1#IPFamilyPolicy
    labels : {str:str}, default is Undefined, optional
        labels
    $type : str, default is "ClusterIP", optional
        Type of Service to create for the cluster. Must be one of: ClusterIP, LoadBalancer, NodePort.
        For more info see https://pkg.go.dev/k8s.io/api/core/v1#ServiceType
    """

    annotations?: {str:str}

    ipFamilyPolicy?: "SingleStack" | "PreferDualStack" | "RequireDualStack"

    labels?: {str:str}

    $type?: "ClusterIP" | "LoadBalancer" | "NodePort" = "ClusterIP"

schema RabbitmqClusterV1beta1SpecSelector:
    r"""
    rabbitmq cluster v1beta1 spec selector

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1SelectorMatchExpressions], default is Undefined, optional
        match expressions
    matchLabels : {str:str}, default is Undefined, optional
        match labels
    """

    matchExpressions?: [RabbitmqClusterV1beta1SelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1SpecSelectorMatchExpressions:
    r"""
    rabbitmq cluster v1beta1 spec selector match expressions

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1SpecSecurityContext:
    r"""
    rabbitmq cluster v1beta1 spec security context

    Attributes
    ----------
    appArmorProfile : RabbitmqClusterV1beta1SpecSecurityContextAppArmorProfile, default is Undefined, optional
        app armor profile
    fsGroup : int, default is Undefined, optional
        fs group
    fsGroupChangePolicy : str, default is Undefined, optional
        fs group change policy
    runAsGroup : int, default is Undefined, optional
        run as group
    runAsNonRoot : bool, default is Undefined, optional
        run as non root
    runAsUser : int, default is Undefined, optional
        run as user
    seLinuxChangePolicy : str, default is Undefined, optional
        se linux change policy
    seLinuxOptions : RabbitmqClusterV1beta1SpecSecurityContextSeLinuxOptions, default is Undefined, optional
        se linux options
    seccompProfile : RabbitmqClusterV1beta1SpecSecurityContextSeccompProfile, default is Undefined, optional
        seccomp profile
    supplementalGroups : [int], default is Undefined, optional
        supplemental groups
    supplementalGroupsPolicy : str, default is Undefined, optional
        supplemental groups policy
    sysctls : [RabbitmqClusterV1beta1SecurityContextSysctls], default is Undefined, optional
        sysctls
    windowsOptions : RabbitmqClusterV1beta1SpecSecurityContextWindowsOptions, default is Undefined, optional
        windows options
    """

    appArmorProfile?: RabbitmqClusterV1beta1SpecSecurityContextAppArmorProfile

    fsGroup?: int

    fsGroupChangePolicy?: str

    runAsGroup?: int

    runAsNonRoot?: bool

    runAsUser?: int

    seLinuxChangePolicy?: str

    seLinuxOptions?: RabbitmqClusterV1beta1SpecSecurityContextSeLinuxOptions

    seccompProfile?: RabbitmqClusterV1beta1SpecSecurityContextSeccompProfile

    supplementalGroups?: [int]

    supplementalGroupsPolicy?: str

    sysctls?: [RabbitmqClusterV1beta1SecurityContextSysctls]

    windowsOptions?: RabbitmqClusterV1beta1SpecSecurityContextWindowsOptions

schema RabbitmqClusterV1beta1SpecSecurityContextWindowsOptions:
    r"""
    rabbitmq cluster v1beta1 spec security context windows options

    Attributes
    ----------
    gmsaCredentialSpec : str, default is Undefined, optional
        gmsa credential spec
    gmsaCredentialSpecName : str, default is Undefined, optional
        gmsa credential spec name
    hostProcess : bool, default is Undefined, optional
        host process
    runAsUserName : str, default is Undefined, optional
        run as user name
    """

    gmsaCredentialSpec?: str

    gmsaCredentialSpecName?: str

    hostProcess?: bool

    runAsUserName?: str

schema RabbitmqClusterV1beta1SpecSecurityContextSeccompProfile:
    r"""
    rabbitmq cluster v1beta1 spec security context seccomp profile

    Attributes
    ----------
    localhostProfile : str, default is Undefined, optional
        localhost profile
    $type : str, default is Undefined, required
        type
    """

    localhostProfile?: str

    $type: str

schema RabbitmqClusterV1beta1SpecSecurityContextSeLinuxOptions:
    r"""
    rabbitmq cluster v1beta1 spec security context se linux options

    Attributes
    ----------
    level : str, default is Undefined, optional
        level
    role : str, default is Undefined, optional
        role
    $type : str, default is Undefined, optional
        type
    user : str, default is Undefined, optional
        user
    """

    level?: str

    role?: str

    $type?: str

    user?: str

schema RabbitmqClusterV1beta1SpecSecurityContextAppArmorProfile:
    r"""
    rabbitmq cluster v1beta1 spec security context app armor profile

    Attributes
    ----------
    localhostProfile : str, default is Undefined, optional
        localhost profile
    $type : str, default is Undefined, required
        type
    """

    localhostProfile?: str

    $type: str

schema RabbitmqClusterV1beta1SpecSecretBackend:
    r"""
    Secret backend configuration for the RabbitmqCluster.
    Enables to fetch default user credentials and certificates from K8s external secret stores.

    Attributes
    ----------
    externalSecret : RabbitmqClusterV1beta1SecretBackendExternalSecret, default is Undefined, optional
        external secret
    vault : RabbitmqClusterV1beta1SecretBackendVault, default is Undefined, optional
        vault
    """

    externalSecret?: RabbitmqClusterV1beta1SecretBackendExternalSecret

    vault?: RabbitmqClusterV1beta1SecretBackendVault

schema RabbitmqClusterV1beta1SpecSchedulingGroup:
    r"""
    rabbitmq cluster v1beta1 spec scheduling group

    Attributes
    ----------
    podGroupName : str, default is Undefined, optional
        pod group name
    """

    podGroupName?: str

schema RabbitmqClusterV1beta1SpecSchedulingGates:
    r"""
    rabbitmq cluster v1beta1 spec scheduling gates

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    """

    name: str

schema RabbitmqClusterV1beta1SpecResources2:
    r"""
    The desired compute resource requirements of Pods in the cluster.

    Attributes
    ----------
    claims : [RabbitmqClusterV1beta1ResourcesClaims2], default is Undefined, optional
        Claims lists the names of resources, defined in spec.resourceClaims,
        that are used by this container.

        This field depends on the
        DynamicResourceAllocation feature gate.

        This field is immutable. It can only be set for containers.
    limits : {str:int | str}, default is Undefined, optional
        Limits describes the maximum amount of compute resources allowed.
        More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
    requests : {str:int | str}, default is Undefined, optional
        Requests describes the minimum amount of compute resources required.
        If Requests is omitted for a container, it defaults to Limits if that is explicitly specified,
        otherwise to an implementation-defined value. Requests cannot exceed Limits.
        More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
    """

    claims?: [RabbitmqClusterV1beta1ResourcesClaims2]

    limits?: {str:int | str}

    requests?: {str:int | str}

    check:
        all _, k in limits { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if limits
        all _, k in requests { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if requests

schema RabbitmqClusterV1beta1SpecResources:
    r"""
    rabbitmq cluster v1beta1 spec resources

    Attributes
    ----------
    claims : [RabbitmqClusterV1beta1SpecResourcesClaims], default is Undefined, optional
        claims
    limits : {str:int | str}, default is Undefined, optional
        limits
    requests : {str:int | str}, default is Undefined, optional
        requests
    """

    claims?: [RabbitmqClusterV1beta1SpecResourcesClaims]

    limits?: {str:int | str}

    requests?: {str:int | str}

    check:
        all _, k in limits { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if limits
        all _, k in requests { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if requests

_regex_match = regex.match

schema RabbitmqClusterV1beta1SpecResourcesClaims:
    r"""
    rabbitmq cluster v1beta1 spec resources claims

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    request : str, default is Undefined, optional
        request
    """

    name: str

    request?: str

_regex_match = regex.match

schema RabbitmqClusterV1beta1SpecResourceClaims:
    r"""
    rabbitmq cluster v1beta1 spec resource claims

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    resourceClaimName : str, default is Undefined, optional
        resource claim name
    resourceClaimTemplateName : str, default is Undefined, optional
        resource claim template name
    """

    name: str

    resourceClaimName?: str

    resourceClaimTemplateName?: str

schema RabbitmqClusterV1beta1SpecReadinessGates:
    r"""
    rabbitmq cluster v1beta1 spec readiness gates

    Attributes
    ----------
    conditionType : str, default is Undefined, required
        condition type
    """

    conditionType: str

schema RabbitmqClusterV1beta1SpecRabbitmq:
    r"""
    Configuration options for RabbitMQ Pods created in the cluster.

    Attributes
    ----------
    additionalConfig : str, default is Undefined, optional
        Modify to add to the rabbitmq.conf file in addition to default configurations set by the operator.
        Modifying this property on an existing RabbitmqCluster will trigger a StatefulSet rolling restart and will cause rabbitmq downtime.
        For more information on this config, see https://www.rabbitmq.com/configure.html#config-file
    additionalPlugins : [str], default is Undefined, optional
        List of plugins to enable in addition to essential plugins: rabbitmq_management, rabbitmq_prometheus, and rabbitmq_peer_discovery_k8s.
    advancedConfig : str, default is Undefined, optional
        Specify any rabbitmq advanced.config configurations to apply to the cluster.
        For more information on advanced config, see https://www.rabbitmq.com/configure.html#advanced-config-file
    envConfig : str, default is Undefined, optional
        Modify to add to the rabbitmq-env.conf file. Modifying this property on an existing RabbitmqCluster will trigger a StatefulSet rolling restart and will cause rabbitmq downtime.
        For more information on env config, see https://www.rabbitmq.com/man/rabbitmq-env.conf.5.html
    erlangInetConfig : str, default is Undefined, optional
        Erlang Inet configuration to apply to the Erlang VM running rabbit.
        See also: https://www.erlang.org/doc/apps/erts/inet_cfg.html
    """

    additionalConfig?: str

    additionalPlugins?: [str]

    advancedConfig?: str

    envConfig?: str

    erlangInetConfig?: str

    check:
        len(additionalConfig) <= 100000 if additionalConfig not in [None, Undefined]
        len(additionalPlugins) <= 100 if additionalPlugins
        all i in additionalPlugins { len(i) <= 100 if i not in [None, Undefined] } if additionalPlugins
        all i in additionalPlugins { _regex_match(str(i), r"^\w+$") if i } if additionalPlugins
        len(advancedConfig) <= 100000 if advancedConfig not in [None, Undefined]
        len(envConfig) <= 100000 if envConfig not in [None, Undefined]
        len(erlangInetConfig) <= 2000 if erlangInetConfig not in [None, Undefined]

schema RabbitmqClusterV1beta1SpecPorts:
    r"""
    rabbitmq cluster v1beta1 spec ports

    Attributes
    ----------
    appProtocol : str, default is Undefined, optional
        app protocol
    name : str, default is Undefined, optional
        name
    nodePort : int, default is Undefined, optional
        node port
    port : int, default is Undefined, required
        port
    $protocol : str, default is "TCP", optional
        protocol
    targetPort : int | str, default is Undefined, optional
        target port
    """

    appProtocol?: str

    name?: str

    nodePort?: int

    port: int

    $protocol?: str = "TCP"

    targetPort?: int | str

_regex_match = regex.match

schema RabbitmqClusterV1beta1SpecPersistentVolumeClaimRetentionPolicy:
    r"""
    rabbitmq cluster v1beta1 spec persistent volume claim retention policy

    Attributes
    ----------
    whenDeleted : str, default is Undefined, optional
        when deleted
    whenScaled : str, default is Undefined, optional
        when scaled
    """

    whenDeleted?: str

    whenScaled?: str

schema RabbitmqClusterV1beta1SpecPersistence:
    r"""
    The desired persistent storage configuration for each Pod in the cluster.

    Attributes
    ----------
    emptyDir : RabbitmqClusterV1beta1PersistenceEmptyDir, default is Undefined, optional
        empty dir
    storage : int | str, default is "10Gi", optional
        The requested size of the persistent volume attached to each Pod in the RabbitmqCluster.
        The format of this field matches that defined by kubernetes/apimachinery.
        See https://pkg.go.dev/k8s.io/apimachinery/pkg/api/resource#Quantity for more info on the format of this field.
    storageClassName : str, default is Undefined, optional
        The name of the StorageClass to claim a PersistentVolume from.
    """

    emptyDir?: RabbitmqClusterV1beta1PersistenceEmptyDir

    storage?: int | str = "10Gi"

    storageClassName?: str

    check:
        _regex_match(str(storage), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if storage

schema RabbitmqClusterV1beta1SpecOverride:
    r"""
    rabbitmq cluster v1beta1 spec override

    Attributes
    ----------
    service : RabbitmqClusterV1beta1OverrideService, default is Undefined, optional
        service
    statefulSet : RabbitmqClusterV1beta1OverrideStatefulSet, default is Undefined, optional
        stateful set
    """

    service?: RabbitmqClusterV1beta1OverrideService

    statefulSet?: RabbitmqClusterV1beta1OverrideStatefulSet

_regex_match = regex.match

schema RabbitmqClusterV1beta1SpecOs:
    r"""
    rabbitmq cluster v1beta1 spec os

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    """

    name: str

schema RabbitmqClusterV1beta1SpecInitContainers:
    r"""
    rabbitmq cluster v1beta1 spec init containers

    Attributes
    ----------
    args : [str], default is Undefined, optional
        args
    command : [str], default is Undefined, optional
        command
    env : [RabbitmqClusterV1beta1InitContainersEnv], default is Undefined, optional
        env
    envFrom : [RabbitmqClusterV1beta1InitContainersEnvFrom], default is Undefined, optional
        env from
    image : str, default is Undefined, optional
        image
    imagePullPolicy : str, default is Undefined, optional
        image pull policy
    lifecycle : RabbitmqClusterV1beta1InitContainersLifecycle, default is Undefined, optional
        lifecycle
    livenessProbe : RabbitmqClusterV1beta1InitContainersLivenessProbe, default is Undefined, optional
        liveness probe
    name : str, default is Undefined, required
        name
    ports : [RabbitmqClusterV1beta1InitContainersPorts], default is Undefined, optional
        ports
    readinessProbe : RabbitmqClusterV1beta1InitContainersReadinessProbe, default is Undefined, optional
        readiness probe
    resizePolicy : [RabbitmqClusterV1beta1InitContainersResizePolicy], default is Undefined, optional
        resize policy
    resources : RabbitmqClusterV1beta1InitContainersResources, default is Undefined, optional
        resources
    restartPolicy : str, default is Undefined, optional
        restart policy
    restartPolicyRules : [RabbitmqClusterV1beta1InitContainersRestartPolicyRules], default is Undefined, optional
        restart policy rules
    securityContext : RabbitmqClusterV1beta1InitContainersSecurityContext, default is Undefined, optional
        security context
    startupProbe : RabbitmqClusterV1beta1InitContainersStartupProbe, default is Undefined, optional
        startup probe
    stdin : bool, default is Undefined, optional
        stdin
    stdinOnce : bool, default is Undefined, optional
        stdin once
    terminationMessagePath : str, default is Undefined, optional
        termination message path
    terminationMessagePolicy : str, default is Undefined, optional
        termination message policy
    tty : bool, default is Undefined, optional
        tty
    volumeDevices : [RabbitmqClusterV1beta1InitContainersVolumeDevices], default is Undefined, optional
        volume devices
    volumeMounts : [RabbitmqClusterV1beta1InitContainersVolumeMounts], default is Undefined, optional
        volume mounts
    workingDir : str, default is Undefined, optional
        working dir
    """

    args?: [str]

    command?: [str]

    env?: [RabbitmqClusterV1beta1InitContainersEnv]

    envFrom?: [RabbitmqClusterV1beta1InitContainersEnvFrom]

    image?: str

    imagePullPolicy?: str

    lifecycle?: RabbitmqClusterV1beta1InitContainersLifecycle

    livenessProbe?: RabbitmqClusterV1beta1InitContainersLivenessProbe

    name: str

    ports?: [RabbitmqClusterV1beta1InitContainersPorts]

    readinessProbe?: RabbitmqClusterV1beta1InitContainersReadinessProbe

    resizePolicy?: [RabbitmqClusterV1beta1InitContainersResizePolicy]

    resources?: RabbitmqClusterV1beta1InitContainersResources

    restartPolicy?: str

    restartPolicyRules?: [RabbitmqClusterV1beta1InitContainersRestartPolicyRules]

    securityContext?: RabbitmqClusterV1beta1InitContainersSecurityContext

    startupProbe?: RabbitmqClusterV1beta1InitContainersStartupProbe

    stdin?: bool

    stdinOnce?: bool

    terminationMessagePath?: str

    terminationMessagePolicy?: str

    tty?: bool

    volumeDevices?: [RabbitmqClusterV1beta1InitContainersVolumeDevices]

    volumeMounts?: [RabbitmqClusterV1beta1InitContainersVolumeMounts]

    workingDir?: str

schema RabbitmqClusterV1beta1SpecImagePullSecrets:
    r"""
    LocalObjectReference contains enough information to let you locate the
    referenced object inside the same namespace.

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

schema RabbitmqClusterV1beta1SpecHostAliases:
    r"""
    rabbitmq cluster v1beta1 spec host aliases

    Attributes
    ----------
    hostnames : [str], default is Undefined, optional
        hostnames
    ip : str, default is Undefined, required
        ip
    """

    hostnames?: [str]

    ip: str

schema RabbitmqClusterV1beta1SpecEvictionResponders:
    r"""
    rabbitmq cluster v1beta1 spec eviction responders

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    priority : int, default is Undefined, required
        priority
    """

    name: str

    priority: int

    check:
        len(name) >= 1
        priority <= 100000
        priority >= 0

schema RabbitmqClusterV1beta1SpecEphemeralContainers:
    r"""
    rabbitmq cluster v1beta1 spec ephemeral containers

    Attributes
    ----------
    args : [str], default is Undefined, optional
        args
    command : [str], default is Undefined, optional
        command
    env : [RabbitmqClusterV1beta1EphemeralContainersEnv], default is Undefined, optional
        env
    envFrom : [RabbitmqClusterV1beta1EphemeralContainersEnvFrom], default is Undefined, optional
        env from
    image : str, default is Undefined, optional
        image
    imagePullPolicy : str, default is Undefined, optional
        image pull policy
    lifecycle : RabbitmqClusterV1beta1EphemeralContainersLifecycle, default is Undefined, optional
        lifecycle
    livenessProbe : RabbitmqClusterV1beta1EphemeralContainersLivenessProbe, default is Undefined, optional
        liveness probe
    name : str, default is Undefined, required
        name
    ports : [RabbitmqClusterV1beta1EphemeralContainersPorts], default is Undefined, optional
        ports
    readinessProbe : RabbitmqClusterV1beta1EphemeralContainersReadinessProbe, default is Undefined, optional
        readiness probe
    resizePolicy : [RabbitmqClusterV1beta1EphemeralContainersResizePolicy], default is Undefined, optional
        resize policy
    resources : RabbitmqClusterV1beta1EphemeralContainersResources, default is Undefined, optional
        resources
    restartPolicy : str, default is Undefined, optional
        restart policy
    restartPolicyRules : [RabbitmqClusterV1beta1EphemeralContainersRestartPolicyRules], default is Undefined, optional
        restart policy rules
    securityContext : RabbitmqClusterV1beta1EphemeralContainersSecurityContext, default is Undefined, optional
        security context
    startupProbe : RabbitmqClusterV1beta1EphemeralContainersStartupProbe, default is Undefined, optional
        startup probe
    stdin : bool, default is Undefined, optional
        stdin
    stdinOnce : bool, default is Undefined, optional
        stdin once
    targetContainerName : str, default is Undefined, optional
        target container name
    terminationMessagePath : str, default is Undefined, optional
        termination message path
    terminationMessagePolicy : str, default is Undefined, optional
        termination message policy
    tty : bool, default is Undefined, optional
        tty
    volumeDevices : [RabbitmqClusterV1beta1EphemeralContainersVolumeDevices], default is Undefined, optional
        volume devices
    volumeMounts : [RabbitmqClusterV1beta1EphemeralContainersVolumeMounts], default is Undefined, optional
        volume mounts
    workingDir : str, default is Undefined, optional
        working dir
    """

    args?: [str]

    command?: [str]

    env?: [RabbitmqClusterV1beta1EphemeralContainersEnv]

    envFrom?: [RabbitmqClusterV1beta1EphemeralContainersEnvFrom]

    image?: str

    imagePullPolicy?: str

    lifecycle?: RabbitmqClusterV1beta1EphemeralContainersLifecycle

    livenessProbe?: RabbitmqClusterV1beta1EphemeralContainersLivenessProbe

    name: str

    ports?: [RabbitmqClusterV1beta1EphemeralContainersPorts]

    readinessProbe?: RabbitmqClusterV1beta1EphemeralContainersReadinessProbe

    resizePolicy?: [RabbitmqClusterV1beta1EphemeralContainersResizePolicy]

    resources?: RabbitmqClusterV1beta1EphemeralContainersResources

    restartPolicy?: str

    restartPolicyRules?: [RabbitmqClusterV1beta1EphemeralContainersRestartPolicyRules]

    securityContext?: RabbitmqClusterV1beta1EphemeralContainersSecurityContext

    startupProbe?: RabbitmqClusterV1beta1EphemeralContainersStartupProbe

    stdin?: bool

    stdinOnce?: bool

    targetContainerName?: str

    terminationMessagePath?: str

    terminationMessagePolicy?: str

    tty?: bool

    volumeDevices?: [RabbitmqClusterV1beta1EphemeralContainersVolumeDevices]

    volumeMounts?: [RabbitmqClusterV1beta1EphemeralContainersVolumeMounts]

    workingDir?: str

schema RabbitmqClusterV1beta1SpecDNSConfig:
    r"""
    rabbitmq cluster v1beta1 spec DNS config

    Attributes
    ----------
    nameservers : [str], default is Undefined, optional
        nameservers
    options : [RabbitmqClusterV1beta1DNSConfigOptions], default is Undefined, optional
        options
    searches : [str], default is Undefined, optional
        searches
    """

    nameservers?: [str]

    options?: [RabbitmqClusterV1beta1DNSConfigOptions]

    searches?: [str]

schema RabbitmqClusterV1beta1SpecDataSource:
    r"""
    rabbitmq cluster v1beta1 spec data source

    Attributes
    ----------
    apiGroup : str, default is Undefined, optional
        api group
    kind : str, default is Undefined, required
        kind
    name : str, default is Undefined, required
        name
    """

    apiGroup?: str

    kind: str

    name: str

schema RabbitmqClusterV1beta1SpecDataSourceRef:
    r"""
    rabbitmq cluster v1beta1 spec data source ref

    Attributes
    ----------
    apiGroup : str, default is Undefined, optional
        api group
    kind : str, default is Undefined, required
        kind
    name : str, default is Undefined, required
        name
    namespace : str, default is Undefined, optional
        namespace
    """

    apiGroup?: str

    kind: str

    name: str

    namespace?: str

schema RabbitmqClusterV1beta1SpecContainers:
    r"""
    rabbitmq cluster v1beta1 spec containers

    Attributes
    ----------
    args : [str], default is Undefined, optional
        args
    command : [str], default is Undefined, optional
        command
    env : [RabbitmqClusterV1beta1ContainersEnv], default is Undefined, optional
        env
    envFrom : [RabbitmqClusterV1beta1ContainersEnvFrom], default is Undefined, optional
        env from
    image : str, default is Undefined, optional
        image
    imagePullPolicy : str, default is Undefined, optional
        image pull policy
    lifecycle : RabbitmqClusterV1beta1ContainersLifecycle, default is Undefined, optional
        lifecycle
    livenessProbe : RabbitmqClusterV1beta1ContainersLivenessProbe, default is Undefined, optional
        liveness probe
    name : str, default is Undefined, required
        name
    ports : [RabbitmqClusterV1beta1ContainersPorts], default is Undefined, optional
        ports
    readinessProbe : RabbitmqClusterV1beta1ContainersReadinessProbe, default is Undefined, optional
        readiness probe
    resizePolicy : [RabbitmqClusterV1beta1ContainersResizePolicy], default is Undefined, optional
        resize policy
    resources : RabbitmqClusterV1beta1ContainersResources, default is Undefined, optional
        resources
    restartPolicy : str, default is Undefined, optional
        restart policy
    restartPolicyRules : [RabbitmqClusterV1beta1ContainersRestartPolicyRules], default is Undefined, optional
        restart policy rules
    securityContext : RabbitmqClusterV1beta1ContainersSecurityContext, default is Undefined, optional
        security context
    startupProbe : RabbitmqClusterV1beta1ContainersStartupProbe, default is Undefined, optional
        startup probe
    stdin : bool, default is Undefined, optional
        stdin
    stdinOnce : bool, default is Undefined, optional
        stdin once
    terminationMessagePath : str, default is Undefined, optional
        termination message path
    terminationMessagePolicy : str, default is Undefined, optional
        termination message policy
    tty : bool, default is Undefined, optional
        tty
    volumeDevices : [RabbitmqClusterV1beta1ContainersVolumeDevices], default is Undefined, optional
        volume devices
    volumeMounts : [RabbitmqClusterV1beta1ContainersVolumeMounts], default is Undefined, optional
        volume mounts
    workingDir : str, default is Undefined, optional
        working dir
    """

    args?: [str]

    command?: [str]

    env?: [RabbitmqClusterV1beta1ContainersEnv]

    envFrom?: [RabbitmqClusterV1beta1ContainersEnvFrom]

    image?: str

    imagePullPolicy?: str

    lifecycle?: RabbitmqClusterV1beta1ContainersLifecycle

    livenessProbe?: RabbitmqClusterV1beta1ContainersLivenessProbe

    name: str

    ports?: [RabbitmqClusterV1beta1ContainersPorts]

    readinessProbe?: RabbitmqClusterV1beta1ContainersReadinessProbe

    resizePolicy?: [RabbitmqClusterV1beta1ContainersResizePolicy]

    resources?: RabbitmqClusterV1beta1ContainersResources

    restartPolicy?: str

    restartPolicyRules?: [RabbitmqClusterV1beta1ContainersRestartPolicyRules]

    securityContext?: RabbitmqClusterV1beta1ContainersSecurityContext

    startupProbe?: RabbitmqClusterV1beta1ContainersStartupProbe

    stdin?: bool

    stdinOnce?: bool

    terminationMessagePath?: str

    terminationMessagePolicy?: str

    tty?: bool

    volumeDevices?: [RabbitmqClusterV1beta1ContainersVolumeDevices]

    volumeMounts?: [RabbitmqClusterV1beta1ContainersVolumeMounts]

    workingDir?: str

schema RabbitmqClusterV1beta1SpecAffinity:
    r"""
    Affinity scheduling rules to be applied on created Pods.

    Attributes
    ----------
    nodeAffinity : RabbitmqClusterV1beta1AffinityNodeAffinity, default is Undefined, optional
        node affinity
    podAffinity : RabbitmqClusterV1beta1AffinityPodAffinity, default is Undefined, optional
        pod affinity
    podAntiAffinity : RabbitmqClusterV1beta1AffinityPodAntiAffinity, default is Undefined, optional
        pod anti affinity
    """

    nodeAffinity?: RabbitmqClusterV1beta1AffinityNodeAffinity

    podAffinity?: RabbitmqClusterV1beta1AffinityPodAffinity

    podAntiAffinity?: RabbitmqClusterV1beta1AffinityPodAntiAffinity

schema RabbitmqClusterV1beta1SpecAffinityPodAntiAffinity:
    r"""
    rabbitmq cluster v1beta1 spec affinity pod anti affinity

    Attributes
    ----------
    preferredDuringSchedulingIgnoredDuringExecution : [RabbitmqClusterV1beta1AffinityPodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecution], default is Undefined, optional
        preferred during scheduling ignored during execution
    requiredDuringSchedulingIgnoredDuringExecution : [RabbitmqClusterV1beta1AffinityPodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecution], default is Undefined, optional
        required during scheduling ignored during execution
    """

    preferredDuringSchedulingIgnoredDuringExecution?: [RabbitmqClusterV1beta1AffinityPodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecution]

    requiredDuringSchedulingIgnoredDuringExecution?: [RabbitmqClusterV1beta1AffinityPodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecution]

schema RabbitmqClusterV1beta1SpecAffinityPodAffinity:
    r"""
    rabbitmq cluster v1beta1 spec affinity pod affinity

    Attributes
    ----------
    preferredDuringSchedulingIgnoredDuringExecution : [RabbitmqClusterV1beta1AffinityPodAffinityPreferredDuringSchedulingIgnoredDuringExecution], default is Undefined, optional
        preferred during scheduling ignored during execution
    requiredDuringSchedulingIgnoredDuringExecution : [RabbitmqClusterV1beta1AffinityPodAffinityRequiredDuringSchedulingIgnoredDuringExecution], default is Undefined, optional
        required during scheduling ignored during execution
    """

    preferredDuringSchedulingIgnoredDuringExecution?: [RabbitmqClusterV1beta1AffinityPodAffinityPreferredDuringSchedulingIgnoredDuringExecution]

    requiredDuringSchedulingIgnoredDuringExecution?: [RabbitmqClusterV1beta1AffinityPodAffinityRequiredDuringSchedulingIgnoredDuringExecution]

schema RabbitmqClusterV1beta1SpecAffinityNodeAffinity:
    r"""
    rabbitmq cluster v1beta1 spec affinity node affinity

    Attributes
    ----------
    preferredDuringSchedulingIgnoredDuringExecution : [RabbitmqClusterV1beta1AffinityNodeAffinityPreferredDuringSchedulingIgnoredDuringExecution], default is Undefined, optional
        preferred during scheduling ignored during execution
    requiredDuringSchedulingIgnoredDuringExecution : RabbitmqClusterV1beta1AffinityNodeAffinityRequiredDuringSchedulingIgnoredDuringExecution, default is Undefined, optional
        required during scheduling ignored during execution
    """

    preferredDuringSchedulingIgnoredDuringExecution?: [RabbitmqClusterV1beta1AffinityNodeAffinityPreferredDuringSchedulingIgnoredDuringExecution]

    requiredDuringSchedulingIgnoredDuringExecution?: RabbitmqClusterV1beta1AffinityNodeAffinityRequiredDuringSchedulingIgnoredDuringExecution

schema RabbitmqClusterV1beta1SourcesServiceAccountToken:
    r"""
    rabbitmq cluster v1beta1 sources service account token

    Attributes
    ----------
    audience : str, default is Undefined, optional
        audience
    expirationSeconds : int, default is Undefined, optional
        expiration seconds
    path : str, default is Undefined, required
        path
    user : int, default is Undefined, optional
        user
    """

    audience?: str

    expirationSeconds?: int

    path: str

    user?: int

schema RabbitmqClusterV1beta1SourcesSecret:
    r"""
    rabbitmq cluster v1beta1 sources secret

    Attributes
    ----------
    items : [RabbitmqClusterV1beta1ProjectedSourcesSecret], default is Undefined, optional
        items
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    items?: [RabbitmqClusterV1beta1ProjectedSourcesSecret]

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1SourcesPodCertificate:
    r"""
    rabbitmq cluster v1beta1 sources pod certificate

    Attributes
    ----------
    certificateChainPath : str, default is Undefined, optional
        certificate chain path
    credentialBundlePath : str, default is Undefined, optional
        credential bundle path
    keyPath : str, default is Undefined, optional
        key path
    keyType : str, default is Undefined, required
        key type
    maxExpirationSeconds : int, default is Undefined, optional
        max expiration seconds
    signerName : str, default is Undefined, required
        signer name
    user : int, default is Undefined, optional
        user
    userAnnotations : {str:str}, default is Undefined, optional
        user annotations
    """

    certificateChainPath?: str

    credentialBundlePath?: str

    keyPath?: str

    keyType: str

    maxExpirationSeconds?: int

    signerName: str

    user?: int

    userAnnotations?: {str:str}

schema RabbitmqClusterV1beta1SourcesDownwardAPI:
    r"""
    rabbitmq cluster v1beta1 sources downward API

    Attributes
    ----------
    items : [RabbitmqClusterV1beta1ProjectedSourcesDownwardAPI], default is Undefined, optional
        items
    """

    items?: [RabbitmqClusterV1beta1ProjectedSourcesDownwardAPI]

schema RabbitmqClusterV1beta1SourcesDownwardAPIResourceFieldRef:
    r"""
    rabbitmq cluster v1beta1 sources downward API resource field ref

    Attributes
    ----------
    containerName : str, default is Undefined, optional
        container name
    divisor : int | str, default is Undefined, optional
        divisor
    resource : str, default is Undefined, required
        resource
    """

    containerName?: str

    divisor?: int | str

    resource: str

    check:
        _regex_match(str(divisor), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if divisor

schema RabbitmqClusterV1beta1SourcesDownwardAPIFieldRef:
    r"""
    rabbitmq cluster v1beta1 sources downward API field ref

    Attributes
    ----------
    apiVersion : str, default is Undefined, optional
        api version
    fieldPath : str, default is Undefined, required
        field path
    """

    apiVersion?: str

    fieldPath: str

_regex_match = regex.match

schema RabbitmqClusterV1beta1SourcesConfigMap:
    r"""
    rabbitmq cluster v1beta1 sources config map

    Attributes
    ----------
    items : [RabbitmqClusterV1beta1ProjectedSourcesConfigMap], default is Undefined, optional
        items
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    items?: [RabbitmqClusterV1beta1ProjectedSourcesConfigMap]

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1SourcesClusterTrustBundle:
    r"""
    rabbitmq cluster v1beta1 sources cluster trust bundle

    Attributes
    ----------
    labelSelector : RabbitmqClusterV1beta1ClusterTrustBundleLabelSelector, default is Undefined, optional
        label selector
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    path : str, default is Undefined, required
        path
    signerName : str, default is Undefined, optional
        signer name
    user : int, default is Undefined, optional
        user
    """

    labelSelector?: RabbitmqClusterV1beta1ClusterTrustBundleLabelSelector

    name?: str

    optional?: bool

    path: str

    signerName?: str

    user?: int

schema RabbitmqClusterV1beta1SessionAffinityConfigClientIP:
    r"""
    rabbitmq cluster v1beta1 session affinity config client IP

    Attributes
    ----------
    timeoutSeconds : int, default is Undefined, optional
        timeout seconds
    """

    timeoutSeconds?: int

schema RabbitmqClusterV1beta1ServiceSpec:
    r"""
    rabbitmq cluster v1beta1 service spec

    Attributes
    ----------
    allocateLoadBalancerNodePorts : bool, default is Undefined, optional
        allocate load balancer node ports
    clusterIP : str, default is Undefined, optional
        cluster IP
    clusterIPs : [str], default is Undefined, optional
        cluster i ps
    externalIPs : [str], default is Undefined, optional
        external i ps
    externalName : str, default is Undefined, optional
        external name
    externalTrafficPolicy : str, default is Undefined, optional
        external traffic policy
    healthCheckNodePort : int, default is Undefined, optional
        health check node port
    internalTrafficPolicy : str, default is Undefined, optional
        internal traffic policy
    ipFamilies : [str], default is Undefined, optional
        ip families
    ipFamilyPolicy : str, default is Undefined, optional
        ip family policy
    loadBalancerClass : str, default is Undefined, optional
        load balancer class
    loadBalancerIP : str, default is Undefined, optional
        load balancer IP
    loadBalancerSourceRanges : [str], default is Undefined, optional
        load balancer source ranges
    ports : [RabbitmqClusterV1beta1SpecPorts], default is Undefined, optional
        ports
    publishNotReadyAddresses : bool, default is Undefined, optional
        publish not ready addresses
    selector : {str:str}, default is Undefined, optional
        selector
    sessionAffinity : str, default is Undefined, optional
        session affinity
    sessionAffinityConfig : RabbitmqClusterV1beta1SpecSessionAffinityConfig, default is Undefined, optional
        session affinity config
    trafficDistribution : str, default is Undefined, optional
        traffic distribution
    $type : str, default is Undefined, optional
        type
    """

    allocateLoadBalancerNodePorts?: bool

    clusterIP?: str

    clusterIPs?: [str]

    externalIPs?: [str]

    externalName?: str

    externalTrafficPolicy?: str

    healthCheckNodePort?: int

    internalTrafficPolicy?: str

    ipFamilies?: [str]

    ipFamilyPolicy?: str

    loadBalancerClass?: str

    loadBalancerIP?: str

    loadBalancerSourceRanges?: [str]

    ports?: [RabbitmqClusterV1beta1SpecPorts]

    publishNotReadyAddresses?: bool

    selector?: {str:str}

    sessionAffinity?: str

    sessionAffinityConfig?: RabbitmqClusterV1beta1SpecSessionAffinityConfig

    trafficDistribution?: str

    $type?: str

schema RabbitmqClusterV1beta1ServiceMetadata:
    r"""
    rabbitmq cluster v1beta1 service metadata

    Attributes
    ----------
    annotations : {str:str}, default is Undefined, optional
        annotations
    labels : {str:str}, default is Undefined, optional
        labels
    """

    annotations?: {str:str}

    labels?: {str:str}

schema RabbitmqClusterV1beta1SelectorMatchExpressions:
    r"""
    rabbitmq cluster v1beta1 selector match expressions

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1SecurityContextWindowsOptions:
    r"""
    rabbitmq cluster v1beta1 security context windows options

    Attributes
    ----------
    gmsaCredentialSpec : str, default is Undefined, optional
        gmsa credential spec
    gmsaCredentialSpecName : str, default is Undefined, optional
        gmsa credential spec name
    hostProcess : bool, default is Undefined, optional
        host process
    runAsUserName : str, default is Undefined, optional
        run as user name
    """

    gmsaCredentialSpec?: str

    gmsaCredentialSpecName?: str

    hostProcess?: bool

    runAsUserName?: str

schema RabbitmqClusterV1beta1SecurityContextSysctls:
    r"""
    rabbitmq cluster v1beta1 security context sysctls

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1SecurityContextSeccompProfile:
    r"""
    rabbitmq cluster v1beta1 security context seccomp profile

    Attributes
    ----------
    localhostProfile : str, default is Undefined, optional
        localhost profile
    $type : str, default is Undefined, required
        type
    """

    localhostProfile?: str

    $type: str

schema RabbitmqClusterV1beta1SecurityContextSeLinuxOptions:
    r"""
    rabbitmq cluster v1beta1 security context se linux options

    Attributes
    ----------
    level : str, default is Undefined, optional
        level
    role : str, default is Undefined, optional
        role
    $type : str, default is Undefined, optional
        type
    user : str, default is Undefined, optional
        user
    """

    level?: str

    role?: str

    $type?: str

    user?: str

schema RabbitmqClusterV1beta1SecurityContextCapabilities:
    r"""
    rabbitmq cluster v1beta1 security context capabilities

    Attributes
    ----------
    add : [str], default is Undefined, optional
        add
    drop : [str], default is Undefined, optional
        drop
    """

    add?: [str]

    drop?: [str]

schema RabbitmqClusterV1beta1SecurityContextAppArmorProfile:
    r"""
    rabbitmq cluster v1beta1 security context app armor profile

    Attributes
    ----------
    localhostProfile : str, default is Undefined, optional
        localhost profile
    $type : str, default is Undefined, required
        type
    """

    localhostProfile?: str

    $type: str

schema RabbitmqClusterV1beta1SecretBackendVault:
    r"""
    VaultSpec will add Vault annotations (see https://www.vaultproject.io/docs/platform/k8s/injector/annotations)
    to RabbitMQ Pods. It requires a Vault Agent Sidecar Injector (https://www.vaultproject.io/docs/platform/k8s/injector)
    to be installed in the K8s cluster. The injector is a K8s Mutation Webhook Controller that alters RabbitMQ Pod specifications
    (based on the added Vault annotations) to include Vault Agent containers that render Vault secrets to the volume.

    Attributes
    ----------
    annotations : {str:str}, default is Undefined, optional
        Vault annotations that override the Vault annotations set by the cluster-operator.
        For a list of valid Vault annotations, see https://www.vaultproject.io/docs/platform/k8s/injector/annotations
    defaultUserPath : str, default is Undefined, optional
        Path in Vault to access a KV (Key-Value) secret with the fields username and password for the default user.
        For example "secret/data/rabbitmq/config".
    defaultUserUpdaterImage : str, default is Undefined, optional
        Sidecar container that updates the default user's password in RabbitMQ when it changes in Vault.
        Additionally, it updates /var/lib/rabbitmq/.rabbitmqadmin.conf (used by rabbitmqadmin CLI).
        Set to empty string to disable the sidecar container.
    role : str, default is Undefined, optional
        Role in Vault.
        If vault.defaultUserPath is set, this role must have capability to read the pre-created default user credential in Vault.
        If vault.tls is set, this role must have capability to create and update certificates in the Vault PKI engine for the domains
        "<namespace>" and "<namespace>.svc".
    tls : RabbitmqClusterV1beta1VaultTLS, default is Undefined, optional
        tls
    """

    annotations?: {str:str}

    defaultUserPath?: str

    defaultUserUpdaterImage?: str

    role?: str

    tls?: RabbitmqClusterV1beta1VaultTLS

schema RabbitmqClusterV1beta1SecretBackendExternalSecret:
    r"""
    LocalObjectReference contains enough information to let you locate the
    referenced object inside the same namespace.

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

schema RabbitmqClusterV1beta1ScaleIOSecretRef:
    r"""
    rabbitmq cluster v1beta1 scale i o secret ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    """

    name?: str = ""

schema RabbitmqClusterV1beta1RestartPolicyRulesExitCodes:
    r"""
    rabbitmq cluster v1beta1 restart policy rules exit codes

    Attributes
    ----------
    operator : str, default is Undefined, required
        operator
    values : [int], default is Undefined, optional
        values
    """

    operator: str

    values?: [int]

schema RabbitmqClusterV1beta1ResourcesClaims2:
    r"""
    ResourceClaim references one entry in PodSpec.ResourceClaims.

    Attributes
    ----------
    name : str, default is Undefined, required
        Name must match the name of one entry in pod.spec.resourceClaims of
        the Pod where this field is used. It makes that resource available
        inside a container.
    request : str, default is Undefined, optional
        Request is the name chosen for a request in the referenced claim.
        If empty, everything from the claim is made available, otherwise
        only the result of this request.
    """

    name: str

    request?: str

schema RabbitmqClusterV1beta1ResourcesClaims:
    r"""
    rabbitmq cluster v1beta1 resources claims

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    request : str, default is Undefined, optional
        request
    """

    name: str

    request?: str

schema RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNodeSelectorTerms:
    r"""
    A null or empty node selector term matches no objects. The requirements of
    them are ANDed.
    The TopologySelectorTerm type implements a subset of the NodeSelectorTerm.

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1NodeSelectorTermsMatchExpressions], default is Undefined, optional
        A list of node selector requirements by node's labels.
    matchFields : [RabbitmqClusterV1beta1NodeSelectorTermsMatchFields], default is Undefined, optional
        A list of node selector requirements by node's fields.
    """

    matchExpressions?: [RabbitmqClusterV1beta1NodeSelectorTermsMatchExpressions]

    matchFields?: [RabbitmqClusterV1beta1NodeSelectorTermsMatchFields]

schema RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNodeSelectorTermsMatchFields:
    r"""
    rabbitmq cluster v1beta1 required during scheduling ignored during execution node selector terms match fields

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNodeSelectorTermsMatchExpressions:
    r"""
    rabbitmq cluster v1beta1 required during scheduling ignored during execution node selector terms match expressions

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelector:
    r"""
    A label query over the set of namespaces that the term applies to.
    The term is applied to the union of the namespaces selected by this field
    and the ones listed in the namespaces field.
    null selector and null or empty namespaces list means "this pod's namespace".
    An empty selector ({}) matches all namespaces.

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelectorMatchExpressions], default is Undefined, optional
        matchExpressions is a list of label selector requirements. The requirements are ANDed.
    matchLabels : {str:str}, default is Undefined, optional
        matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels
        map is equivalent to an element of matchExpressions, whose key field is "key", the
        operator is "In", and the values array contains only "value". The requirements are ANDed.
    """

    matchExpressions?: [RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelectorMatchExpressions:
    r"""
    A label selector requirement is a selector that contains values, a key, and an operator that
    relates the key and values.

    Attributes
    ----------
    key : str, default is Undefined, required
        key is the label key that the selector applies to.
    operator : str, default is Undefined, required
        operator represents a key's relationship to a set of values.
        Valid operators are In, NotIn, Exists and DoesNotExist.
    values : [str], default is Undefined, optional
        values is an array of string values. If the operator is In or NotIn,
        the values array must be non-empty. If the operator is Exists or DoesNotExist,
        the values array must be empty. This array is replaced during a strategic
        merge patch.
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionLabelSelector:
    r"""
    A label query over a set of resources, in this case pods.
    If it's null, this PodAffinityTerm matches with no Pods.

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionLabelSelectorMatchExpressions], default is Undefined, optional
        matchExpressions is a list of label selector requirements. The requirements are ANDed.
    matchLabels : {str:str}, default is Undefined, optional
        matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels
        map is equivalent to an element of matchExpressions, whose key field is "key", the
        operator is "In", and the values array contains only "value". The requirements are ANDed.
    """

    matchExpressions?: [RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionLabelSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionLabelSelectorMatchExpressions:
    r"""
    A label selector requirement is a selector that contains values, a key, and an operator that
    relates the key and values.

    Attributes
    ----------
    key : str, default is Undefined, required
        key is the label key that the selector applies to.
    operator : str, default is Undefined, required
        operator represents a key's relationship to a set of values.
        Valid operators are In, NotIn, Exists and DoesNotExist.
    values : [str], default is Undefined, optional
        values is an array of string values. If the operator is In or NotIn,
        the values array must be non-empty. If the operator is Exists or DoesNotExist,
        the values array must be empty. This array is replaced during a strategic
        merge patch.
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1ReadinessProbeTCPSocket:
    r"""
    rabbitmq cluster v1beta1 readiness probe TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1ReadinessProbeHTTPGet:
    r"""
    rabbitmq cluster v1beta1 readiness probe HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1ReadinessProbeHTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1ReadinessProbeHTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1ReadinessProbeHTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 readiness probe HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1ReadinessProbeGrpc:
    r"""
    rabbitmq cluster v1beta1 readiness probe grpc

    Attributes
    ----------
    mode : str, default is Undefined, optional
        mode
    port : int, default is Undefined, required
        port
    service : str, default is Undefined, optional
        service
    """

    mode?: str

    port: int

    service?: str = ""

schema RabbitmqClusterV1beta1ReadinessProbeExec:
    r"""
    rabbitmq cluster v1beta1 readiness probe exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1RbdSecretRef:
    r"""
    rabbitmq cluster v1beta1 rbd secret ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    """

    name?: str = ""

schema RabbitmqClusterV1beta1ProjectedSources:
    r"""
    rabbitmq cluster v1beta1 projected sources

    Attributes
    ----------
    clusterTrustBundle : RabbitmqClusterV1beta1SourcesClusterTrustBundle, default is Undefined, optional
        cluster trust bundle
    configMap : RabbitmqClusterV1beta1SourcesConfigMap, default is Undefined, optional
        config map
    downwardAPI : RabbitmqClusterV1beta1SourcesDownwardAPI, default is Undefined, optional
        downward API
    podCertificate : RabbitmqClusterV1beta1SourcesPodCertificate, default is Undefined, optional
        pod certificate
    secret : RabbitmqClusterV1beta1SourcesSecret, default is Undefined, optional
        secret
    serviceAccountToken : RabbitmqClusterV1beta1SourcesServiceAccountToken, default is Undefined, optional
        service account token
    """

    clusterTrustBundle?: RabbitmqClusterV1beta1SourcesClusterTrustBundle

    configMap?: RabbitmqClusterV1beta1SourcesConfigMap

    downwardAPI?: RabbitmqClusterV1beta1SourcesDownwardAPI

    podCertificate?: RabbitmqClusterV1beta1SourcesPodCertificate

    secret?: RabbitmqClusterV1beta1SourcesSecret

    serviceAccountToken?: RabbitmqClusterV1beta1SourcesServiceAccountToken

schema RabbitmqClusterV1beta1ProjectedSourcesSecret:
    r"""
    rabbitmq cluster v1beta1 projected sources secret

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    mode : int, default is Undefined, optional
        mode
    path : str, default is Undefined, required
        path
    user : int, default is Undefined, optional
        user
    """

    key: str

    mode?: int

    path: str

    user?: int

schema RabbitmqClusterV1beta1ProjectedSourcesDownwardAPI:
    r"""
    rabbitmq cluster v1beta1 projected sources downward API

    Attributes
    ----------
    fieldRef : RabbitmqClusterV1beta1SourcesDownwardAPIFieldRef, default is Undefined, optional
        field ref
    mode : int, default is Undefined, optional
        mode
    path : str, default is Undefined, required
        path
    resourceFieldRef : RabbitmqClusterV1beta1SourcesDownwardAPIResourceFieldRef, default is Undefined, optional
        resource field ref
    user : int, default is Undefined, optional
        user
    """

    fieldRef?: RabbitmqClusterV1beta1SourcesDownwardAPIFieldRef

    mode?: int

    path: str

    resourceFieldRef?: RabbitmqClusterV1beta1SourcesDownwardAPIResourceFieldRef

    user?: int

schema RabbitmqClusterV1beta1ProjectedSourcesConfigMap:
    r"""
    rabbitmq cluster v1beta1 projected sources config map

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    mode : int, default is Undefined, optional
        mode
    path : str, default is Undefined, required
        path
    user : int, default is Undefined, optional
        user
    """

    key: str

    mode?: int

    path: str

    user?: int

schema RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPreference:
    r"""
    A node selector term, associated with the corresponding weight.

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1PreferenceMatchExpressions], default is Undefined, optional
        A list of node selector requirements by node's labels.
    matchFields : [RabbitmqClusterV1beta1PreferenceMatchFields], default is Undefined, optional
        A list of node selector requirements by node's fields.
    """

    matchExpressions?: [RabbitmqClusterV1beta1PreferenceMatchExpressions]

    matchFields?: [RabbitmqClusterV1beta1PreferenceMatchFields]

schema RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPreferenceMatchFields:
    r"""
    rabbitmq cluster v1beta1 preferred during scheduling ignored during execution preference match fields

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPreferenceMatchExpressions:
    r"""
    rabbitmq cluster v1beta1 preferred during scheduling ignored during execution preference match expressions

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTerm:
    r"""
    Required. A pod affinity term, associated with the corresponding weight.

    Attributes
    ----------
    labelSelector : RabbitmqClusterV1beta1PodAffinityTermLabelSelector, default is Undefined, optional
        label selector
    matchLabelKeys : [str], default is Undefined, optional
        MatchLabelKeys is a set of pod label keys to select which pods will
        be taken into consideration. The keys are used to lookup values from the
        incoming pod labels, those key-value labels are merged with `labelSelector` as `key in (value)`
        to select the group of existing pods which pods will be taken into consideration
        for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming
        pod labels will be ignored. The default value is empty.
        The same key is forbidden to exist in both matchLabelKeys and labelSelector.
        Also, matchLabelKeys cannot be set when labelSelector isn't set.
    mismatchLabelKeys : [str], default is Undefined, optional
        MismatchLabelKeys is a set of pod label keys to select which pods will
        be taken into consideration. The keys are used to lookup values from the
        incoming pod labels, those key-value labels are merged with `labelSelector` as `key notin (value)`
        to select the group of existing pods which pods will be taken into consideration
        for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming
        pod labels will be ignored. The default value is empty.
        The same key is forbidden to exist in both mismatchLabelKeys and labelSelector.
        Also, mismatchLabelKeys cannot be set when labelSelector isn't set.
    namespaceSelector : RabbitmqClusterV1beta1PodAffinityTermNamespaceSelector, default is Undefined, optional
        namespace selector
    namespaces : [str], default is Undefined, optional
        namespaces specifies a static list of namespace names that the term applies to.
        The term is applied to the union of the namespaces listed in this field
        and the ones selected by namespaceSelector.
        null or empty namespaces list and null namespaceSelector means "this pod's namespace".
    topologyKey : str, default is Undefined, required
        This pod should be co-located (affinity) or not co-located (anti-affinity) with the pods matching
        the labelSelector in the specified namespaces, where co-located is defined as running on a node
        whose value of the label with key topologyKey matches that of any node on which any of the
        selected pods is running.
        Empty topologyKey is not allowed.
    """

    labelSelector?: RabbitmqClusterV1beta1PodAffinityTermLabelSelector

    matchLabelKeys?: [str]

    mismatchLabelKeys?: [str]

    namespaceSelector?: RabbitmqClusterV1beta1PodAffinityTermNamespaceSelector

    namespaces?: [str]

    topologyKey: str

schema RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermNamespaceSelector:
    r"""
    A label query over the set of namespaces that the term applies to.
    The term is applied to the union of the namespaces selected by this field
    and the ones listed in the namespaces field.
    null selector and null or empty namespaces list means "this pod's namespace".
    An empty selector ({}) matches all namespaces.

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1PodAffinityTermNamespaceSelectorMatchExpressions], default is Undefined, optional
        matchExpressions is a list of label selector requirements. The requirements are ANDed.
    matchLabels : {str:str}, default is Undefined, optional
        matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels
        map is equivalent to an element of matchExpressions, whose key field is "key", the
        operator is "In", and the values array contains only "value". The requirements are ANDed.
    """

    matchExpressions?: [RabbitmqClusterV1beta1PodAffinityTermNamespaceSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermNamespaceSelectorMatchExpressions:
    r"""
    rabbitmq cluster v1beta1 preferred during scheduling ignored during execution pod affinity term namespace selector match expressions

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermLabelSelector:
    r"""
    A label query over a set of resources, in this case pods.
    If it's null, this PodAffinityTerm matches with no Pods.

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1PodAffinityTermLabelSelectorMatchExpressions], default is Undefined, optional
        matchExpressions is a list of label selector requirements. The requirements are ANDed.
    matchLabels : {str:str}, default is Undefined, optional
        matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels
        map is equivalent to an element of matchExpressions, whose key field is "key", the
        operator is "In", and the values array contains only "value". The requirements are ANDed.
    """

    matchExpressions?: [RabbitmqClusterV1beta1PodAffinityTermLabelSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermLabelSelectorMatchExpressions:
    r"""
    rabbitmq cluster v1beta1 preferred during scheduling ignored during execution pod affinity term label selector match expressions

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1PreferenceMatchFields:
    r"""
    A node selector requirement is a selector that contains values, a key, and an operator
    that relates the key and values.

    Attributes
    ----------
    key : str, default is Undefined, required
        The label key that the selector applies to.
    operator : str, default is Undefined, required
        Represents a key's relationship to a set of values.
        Valid operators are In, NotIn, Exists, DoesNotExist. Gt, and Lt.
    values : [str], default is Undefined, optional
        An array of string values. If the operator is In or NotIn,
        the values array must be non-empty. If the operator is Exists or DoesNotExist,
        the values array must be empty. If the operator is Gt or Lt, the values
        array must have a single element, which will be interpreted as an integer.
        This array is replaced during a strategic merge patch.
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1PreferenceMatchExpressions:
    r"""
    A node selector requirement is a selector that contains values, a key, and an operator
    that relates the key and values.

    Attributes
    ----------
    key : str, default is Undefined, required
        The label key that the selector applies to.
    operator : str, default is Undefined, required
        Represents a key's relationship to a set of values.
        Valid operators are In, NotIn, Exists, DoesNotExist. Gt, and Lt.
    values : [str], default is Undefined, optional
        An array of string values. If the operator is In or NotIn,
        the values array must be non-empty. If the operator is Exists or DoesNotExist,
        the values array must be empty. If the operator is Gt or Lt, the values
        array must have a single element, which will be interpreted as an integer.
        This array is replaced during a strategic merge patch.
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1PreStopTCPSocket:
    r"""
    rabbitmq cluster v1beta1 pre stop TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1PreStopSleep:
    r"""
    rabbitmq cluster v1beta1 pre stop sleep

    Attributes
    ----------
    seconds : int, default is Undefined, required
        seconds
    """

    seconds: int

schema RabbitmqClusterV1beta1PreStopHTTPGet:
    r"""
    rabbitmq cluster v1beta1 pre stop HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1PreStopHTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1PreStopHTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1PreStopHTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 pre stop HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1PreStopExec:
    r"""
    rabbitmq cluster v1beta1 pre stop exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1PostStartTCPSocket:
    r"""
    rabbitmq cluster v1beta1 post start TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1PostStartSleep:
    r"""
    rabbitmq cluster v1beta1 post start sleep

    Attributes
    ----------
    seconds : int, default is Undefined, required
        seconds
    """

    seconds: int

schema RabbitmqClusterV1beta1PostStartHTTPGet:
    r"""
    rabbitmq cluster v1beta1 post start HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1HTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1HTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1PostStartHTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 post start HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1PostStartExec:
    r"""
    rabbitmq cluster v1beta1 post start exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecution:
    r"""
    Defines a set of pods (namely those matching the labelSelector
    relative to the given namespace(s)) that this pod should be
    co-located (affinity) or not co-located (anti-affinity) with,
    where co-located is defined as running on a node whose value of
    the label with key <topologyKey> matches that of any node on which
    a pod of the set of pods is running

    Attributes
    ----------
    labelSelector : RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelector, default is Undefined, optional
        label selector
    matchLabelKeys : [str], default is Undefined, optional
        MatchLabelKeys is a set of pod label keys to select which pods will
        be taken into consideration. The keys are used to lookup values from the
        incoming pod labels, those key-value labels are merged with `labelSelector` as `key in (value)`
        to select the group of existing pods which pods will be taken into consideration
        for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming
        pod labels will be ignored. The default value is empty.
        The same key is forbidden to exist in both matchLabelKeys and labelSelector.
        Also, matchLabelKeys cannot be set when labelSelector isn't set.
    mismatchLabelKeys : [str], default is Undefined, optional
        MismatchLabelKeys is a set of pod label keys to select which pods will
        be taken into consideration. The keys are used to lookup values from the
        incoming pod labels, those key-value labels are merged with `labelSelector` as `key notin (value)`
        to select the group of existing pods which pods will be taken into consideration
        for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming
        pod labels will be ignored. The default value is empty.
        The same key is forbidden to exist in both mismatchLabelKeys and labelSelector.
        Also, mismatchLabelKeys cannot be set when labelSelector isn't set.
    namespaceSelector : RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelector, default is Undefined, optional
        namespace selector
    namespaces : [str], default is Undefined, optional
        namespaces specifies a static list of namespace names that the term applies to.
        The term is applied to the union of the namespaces listed in this field
        and the ones selected by namespaceSelector.
        null or empty namespaces list and null namespaceSelector means "this pod's namespace".
    topologyKey : str, default is Undefined, required
        This pod should be co-located (affinity) or not co-located (anti-affinity) with the pods matching
        the labelSelector in the specified namespaces, where co-located is defined as running on a node
        whose value of the label with key topologyKey matches that of any node on which any of the
        selected pods is running.
        Empty topologyKey is not allowed.
    """

    labelSelector?: RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelector

    matchLabelKeys?: [str]

    mismatchLabelKeys?: [str]

    namespaceSelector?: RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelector

    namespaces?: [str]

    topologyKey: str

schema RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelector:
    r"""
    A label query over the set of namespaces that the term applies to.
    The term is applied to the union of the namespaces selected by this field
    and the ones listed in the namespaces field.
    null selector and null or empty namespaces list means "this pod's namespace".
    An empty selector ({}) matches all namespaces.

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelectorMatchExpressions], default is Undefined, optional
        matchExpressions is a list of label selector requirements. The requirements are ANDed.
    matchLabels : {str:str}, default is Undefined, optional
        matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels
        map is equivalent to an element of matchExpressions, whose key field is "key", the
        operator is "In", and the values array contains only "value". The requirements are ANDed.
    """

    matchExpressions?: [RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelectorMatchExpressions:
    r"""
    A label selector requirement is a selector that contains values, a key, and an operator that
    relates the key and values.

    Attributes
    ----------
    key : str, default is Undefined, required
        key is the label key that the selector applies to.
    operator : str, default is Undefined, required
        operator represents a key's relationship to a set of values.
        Valid operators are In, NotIn, Exists and DoesNotExist.
    values : [str], default is Undefined, optional
        values is an array of string values. If the operator is In or NotIn,
        the values array must be non-empty. If the operator is Exists or DoesNotExist,
        the values array must be empty. This array is replaced during a strategic
        merge patch.
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelector:
    r"""
    A label query over a set of resources, in this case pods.
    If it's null, this PodAffinityTerm matches with no Pods.

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelectorMatchExpressions], default is Undefined, optional
        matchExpressions is a list of label selector requirements. The requirements are ANDed.
    matchLabels : {str:str}, default is Undefined, optional
        matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels
        map is equivalent to an element of matchExpressions, whose key field is "key", the
        operator is "In", and the values array contains only "value". The requirements are ANDed.
    """

    matchExpressions?: [RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelectorMatchExpressions:
    r"""
    A label selector requirement is a selector that contains values, a key, and an operator that
    relates the key and values.

    Attributes
    ----------
    key : str, default is Undefined, required
        key is the label key that the selector applies to.
    operator : str, default is Undefined, required
        operator represents a key's relationship to a set of values.
        Valid operators are In, NotIn, Exists and DoesNotExist.
    values : [str], default is Undefined, optional
        values is an array of string values. If the operator is In or NotIn,
        the values array must be non-empty. If the operator is Exists or DoesNotExist,
        the values array must be empty. This array is replaced during a strategic
        merge patch.
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1PodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecution:
    r"""
    The weights of all of the matched WeightedPodAffinityTerm fields are added per-node to find the most preferred node(s)

    Attributes
    ----------
    podAffinityTerm : RabbitmqClusterV1beta1PodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTerm, default is Undefined, required
        pod affinity term
    weight : int, default is Undefined, required
        weight associated with matching the corresponding podAffinityTerm,
        in the range 1-100.
    """

    podAffinityTerm: RabbitmqClusterV1beta1PodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTerm

    weight: int

schema RabbitmqClusterV1beta1PodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTerm:
    r"""
    Required. A pod affinity term, associated with the corresponding weight.

    Attributes
    ----------
    labelSelector : RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermLabelSelector, default is Undefined, optional
        label selector
    matchLabelKeys : [str], default is Undefined, optional
        MatchLabelKeys is a set of pod label keys to select which pods will
        be taken into consideration. The keys are used to lookup values from the
        incoming pod labels, those key-value labels are merged with `labelSelector` as `key in (value)`
        to select the group of existing pods which pods will be taken into consideration
        for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming
        pod labels will be ignored. The default value is empty.
        The same key is forbidden to exist in both matchLabelKeys and labelSelector.
        Also, matchLabelKeys cannot be set when labelSelector isn't set.
    mismatchLabelKeys : [str], default is Undefined, optional
        MismatchLabelKeys is a set of pod label keys to select which pods will
        be taken into consideration. The keys are used to lookup values from the
        incoming pod labels, those key-value labels are merged with `labelSelector` as `key notin (value)`
        to select the group of existing pods which pods will be taken into consideration
        for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming
        pod labels will be ignored. The default value is empty.
        The same key is forbidden to exist in both mismatchLabelKeys and labelSelector.
        Also, mismatchLabelKeys cannot be set when labelSelector isn't set.
    namespaceSelector : RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermNamespaceSelector, default is Undefined, optional
        namespace selector
    namespaces : [str], default is Undefined, optional
        namespaces specifies a static list of namespace names that the term applies to.
        The term is applied to the union of the namespaces listed in this field
        and the ones selected by namespaceSelector.
        null or empty namespaces list and null namespaceSelector means "this pod's namespace".
    topologyKey : str, default is Undefined, required
        This pod should be co-located (affinity) or not co-located (anti-affinity) with the pods matching
        the labelSelector in the specified namespaces, where co-located is defined as running on a node
        whose value of the label with key topologyKey matches that of any node on which any of the
        selected pods is running.
        Empty topologyKey is not allowed.
    """

    labelSelector?: RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermLabelSelector

    matchLabelKeys?: [str]

    mismatchLabelKeys?: [str]

    namespaceSelector?: RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermNamespaceSelector

    namespaces?: [str]

    topologyKey: str

schema RabbitmqClusterV1beta1PodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermNamespaceSelector:
    r"""
    rabbitmq cluster v1beta1 pod anti affinity preferred during scheduling ignored during execution pod affinity term namespace selector

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1NamespaceSelectorMatchExpressions2], default is Undefined, optional
        match expressions
    matchLabels : {str:str}, default is Undefined, optional
        match labels
    """

    matchExpressions?: [RabbitmqClusterV1beta1NamespaceSelectorMatchExpressions2]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1PodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermLabelSelector:
    r"""
    rabbitmq cluster v1beta1 pod anti affinity preferred during scheduling ignored during execution pod affinity term label selector

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1LabelSelectorMatchExpressions2], default is Undefined, optional
        match expressions
    matchLabels : {str:str}, default is Undefined, optional
        match labels
    """

    matchExpressions?: [RabbitmqClusterV1beta1LabelSelectorMatchExpressions2]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1PodAffinityTermNamespaceSelector:
    r"""
    A label query over the set of namespaces that the term applies to.
    The term is applied to the union of the namespaces selected by this field
    and the ones listed in the namespaces field.
    null selector and null or empty namespaces list means "this pod's namespace".
    An empty selector ({}) matches all namespaces.

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1NamespaceSelectorMatchExpressions], default is Undefined, optional
        matchExpressions is a list of label selector requirements. The requirements are ANDed.
    matchLabels : {str:str}, default is Undefined, optional
        matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels
        map is equivalent to an element of matchExpressions, whose key field is "key", the
        operator is "In", and the values array contains only "value". The requirements are ANDed.
    """

    matchExpressions?: [RabbitmqClusterV1beta1NamespaceSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1PodAffinityTermNamespaceSelectorMatchExpressions:
    r"""
    A label selector requirement is a selector that contains values, a key, and an operator that
    relates the key and values.

    Attributes
    ----------
    key : str, default is Undefined, required
        key is the label key that the selector applies to.
    operator : str, default is Undefined, required
        operator represents a key's relationship to a set of values.
        Valid operators are In, NotIn, Exists and DoesNotExist.
    values : [str], default is Undefined, optional
        values is an array of string values. If the operator is In or NotIn,
        the values array must be non-empty. If the operator is Exists or DoesNotExist,
        the values array must be empty. This array is replaced during a strategic
        merge patch.
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1PodAffinityTermLabelSelector:
    r"""
    A label query over a set of resources, in this case pods.
    If it's null, this PodAffinityTerm matches with no Pods.

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1LabelSelectorMatchExpressions], default is Undefined, optional
        matchExpressions is a list of label selector requirements. The requirements are ANDed.
    matchLabels : {str:str}, default is Undefined, optional
        matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels
        map is equivalent to an element of matchExpressions, whose key field is "key", the
        operator is "In", and the values array contains only "value". The requirements are ANDed.
    """

    matchExpressions?: [RabbitmqClusterV1beta1LabelSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1PodAffinityTermLabelSelectorMatchExpressions:
    r"""
    A label selector requirement is a selector that contains values, a key, and an operator that
    relates the key and values.

    Attributes
    ----------
    key : str, default is Undefined, required
        key is the label key that the selector applies to.
    operator : str, default is Undefined, required
        operator represents a key's relationship to a set of values.
        Valid operators are In, NotIn, Exists and DoesNotExist.
    values : [str], default is Undefined, optional
        values is an array of string values. If the operator is In or NotIn,
        the values array must be non-empty. If the operator is Exists or DoesNotExist,
        the values array must be empty. This array is replaced during a strategic
        merge patch.
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecution:
    r"""
    Defines a set of pods (namely those matching the labelSelector
    relative to the given namespace(s)) that this pod should be
    co-located (affinity) or not co-located (anti-affinity) with,
    where co-located is defined as running on a node whose value of
    the label with key <topologyKey> matches that of any node on which
    a pod of the set of pods is running

    Attributes
    ----------
    labelSelector : RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionLabelSelector, default is Undefined, optional
        label selector
    matchLabelKeys : [str], default is Undefined, optional
        MatchLabelKeys is a set of pod label keys to select which pods will
        be taken into consideration. The keys are used to lookup values from the
        incoming pod labels, those key-value labels are merged with `labelSelector` as `key in (value)`
        to select the group of existing pods which pods will be taken into consideration
        for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming
        pod labels will be ignored. The default value is empty.
        The same key is forbidden to exist in both matchLabelKeys and labelSelector.
        Also, matchLabelKeys cannot be set when labelSelector isn't set.
    mismatchLabelKeys : [str], default is Undefined, optional
        MismatchLabelKeys is a set of pod label keys to select which pods will
        be taken into consideration. The keys are used to lookup values from the
        incoming pod labels, those key-value labels are merged with `labelSelector` as `key notin (value)`
        to select the group of existing pods which pods will be taken into consideration
        for the incoming pod's pod (anti) affinity. Keys that don't exist in the incoming
        pod labels will be ignored. The default value is empty.
        The same key is forbidden to exist in both mismatchLabelKeys and labelSelector.
        Also, mismatchLabelKeys cannot be set when labelSelector isn't set.
    namespaceSelector : RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelector, default is Undefined, optional
        namespace selector
    namespaces : [str], default is Undefined, optional
        namespaces specifies a static list of namespace names that the term applies to.
        The term is applied to the union of the namespaces listed in this field
        and the ones selected by namespaceSelector.
        null or empty namespaces list and null namespaceSelector means "this pod's namespace".
    topologyKey : str, default is Undefined, required
        This pod should be co-located (affinity) or not co-located (anti-affinity) with the pods matching
        the labelSelector in the specified namespaces, where co-located is defined as running on a node
        whose value of the label with key topologyKey matches that of any node on which any of the
        selected pods is running.
        Empty topologyKey is not allowed.
    """

    labelSelector?: RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionLabelSelector

    matchLabelKeys?: [str]

    mismatchLabelKeys?: [str]

    namespaceSelector?: RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelector

    namespaces?: [str]

    topologyKey: str

schema RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelector:
    r"""
    rabbitmq cluster v1beta1 pod affinity required during scheduling ignored during execution namespace selector

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelectorMatchExpressions], default is Undefined, optional
        match expressions
    matchLabels : {str:str}, default is Undefined, optional
        match labels
    """

    matchExpressions?: [RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelectorMatchExpressions:
    r"""
    rabbitmq cluster v1beta1 pod affinity required during scheduling ignored during execution namespace selector match expressions

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelector:
    r"""
    rabbitmq cluster v1beta1 pod affinity required during scheduling ignored during execution label selector

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelectorMatchExpressions], default is Undefined, optional
        match expressions
    matchLabels : {str:str}, default is Undefined, optional
        match labels
    """

    matchExpressions?: [RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelectorMatchExpressions:
    r"""
    rabbitmq cluster v1beta1 pod affinity required during scheduling ignored during execution label selector match expressions

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1PodAffinityPreferredDuringSchedulingIgnoredDuringExecution:
    r"""
    The weights of all of the matched WeightedPodAffinityTerm fields are added per-node to find the most preferred node(s)

    Attributes
    ----------
    podAffinityTerm : RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTerm, default is Undefined, required
        pod affinity term
    weight : int, default is Undefined, required
        weight associated with matching the corresponding podAffinityTerm,
        in the range 1-100.
    """

    podAffinityTerm: RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTerm

    weight: int

schema RabbitmqClusterV1beta1PodAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTerm:
    r"""
    rabbitmq cluster v1beta1 pod affinity preferred during scheduling ignored during execution pod affinity term

    Attributes
    ----------
    labelSelector : RabbitmqClusterV1beta1PodAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermLabelSelector, default is Undefined, optional
        label selector
    matchLabelKeys : [str], default is Undefined, optional
        match label keys
    mismatchLabelKeys : [str], default is Undefined, optional
        mismatch label keys
    namespaceSelector : RabbitmqClusterV1beta1PodAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermNamespaceSelector, default is Undefined, optional
        namespace selector
    namespaces : [str], default is Undefined, optional
        namespaces
    topologyKey : str, default is Undefined, required
        topology key
    """

    labelSelector?: RabbitmqClusterV1beta1PodAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermLabelSelector

    matchLabelKeys?: [str]

    mismatchLabelKeys?: [str]

    namespaceSelector?: RabbitmqClusterV1beta1PodAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermNamespaceSelector

    namespaces?: [str]

    topologyKey: str

schema RabbitmqClusterV1beta1PodAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermNamespaceSelector:
    r"""
    rabbitmq cluster v1beta1 pod affinity preferred during scheduling ignored during execution pod affinity term namespace selector

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermNamespaceSelectorMatchExpressions], default is Undefined, optional
        match expressions
    matchLabels : {str:str}, default is Undefined, optional
        match labels
    """

    matchExpressions?: [RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermNamespaceSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1PodAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermLabelSelector:
    r"""
    rabbitmq cluster v1beta1 pod affinity preferred during scheduling ignored during execution pod affinity term label selector

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermLabelSelectorMatchExpressions], default is Undefined, optional
        match expressions
    matchLabels : {str:str}, default is Undefined, optional
        match labels
    """

    matchExpressions?: [RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermLabelSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1PersistenceEmptyDir:
    r"""
    EmptyDir configuration to be used when Storage is set to 0Gi.

    Attributes
    ----------
    medium : str, default is Undefined, optional
        Medium represents the storage medium for the EmptyDir volume.
        The default is "" which means to use the node's default medium.
        Must be an empty string (default) or Memory.
        More info: https://kubernetes.io/docs/concepts/storage/volumes#emptydir
    sizeLimit : int | str, default is Undefined, optional
        SizeLimit sets the size limit for EmptyDir volumes.
        The format of this field matches that defined by kubernetes/apimachinery.
        See https://pkg.go.dev/k8s.io/apimachinery/pkg/api/resource#Quantity for more info on the format of this field.
    """

    medium?: str

    sizeLimit?: int | str

    check:
        _regex_match(str(sizeLimit), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if sizeLimit

schema RabbitmqClusterV1beta1OverrideStatefulSet:
    r"""
    rabbitmq cluster v1beta1 override stateful set

    Attributes
    ----------
    metadata : RabbitmqClusterV1beta1StatefulSetMetadata, default is Undefined, optional
        metadata
    spec : RabbitmqClusterV1beta1StatefulSetSpec, default is Undefined, optional
        spec
    """

    metadata?: RabbitmqClusterV1beta1StatefulSetMetadata

    spec?: RabbitmqClusterV1beta1StatefulSetSpec

_regex_match = regex.match

schema RabbitmqClusterV1beta1OverrideService:
    r"""
    rabbitmq cluster v1beta1 override service

    Attributes
    ----------
    metadata : RabbitmqClusterV1beta1ServiceMetadata, default is Undefined, optional
        metadata
    spec : RabbitmqClusterV1beta1ServiceSpec, default is Undefined, optional
        spec
    """

    metadata?: RabbitmqClusterV1beta1ServiceMetadata

    spec?: RabbitmqClusterV1beta1ServiceSpec

schema RabbitmqClusterV1beta1NodeSelectorTermsMatchFields:
    r"""
    A node selector requirement is a selector that contains values, a key, and an operator
    that relates the key and values.

    Attributes
    ----------
    key : str, default is Undefined, required
        The label key that the selector applies to.
    operator : str, default is Undefined, required
        Represents a key's relationship to a set of values.
        Valid operators are In, NotIn, Exists, DoesNotExist. Gt, and Lt.
    values : [str], default is Undefined, optional
        An array of string values. If the operator is In or NotIn,
        the values array must be non-empty. If the operator is Exists or DoesNotExist,
        the values array must be empty. If the operator is Gt or Lt, the values
        array must have a single element, which will be interpreted as an integer.
        This array is replaced during a strategic merge patch.
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1NodeSelectorTermsMatchExpressions:
    r"""
    A node selector requirement is a selector that contains values, a key, and an operator
    that relates the key and values.

    Attributes
    ----------
    key : str, default is Undefined, required
        The label key that the selector applies to.
    operator : str, default is Undefined, required
        Represents a key's relationship to a set of values.
        Valid operators are In, NotIn, Exists, DoesNotExist. Gt, and Lt.
    values : [str], default is Undefined, optional
        An array of string values. If the operator is In or NotIn,
        the values array must be non-empty. If the operator is Exists or DoesNotExist,
        the values array must be empty. If the operator is Gt or Lt, the values
        array must have a single element, which will be interpreted as an integer.
        This array is replaced during a strategic merge patch.
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1NodeAffinityRequiredDuringSchedulingIgnoredDuringExecution:
    r"""
    If the affinity requirements specified by this field are not met at
    scheduling time, the pod will not be scheduled onto the node.
    If the affinity requirements specified by this field cease to be met
    at some point during pod execution (e.g. due to an update), the system
    may or may not try to eventually evict the pod from its node.

    Attributes
    ----------
    nodeSelectorTerms : [RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNodeSelectorTerms], default is Undefined, required
        Required. A list of node selector terms. The terms are ORed.
    """

    nodeSelectorTerms: [RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNodeSelectorTerms]

schema RabbitmqClusterV1beta1NodeAffinityRequiredDuringSchedulingIgnoredDuringExecutionNodeSelectorTerms:
    r"""
    rabbitmq cluster v1beta1 node affinity required during scheduling ignored during execution node selector terms

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNodeSelectorTermsMatchExpressions], default is Undefined, optional
        match expressions
    matchFields : [RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNodeSelectorTermsMatchFields], default is Undefined, optional
        match fields
    """

    matchExpressions?: [RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNodeSelectorTermsMatchExpressions]

    matchFields?: [RabbitmqClusterV1beta1RequiredDuringSchedulingIgnoredDuringExecutionNodeSelectorTermsMatchFields]

schema RabbitmqClusterV1beta1NodeAffinityPreferredDuringSchedulingIgnoredDuringExecution:
    r"""
    An empty preferred scheduling term matches all objects with implicit weight 0
    (i.e. it's a no-op). A null preferred scheduling term matches no objects (i.e. is also a no-op).

    Attributes
    ----------
    preference : RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPreference, default is Undefined, required
        preference
    weight : int, default is Undefined, required
        Weight associated with matching the corresponding nodeSelectorTerm, in the range 1-100.
    """

    preference: RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPreference

    weight: int

schema RabbitmqClusterV1beta1NodeAffinityPreferredDuringSchedulingIgnoredDuringExecutionPreference:
    r"""
    rabbitmq cluster v1beta1 node affinity preferred during scheduling ignored during execution preference

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPreferenceMatchExpressions], default is Undefined, optional
        match expressions
    matchFields : [RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPreferenceMatchFields], default is Undefined, optional
        match fields
    """

    matchExpressions?: [RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPreferenceMatchExpressions]

    matchFields?: [RabbitmqClusterV1beta1PreferredDuringSchedulingIgnoredDuringExecutionPreferenceMatchFields]

schema RabbitmqClusterV1beta1NamespaceSelectorMatchExpressions3:
    r"""
    rabbitmq cluster v1beta1 namespace selector match expressions3

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1NamespaceSelectorMatchExpressions2:
    r"""
    rabbitmq cluster v1beta1 namespace selector match expressions2

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1NamespaceSelectorMatchExpressions:
    r"""
    A label selector requirement is a selector that contains values, a key, and an operator that
    relates the key and values.

    Attributes
    ----------
    key : str, default is Undefined, required
        key is the label key that the selector applies to.
    operator : str, default is Undefined, required
        operator represents a key's relationship to a set of values.
        Valid operators are In, NotIn, Exists and DoesNotExist.
    values : [str], default is Undefined, optional
        values is an array of string values. If the operator is In or NotIn,
        the values array must be non-empty. If the operator is Exists or DoesNotExist,
        the values array must be empty. This array is replaced during a strategic
        merge patch.
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1LivenessProbeTCPSocket:
    r"""
    rabbitmq cluster v1beta1 liveness probe TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1LivenessProbeHTTPGet:
    r"""
    rabbitmq cluster v1beta1 liveness probe HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1LivenessProbeHTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1LivenessProbeHTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1LivenessProbeHTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 liveness probe HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1LivenessProbeGrpc:
    r"""
    rabbitmq cluster v1beta1 liveness probe grpc

    Attributes
    ----------
    mode : str, default is Undefined, optional
        mode
    port : int, default is Undefined, required
        port
    service : str, default is Undefined, optional
        service
    """

    mode?: str

    port: int

    service?: str = ""

schema RabbitmqClusterV1beta1LivenessProbeExec:
    r"""
    rabbitmq cluster v1beta1 liveness probe exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1LifecyclePreStop:
    r"""
    rabbitmq cluster v1beta1 lifecycle pre stop

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1PreStopExec, default is Undefined, optional
        exec
    httpGet : RabbitmqClusterV1beta1PreStopHTTPGet, default is Undefined, optional
        http get
    sleep : RabbitmqClusterV1beta1PreStopSleep, default is Undefined, optional
        sleep
    tcpSocket : RabbitmqClusterV1beta1PreStopTCPSocket, default is Undefined, optional
        tcp socket
    """

    exec?: RabbitmqClusterV1beta1PreStopExec

    httpGet?: RabbitmqClusterV1beta1PreStopHTTPGet

    sleep?: RabbitmqClusterV1beta1PreStopSleep

    tcpSocket?: RabbitmqClusterV1beta1PreStopTCPSocket

schema RabbitmqClusterV1beta1LifecyclePreStopTCPSocket:
    r"""
    rabbitmq cluster v1beta1 lifecycle pre stop TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1LifecyclePreStopSleep:
    r"""
    rabbitmq cluster v1beta1 lifecycle pre stop sleep

    Attributes
    ----------
    seconds : int, default is Undefined, required
        seconds
    """

    seconds: int

schema RabbitmqClusterV1beta1LifecyclePreStopHTTPGet:
    r"""
    rabbitmq cluster v1beta1 lifecycle pre stop HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1LifecyclePreStopHTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1LifecyclePreStopHTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1LifecyclePreStopHTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 lifecycle pre stop HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1LifecyclePreStopExec:
    r"""
    rabbitmq cluster v1beta1 lifecycle pre stop exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1LifecyclePostStart:
    r"""
    rabbitmq cluster v1beta1 lifecycle post start

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1PostStartExec, default is Undefined, optional
        exec
    httpGet : RabbitmqClusterV1beta1PostStartHTTPGet, default is Undefined, optional
        http get
    sleep : RabbitmqClusterV1beta1PostStartSleep, default is Undefined, optional
        sleep
    tcpSocket : RabbitmqClusterV1beta1PostStartTCPSocket, default is Undefined, optional
        tcp socket
    """

    exec?: RabbitmqClusterV1beta1PostStartExec

    httpGet?: RabbitmqClusterV1beta1PostStartHTTPGet

    sleep?: RabbitmqClusterV1beta1PostStartSleep

    tcpSocket?: RabbitmqClusterV1beta1PostStartTCPSocket

schema RabbitmqClusterV1beta1LifecyclePostStartTCPSocket:
    r"""
    rabbitmq cluster v1beta1 lifecycle post start TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1LifecyclePostStartSleep:
    r"""
    rabbitmq cluster v1beta1 lifecycle post start sleep

    Attributes
    ----------
    seconds : int, default is Undefined, required
        seconds
    """

    seconds: int

schema RabbitmqClusterV1beta1LifecyclePostStartHTTPGet:
    r"""
    rabbitmq cluster v1beta1 lifecycle post start HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1PostStartHTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1PostStartHTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1LifecyclePostStartHTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 lifecycle post start HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1LifecyclePostStartExec:
    r"""
    rabbitmq cluster v1beta1 lifecycle post start exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1LabelSelectorMatchExpressions3:
    r"""
    rabbitmq cluster v1beta1 label selector match expressions3

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1LabelSelectorMatchExpressions2:
    r"""
    rabbitmq cluster v1beta1 label selector match expressions2

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1LabelSelectorMatchExpressions:
    r"""
    A label selector requirement is a selector that contains values, a key, and an operator that
    relates the key and values.

    Attributes
    ----------
    key : str, default is Undefined, required
        key is the label key that the selector applies to.
    operator : str, default is Undefined, required
        operator represents a key's relationship to a set of values.
        Valid operators are In, NotIn, Exists and DoesNotExist.
    values : [str], default is Undefined, optional
        values is an array of string values. If the operator is In or NotIn,
        the values array must be non-empty. If the operator is Exists or DoesNotExist,
        the values array must be empty. This array is replaced during a strategic
        merge patch.
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1IscsiSecretRef:
    r"""
    rabbitmq cluster v1beta1 iscsi secret ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    """

    name?: str = ""

schema RabbitmqClusterV1beta1InterNodeIssuerRef:
    r"""
    Reference to the cert-manager Issuer or ClusterIssuer that issues the inter-node mTLS certificates.
    Must be a CA-type issuer.

    Attributes
    ----------
    group : str, default is "cert-manager.io", optional
        Group of the issuer resource.
    kind : str, default is "Issuer", optional
        Kind of the issuer resource: Issuer or ClusterIssuer.
    name : str, default is Undefined, required
        Name of the cert-manager Issuer or ClusterIssuer.
    """

    group?: str = "cert-manager.io"

    kind?: "Issuer" | "ClusterIssuer" = "Issuer"

    name: str

    check:
        len(group) <= 253 if group not in [None, Undefined]
        len(group) >= 1 if group not in [None, Undefined]
        len(name) <= 253
        len(name) >= 1

schema RabbitmqClusterV1beta1InitContainersVolumeMounts:
    r"""
    rabbitmq cluster v1beta1 init containers volume mounts

    Attributes
    ----------
    bindMountOptions : [str], default is Undefined, optional
        bind mount options
    mountPath : str, default is Undefined, required
        mount path
    mountPropagation : str, default is Undefined, optional
        mount propagation
    name : str, default is Undefined, required
        name
    readOnly : bool, default is Undefined, optional
        read only
    recursiveReadOnly : str, default is Undefined, optional
        recursive read only
    subPath : str, default is Undefined, optional
        sub path
    subPathExpr : str, default is Undefined, optional
        sub path expr
    """

    bindMountOptions?: [str]

    mountPath: str

    mountPropagation?: str

    name: str

    readOnly?: bool

    recursiveReadOnly?: str

    subPath?: str

    subPathExpr?: str

schema RabbitmqClusterV1beta1InitContainersVolumeDevices:
    r"""
    rabbitmq cluster v1beta1 init containers volume devices

    Attributes
    ----------
    devicePath : str, default is Undefined, required
        device path
    name : str, default is Undefined, required
        name
    """

    devicePath: str

    name: str

schema RabbitmqClusterV1beta1InitContainersStartupProbe:
    r"""
    rabbitmq cluster v1beta1 init containers startup probe

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1InitContainersStartupProbeExec, default is Undefined, optional
        exec
    failureThreshold : int, default is Undefined, optional
        failure threshold
    grpc : RabbitmqClusterV1beta1InitContainersStartupProbeGrpc, default is Undefined, optional
        grpc
    httpGet : RabbitmqClusterV1beta1InitContainersStartupProbeHTTPGet, default is Undefined, optional
        http get
    initialDelaySeconds : int, default is Undefined, optional
        initial delay seconds
    periodSeconds : int, default is Undefined, optional
        period seconds
    successThreshold : int, default is Undefined, optional
        success threshold
    tcpSocket : RabbitmqClusterV1beta1InitContainersStartupProbeTCPSocket, default is Undefined, optional
        tcp socket
    terminationGracePeriodSeconds : int, default is Undefined, optional
        termination grace period seconds
    timeoutSeconds : int, default is Undefined, optional
        timeout seconds
    """

    exec?: RabbitmqClusterV1beta1InitContainersStartupProbeExec

    failureThreshold?: int

    grpc?: RabbitmqClusterV1beta1InitContainersStartupProbeGrpc

    httpGet?: RabbitmqClusterV1beta1InitContainersStartupProbeHTTPGet

    initialDelaySeconds?: int

    periodSeconds?: int

    successThreshold?: int

    tcpSocket?: RabbitmqClusterV1beta1InitContainersStartupProbeTCPSocket

    terminationGracePeriodSeconds?: int

    timeoutSeconds?: int

schema RabbitmqClusterV1beta1InitContainersStartupProbeTCPSocket:
    r"""
    rabbitmq cluster v1beta1 init containers startup probe TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1InitContainersStartupProbeHTTPGet:
    r"""
    rabbitmq cluster v1beta1 init containers startup probe HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1InitContainersStartupProbeHTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1InitContainersStartupProbeHTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1InitContainersStartupProbeHTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 init containers startup probe HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1InitContainersStartupProbeGrpc:
    r"""
    rabbitmq cluster v1beta1 init containers startup probe grpc

    Attributes
    ----------
    mode : str, default is Undefined, optional
        mode
    port : int, default is Undefined, required
        port
    service : str, default is Undefined, optional
        service
    """

    mode?: str

    port: int

    service?: str = ""

schema RabbitmqClusterV1beta1InitContainersStartupProbeExec:
    r"""
    rabbitmq cluster v1beta1 init containers startup probe exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1InitContainersSecurityContext:
    r"""
    rabbitmq cluster v1beta1 init containers security context

    Attributes
    ----------
    allowPrivilegeEscalation : bool, default is Undefined, optional
        allow privilege escalation
    appArmorProfile : RabbitmqClusterV1beta1InitContainersSecurityContextAppArmorProfile, default is Undefined, optional
        app armor profile
    capabilities : RabbitmqClusterV1beta1InitContainersSecurityContextCapabilities, default is Undefined, optional
        capabilities
    privileged : bool, default is Undefined, optional
        privileged
    procMount : str, default is Undefined, optional
        proc mount
    readOnlyRootFilesystem : bool, default is Undefined, optional
        read only root filesystem
    runAsGroup : int, default is Undefined, optional
        run as group
    runAsNonRoot : bool, default is Undefined, optional
        run as non root
    runAsUser : int, default is Undefined, optional
        run as user
    seLinuxOptions : RabbitmqClusterV1beta1InitContainersSecurityContextSeLinuxOptions, default is Undefined, optional
        se linux options
    seccompProfile : RabbitmqClusterV1beta1InitContainersSecurityContextSeccompProfile, default is Undefined, optional
        seccomp profile
    windowsOptions : RabbitmqClusterV1beta1InitContainersSecurityContextWindowsOptions, default is Undefined, optional
        windows options
    """

    allowPrivilegeEscalation?: bool

    appArmorProfile?: RabbitmqClusterV1beta1InitContainersSecurityContextAppArmorProfile

    capabilities?: RabbitmqClusterV1beta1InitContainersSecurityContextCapabilities

    privileged?: bool

    procMount?: str

    readOnlyRootFilesystem?: bool

    runAsGroup?: int

    runAsNonRoot?: bool

    runAsUser?: int

    seLinuxOptions?: RabbitmqClusterV1beta1InitContainersSecurityContextSeLinuxOptions

    seccompProfile?: RabbitmqClusterV1beta1InitContainersSecurityContextSeccompProfile

    windowsOptions?: RabbitmqClusterV1beta1InitContainersSecurityContextWindowsOptions

schema RabbitmqClusterV1beta1InitContainersSecurityContextWindowsOptions:
    r"""
    rabbitmq cluster v1beta1 init containers security context windows options

    Attributes
    ----------
    gmsaCredentialSpec : str, default is Undefined, optional
        gmsa credential spec
    gmsaCredentialSpecName : str, default is Undefined, optional
        gmsa credential spec name
    hostProcess : bool, default is Undefined, optional
        host process
    runAsUserName : str, default is Undefined, optional
        run as user name
    """

    gmsaCredentialSpec?: str

    gmsaCredentialSpecName?: str

    hostProcess?: bool

    runAsUserName?: str

schema RabbitmqClusterV1beta1InitContainersSecurityContextSeccompProfile:
    r"""
    rabbitmq cluster v1beta1 init containers security context seccomp profile

    Attributes
    ----------
    localhostProfile : str, default is Undefined, optional
        localhost profile
    $type : str, default is Undefined, required
        type
    """

    localhostProfile?: str

    $type: str

schema RabbitmqClusterV1beta1InitContainersSecurityContextSeLinuxOptions:
    r"""
    rabbitmq cluster v1beta1 init containers security context se linux options

    Attributes
    ----------
    level : str, default is Undefined, optional
        level
    role : str, default is Undefined, optional
        role
    $type : str, default is Undefined, optional
        type
    user : str, default is Undefined, optional
        user
    """

    level?: str

    role?: str

    $type?: str

    user?: str

schema RabbitmqClusterV1beta1InitContainersSecurityContextCapabilities:
    r"""
    rabbitmq cluster v1beta1 init containers security context capabilities

    Attributes
    ----------
    add : [str], default is Undefined, optional
        add
    drop : [str], default is Undefined, optional
        drop
    """

    add?: [str]

    drop?: [str]

schema RabbitmqClusterV1beta1InitContainersSecurityContextAppArmorProfile:
    r"""
    rabbitmq cluster v1beta1 init containers security context app armor profile

    Attributes
    ----------
    localhostProfile : str, default is Undefined, optional
        localhost profile
    $type : str, default is Undefined, required
        type
    """

    localhostProfile?: str

    $type: str

schema RabbitmqClusterV1beta1InitContainersRestartPolicyRules:
    r"""
    rabbitmq cluster v1beta1 init containers restart policy rules

    Attributes
    ----------
    action : str, default is Undefined, required
        action
    exitCodes : RabbitmqClusterV1beta1InitContainersRestartPolicyRulesExitCodes, default is Undefined, optional
        exit codes
    """

    action: str

    exitCodes?: RabbitmqClusterV1beta1InitContainersRestartPolicyRulesExitCodes

schema RabbitmqClusterV1beta1InitContainersRestartPolicyRulesExitCodes:
    r"""
    rabbitmq cluster v1beta1 init containers restart policy rules exit codes

    Attributes
    ----------
    operator : str, default is Undefined, required
        operator
    values : [int], default is Undefined, optional
        values
    """

    operator: str

    values?: [int]

schema RabbitmqClusterV1beta1InitContainersResources:
    r"""
    rabbitmq cluster v1beta1 init containers resources

    Attributes
    ----------
    claims : [RabbitmqClusterV1beta1InitContainersResourcesClaims], default is Undefined, optional
        claims
    limits : {str:int | str}, default is Undefined, optional
        limits
    requests : {str:int | str}, default is Undefined, optional
        requests
    """

    claims?: [RabbitmqClusterV1beta1InitContainersResourcesClaims]

    limits?: {str:int | str}

    requests?: {str:int | str}

    check:
        all _, k in limits { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if limits
        all _, k in requests { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if requests

schema RabbitmqClusterV1beta1InitContainersResourcesClaims:
    r"""
    rabbitmq cluster v1beta1 init containers resources claims

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    request : str, default is Undefined, optional
        request
    """

    name: str

    request?: str

_regex_match = regex.match

schema RabbitmqClusterV1beta1InitContainersResizePolicy:
    r"""
    rabbitmq cluster v1beta1 init containers resize policy

    Attributes
    ----------
    resourceName : str, default is Undefined, required
        resource name
    restartPolicy : str, default is Undefined, required
        restart policy
    """

    resourceName: str

    restartPolicy: str

schema RabbitmqClusterV1beta1InitContainersReadinessProbe:
    r"""
    rabbitmq cluster v1beta1 init containers readiness probe

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1InitContainersReadinessProbeExec, default is Undefined, optional
        exec
    failureThreshold : int, default is Undefined, optional
        failure threshold
    grpc : RabbitmqClusterV1beta1InitContainersReadinessProbeGrpc, default is Undefined, optional
        grpc
    httpGet : RabbitmqClusterV1beta1InitContainersReadinessProbeHTTPGet, default is Undefined, optional
        http get
    initialDelaySeconds : int, default is Undefined, optional
        initial delay seconds
    periodSeconds : int, default is Undefined, optional
        period seconds
    successThreshold : int, default is Undefined, optional
        success threshold
    tcpSocket : RabbitmqClusterV1beta1InitContainersReadinessProbeTCPSocket, default is Undefined, optional
        tcp socket
    terminationGracePeriodSeconds : int, default is Undefined, optional
        termination grace period seconds
    timeoutSeconds : int, default is Undefined, optional
        timeout seconds
    """

    exec?: RabbitmqClusterV1beta1InitContainersReadinessProbeExec

    failureThreshold?: int

    grpc?: RabbitmqClusterV1beta1InitContainersReadinessProbeGrpc

    httpGet?: RabbitmqClusterV1beta1InitContainersReadinessProbeHTTPGet

    initialDelaySeconds?: int

    periodSeconds?: int

    successThreshold?: int

    tcpSocket?: RabbitmqClusterV1beta1InitContainersReadinessProbeTCPSocket

    terminationGracePeriodSeconds?: int

    timeoutSeconds?: int

schema RabbitmqClusterV1beta1InitContainersReadinessProbeTCPSocket:
    r"""
    rabbitmq cluster v1beta1 init containers readiness probe TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1InitContainersReadinessProbeHTTPGet:
    r"""
    rabbitmq cluster v1beta1 init containers readiness probe HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1InitContainersReadinessProbeHTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1InitContainersReadinessProbeHTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1InitContainersReadinessProbeHTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 init containers readiness probe HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1InitContainersReadinessProbeGrpc:
    r"""
    rabbitmq cluster v1beta1 init containers readiness probe grpc

    Attributes
    ----------
    mode : str, default is Undefined, optional
        mode
    port : int, default is Undefined, required
        port
    service : str, default is Undefined, optional
        service
    """

    mode?: str

    port: int

    service?: str = ""

schema RabbitmqClusterV1beta1InitContainersReadinessProbeExec:
    r"""
    rabbitmq cluster v1beta1 init containers readiness probe exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1InitContainersPorts:
    r"""
    rabbitmq cluster v1beta1 init containers ports

    Attributes
    ----------
    containerPort : int, default is Undefined, required
        container port
    hostIP : str, default is Undefined, optional
        host IP
    hostPort : int, default is Undefined, optional
        host port
    name : str, default is Undefined, optional
        name
    $protocol : str, default is "TCP", optional
        protocol
    """

    containerPort: int

    hostIP?: str

    hostPort?: int

    name?: str

    $protocol?: str = "TCP"

schema RabbitmqClusterV1beta1InitContainersLivenessProbe:
    r"""
    rabbitmq cluster v1beta1 init containers liveness probe

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1InitContainersLivenessProbeExec, default is Undefined, optional
        exec
    failureThreshold : int, default is Undefined, optional
        failure threshold
    grpc : RabbitmqClusterV1beta1InitContainersLivenessProbeGrpc, default is Undefined, optional
        grpc
    httpGet : RabbitmqClusterV1beta1InitContainersLivenessProbeHTTPGet, default is Undefined, optional
        http get
    initialDelaySeconds : int, default is Undefined, optional
        initial delay seconds
    periodSeconds : int, default is Undefined, optional
        period seconds
    successThreshold : int, default is Undefined, optional
        success threshold
    tcpSocket : RabbitmqClusterV1beta1InitContainersLivenessProbeTCPSocket, default is Undefined, optional
        tcp socket
    terminationGracePeriodSeconds : int, default is Undefined, optional
        termination grace period seconds
    timeoutSeconds : int, default is Undefined, optional
        timeout seconds
    """

    exec?: RabbitmqClusterV1beta1InitContainersLivenessProbeExec

    failureThreshold?: int

    grpc?: RabbitmqClusterV1beta1InitContainersLivenessProbeGrpc

    httpGet?: RabbitmqClusterV1beta1InitContainersLivenessProbeHTTPGet

    initialDelaySeconds?: int

    periodSeconds?: int

    successThreshold?: int

    tcpSocket?: RabbitmqClusterV1beta1InitContainersLivenessProbeTCPSocket

    terminationGracePeriodSeconds?: int

    timeoutSeconds?: int

schema RabbitmqClusterV1beta1InitContainersLivenessProbeTCPSocket:
    r"""
    rabbitmq cluster v1beta1 init containers liveness probe TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1InitContainersLivenessProbeHTTPGet:
    r"""
    rabbitmq cluster v1beta1 init containers liveness probe HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1InitContainersLivenessProbeHTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1InitContainersLivenessProbeHTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1InitContainersLivenessProbeHTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 init containers liveness probe HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1InitContainersLivenessProbeGrpc:
    r"""
    rabbitmq cluster v1beta1 init containers liveness probe grpc

    Attributes
    ----------
    mode : str, default is Undefined, optional
        mode
    port : int, default is Undefined, required
        port
    service : str, default is Undefined, optional
        service
    """

    mode?: str

    port: int

    service?: str = ""

schema RabbitmqClusterV1beta1InitContainersLivenessProbeExec:
    r"""
    rabbitmq cluster v1beta1 init containers liveness probe exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1InitContainersLifecycle:
    r"""
    rabbitmq cluster v1beta1 init containers lifecycle

    Attributes
    ----------
    postStart : RabbitmqClusterV1beta1InitContainersLifecyclePostStart, default is Undefined, optional
        post start
    preStop : RabbitmqClusterV1beta1InitContainersLifecyclePreStop, default is Undefined, optional
        pre stop
    stopSignal : str, default is Undefined, optional
        stop signal
    """

    postStart?: RabbitmqClusterV1beta1InitContainersLifecyclePostStart

    preStop?: RabbitmqClusterV1beta1InitContainersLifecyclePreStop

    stopSignal?: str

schema RabbitmqClusterV1beta1InitContainersLifecyclePreStop:
    r"""
    rabbitmq cluster v1beta1 init containers lifecycle pre stop

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1InitContainersLifecyclePreStopExec, default is Undefined, optional
        exec
    httpGet : RabbitmqClusterV1beta1InitContainersLifecyclePreStopHTTPGet, default is Undefined, optional
        http get
    sleep : RabbitmqClusterV1beta1InitContainersLifecyclePreStopSleep, default is Undefined, optional
        sleep
    tcpSocket : RabbitmqClusterV1beta1InitContainersLifecyclePreStopTCPSocket, default is Undefined, optional
        tcp socket
    """

    exec?: RabbitmqClusterV1beta1InitContainersLifecyclePreStopExec

    httpGet?: RabbitmqClusterV1beta1InitContainersLifecyclePreStopHTTPGet

    sleep?: RabbitmqClusterV1beta1InitContainersLifecyclePreStopSleep

    tcpSocket?: RabbitmqClusterV1beta1InitContainersLifecyclePreStopTCPSocket

schema RabbitmqClusterV1beta1InitContainersLifecyclePreStopTCPSocket:
    r"""
    rabbitmq cluster v1beta1 init containers lifecycle pre stop TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1InitContainersLifecyclePreStopSleep:
    r"""
    rabbitmq cluster v1beta1 init containers lifecycle pre stop sleep

    Attributes
    ----------
    seconds : int, default is Undefined, required
        seconds
    """

    seconds: int

schema RabbitmqClusterV1beta1InitContainersLifecyclePreStopHTTPGet:
    r"""
    rabbitmq cluster v1beta1 init containers lifecycle pre stop HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1HTTPGetHTTPHeaders2], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1HTTPGetHTTPHeaders2]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1InitContainersLifecyclePreStopExec:
    r"""
    rabbitmq cluster v1beta1 init containers lifecycle pre stop exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1InitContainersLifecyclePostStart:
    r"""
    rabbitmq cluster v1beta1 init containers lifecycle post start

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1InitContainersLifecyclePostStartExec, default is Undefined, optional
        exec
    httpGet : RabbitmqClusterV1beta1InitContainersLifecyclePostStartHTTPGet, default is Undefined, optional
        http get
    sleep : RabbitmqClusterV1beta1InitContainersLifecyclePostStartSleep, default is Undefined, optional
        sleep
    tcpSocket : RabbitmqClusterV1beta1InitContainersLifecyclePostStartTCPSocket, default is Undefined, optional
        tcp socket
    """

    exec?: RabbitmqClusterV1beta1InitContainersLifecyclePostStartExec

    httpGet?: RabbitmqClusterV1beta1InitContainersLifecyclePostStartHTTPGet

    sleep?: RabbitmqClusterV1beta1InitContainersLifecyclePostStartSleep

    tcpSocket?: RabbitmqClusterV1beta1InitContainersLifecyclePostStartTCPSocket

schema RabbitmqClusterV1beta1InitContainersLifecyclePostStartTCPSocket:
    r"""
    rabbitmq cluster v1beta1 init containers lifecycle post start TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1InitContainersLifecyclePostStartSleep:
    r"""
    rabbitmq cluster v1beta1 init containers lifecycle post start sleep

    Attributes
    ----------
    seconds : int, default is Undefined, required
        seconds
    """

    seconds: int

schema RabbitmqClusterV1beta1InitContainersLifecyclePostStartHTTPGet:
    r"""
    rabbitmq cluster v1beta1 init containers lifecycle post start HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1LifecyclePostStartHTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1LifecyclePostStartHTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1InitContainersLifecyclePostStartExec:
    r"""
    rabbitmq cluster v1beta1 init containers lifecycle post start exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1InitContainersEnv:
    r"""
    rabbitmq cluster v1beta1 init containers env

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, optional
        value
    valueFrom : RabbitmqClusterV1beta1InitContainersEnvValueFrom, default is Undefined, optional
        value from
    """

    name: str

    value?: str

    valueFrom?: RabbitmqClusterV1beta1InitContainersEnvValueFrom

schema RabbitmqClusterV1beta1InitContainersEnvValueFrom:
    r"""
    rabbitmq cluster v1beta1 init containers env value from

    Attributes
    ----------
    configMapKeyRef : RabbitmqClusterV1beta1InitContainersEnvValueFromConfigMapKeyRef, default is Undefined, optional
        config map key ref
    fieldRef : RabbitmqClusterV1beta1InitContainersEnvValueFromFieldRef, default is Undefined, optional
        field ref
    fileKeyRef : RabbitmqClusterV1beta1InitContainersEnvValueFromFileKeyRef, default is Undefined, optional
        file key ref
    resourceFieldRef : RabbitmqClusterV1beta1InitContainersEnvValueFromResourceFieldRef, default is Undefined, optional
        resource field ref
    secretKeyRef : RabbitmqClusterV1beta1InitContainersEnvValueFromSecretKeyRef, default is Undefined, optional
        secret key ref
    """

    configMapKeyRef?: RabbitmqClusterV1beta1InitContainersEnvValueFromConfigMapKeyRef

    fieldRef?: RabbitmqClusterV1beta1InitContainersEnvValueFromFieldRef

    fileKeyRef?: RabbitmqClusterV1beta1InitContainersEnvValueFromFileKeyRef

    resourceFieldRef?: RabbitmqClusterV1beta1InitContainersEnvValueFromResourceFieldRef

    secretKeyRef?: RabbitmqClusterV1beta1InitContainersEnvValueFromSecretKeyRef

schema RabbitmqClusterV1beta1InitContainersEnvValueFromSecretKeyRef:
    r"""
    rabbitmq cluster v1beta1 init containers env value from secret key ref

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    key: str

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1InitContainersEnvValueFromResourceFieldRef:
    r"""
    rabbitmq cluster v1beta1 init containers env value from resource field ref

    Attributes
    ----------
    containerName : str, default is Undefined, optional
        container name
    divisor : int | str, default is Undefined, optional
        divisor
    resource : str, default is Undefined, required
        resource
    """

    containerName?: str

    divisor?: int | str

    resource: str

    check:
        _regex_match(str(divisor), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if divisor

schema RabbitmqClusterV1beta1InitContainersEnvValueFromFileKeyRef:
    r"""
    rabbitmq cluster v1beta1 init containers env value from file key ref

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    optional : bool, default is Undefined, optional
        optional
    path : str, default is Undefined, required
        path
    volumeName : str, default is Undefined, required
        volume name
    """

    key: str

    optional?: bool = False

    path: str

    volumeName: str

_regex_match = regex.match

schema RabbitmqClusterV1beta1InitContainersEnvValueFromFieldRef:
    r"""
    rabbitmq cluster v1beta1 init containers env value from field ref

    Attributes
    ----------
    apiVersion : str, default is Undefined, optional
        api version
    fieldPath : str, default is Undefined, required
        field path
    """

    apiVersion?: str

    fieldPath: str

schema RabbitmqClusterV1beta1InitContainersEnvValueFromConfigMapKeyRef:
    r"""
    rabbitmq cluster v1beta1 init containers env value from config map key ref

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    key: str

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1InitContainersEnvFrom:
    r"""
    rabbitmq cluster v1beta1 init containers env from

    Attributes
    ----------
    configMapRef : RabbitmqClusterV1beta1InitContainersEnvFromConfigMapRef, default is Undefined, optional
        config map ref
    prefix : str, default is Undefined, optional
        prefix
    secretRef : RabbitmqClusterV1beta1InitContainersEnvFromSecretRef, default is Undefined, optional
        secret ref
    """

    configMapRef?: RabbitmqClusterV1beta1InitContainersEnvFromConfigMapRef

    prefix?: str

    secretRef?: RabbitmqClusterV1beta1InitContainersEnvFromSecretRef

schema RabbitmqClusterV1beta1InitContainersEnvFromSecretRef:
    r"""
    rabbitmq cluster v1beta1 init containers env from secret ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1InitContainersEnvFromConfigMapRef:
    r"""
    rabbitmq cluster v1beta1 init containers env from config map ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1HTTPGetHTTPHeaders2:
    r"""
    rabbitmq cluster v1beta1 HTTP get HTTP headers2

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1HTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1FlexVolumeSecretRef:
    r"""
    rabbitmq cluster v1beta1 flex volume secret ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    """

    name?: str = ""

schema RabbitmqClusterV1beta1EphemeralVolumeClaimTemplate:
    r"""
    rabbitmq cluster v1beta1 ephemeral volume claim template

    Attributes
    ----------
    metadata : any, default is Undefined, optional
        metadata
    spec : RabbitmqClusterV1beta1VolumeClaimTemplateSpec, default is Undefined, required
        spec
    """

    metadata?: any

    spec: RabbitmqClusterV1beta1VolumeClaimTemplateSpec

schema RabbitmqClusterV1beta1EphemeralContainersVolumeMounts:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers volume mounts

    Attributes
    ----------
    bindMountOptions : [str], default is Undefined, optional
        bind mount options
    mountPath : str, default is Undefined, required
        mount path
    mountPropagation : str, default is Undefined, optional
        mount propagation
    name : str, default is Undefined, required
        name
    readOnly : bool, default is Undefined, optional
        read only
    recursiveReadOnly : str, default is Undefined, optional
        recursive read only
    subPath : str, default is Undefined, optional
        sub path
    subPathExpr : str, default is Undefined, optional
        sub path expr
    """

    bindMountOptions?: [str]

    mountPath: str

    mountPropagation?: str

    name: str

    readOnly?: bool

    recursiveReadOnly?: str

    subPath?: str

    subPathExpr?: str

schema RabbitmqClusterV1beta1EphemeralContainersVolumeDevices:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers volume devices

    Attributes
    ----------
    devicePath : str, default is Undefined, required
        device path
    name : str, default is Undefined, required
        name
    """

    devicePath: str

    name: str

schema RabbitmqClusterV1beta1EphemeralContainersStartupProbe:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers startup probe

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1EphemeralContainersStartupProbeExec, default is Undefined, optional
        exec
    failureThreshold : int, default is Undefined, optional
        failure threshold
    grpc : RabbitmqClusterV1beta1EphemeralContainersStartupProbeGrpc, default is Undefined, optional
        grpc
    httpGet : RabbitmqClusterV1beta1EphemeralContainersStartupProbeHTTPGet, default is Undefined, optional
        http get
    initialDelaySeconds : int, default is Undefined, optional
        initial delay seconds
    periodSeconds : int, default is Undefined, optional
        period seconds
    successThreshold : int, default is Undefined, optional
        success threshold
    tcpSocket : RabbitmqClusterV1beta1EphemeralContainersStartupProbeTCPSocket, default is Undefined, optional
        tcp socket
    terminationGracePeriodSeconds : int, default is Undefined, optional
        termination grace period seconds
    timeoutSeconds : int, default is Undefined, optional
        timeout seconds
    """

    exec?: RabbitmqClusterV1beta1EphemeralContainersStartupProbeExec

    failureThreshold?: int

    grpc?: RabbitmqClusterV1beta1EphemeralContainersStartupProbeGrpc

    httpGet?: RabbitmqClusterV1beta1EphemeralContainersStartupProbeHTTPGet

    initialDelaySeconds?: int

    periodSeconds?: int

    successThreshold?: int

    tcpSocket?: RabbitmqClusterV1beta1EphemeralContainersStartupProbeTCPSocket

    terminationGracePeriodSeconds?: int

    timeoutSeconds?: int

schema RabbitmqClusterV1beta1EphemeralContainersStartupProbeTCPSocket:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers startup probe TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1EphemeralContainersStartupProbeHTTPGet:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers startup probe HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1EphemeralContainersStartupProbeHTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1EphemeralContainersStartupProbeHTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1EphemeralContainersStartupProbeHTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers startup probe HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1EphemeralContainersStartupProbeGrpc:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers startup probe grpc

    Attributes
    ----------
    mode : str, default is Undefined, optional
        mode
    port : int, default is Undefined, required
        port
    service : str, default is Undefined, optional
        service
    """

    mode?: str

    port: int

    service?: str = ""

schema RabbitmqClusterV1beta1EphemeralContainersStartupProbeExec:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers startup probe exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1EphemeralContainersSecurityContext:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers security context

    Attributes
    ----------
    allowPrivilegeEscalation : bool, default is Undefined, optional
        allow privilege escalation
    appArmorProfile : RabbitmqClusterV1beta1EphemeralContainersSecurityContextAppArmorProfile, default is Undefined, optional
        app armor profile
    capabilities : RabbitmqClusterV1beta1EphemeralContainersSecurityContextCapabilities, default is Undefined, optional
        capabilities
    privileged : bool, default is Undefined, optional
        privileged
    procMount : str, default is Undefined, optional
        proc mount
    readOnlyRootFilesystem : bool, default is Undefined, optional
        read only root filesystem
    runAsGroup : int, default is Undefined, optional
        run as group
    runAsNonRoot : bool, default is Undefined, optional
        run as non root
    runAsUser : int, default is Undefined, optional
        run as user
    seLinuxOptions : RabbitmqClusterV1beta1EphemeralContainersSecurityContextSeLinuxOptions, default is Undefined, optional
        se linux options
    seccompProfile : RabbitmqClusterV1beta1EphemeralContainersSecurityContextSeccompProfile, default is Undefined, optional
        seccomp profile
    windowsOptions : RabbitmqClusterV1beta1EphemeralContainersSecurityContextWindowsOptions, default is Undefined, optional
        windows options
    """

    allowPrivilegeEscalation?: bool

    appArmorProfile?: RabbitmqClusterV1beta1EphemeralContainersSecurityContextAppArmorProfile

    capabilities?: RabbitmqClusterV1beta1EphemeralContainersSecurityContextCapabilities

    privileged?: bool

    procMount?: str

    readOnlyRootFilesystem?: bool

    runAsGroup?: int

    runAsNonRoot?: bool

    runAsUser?: int

    seLinuxOptions?: RabbitmqClusterV1beta1EphemeralContainersSecurityContextSeLinuxOptions

    seccompProfile?: RabbitmqClusterV1beta1EphemeralContainersSecurityContextSeccompProfile

    windowsOptions?: RabbitmqClusterV1beta1EphemeralContainersSecurityContextWindowsOptions

schema RabbitmqClusterV1beta1EphemeralContainersSecurityContextWindowsOptions:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers security context windows options

    Attributes
    ----------
    gmsaCredentialSpec : str, default is Undefined, optional
        gmsa credential spec
    gmsaCredentialSpecName : str, default is Undefined, optional
        gmsa credential spec name
    hostProcess : bool, default is Undefined, optional
        host process
    runAsUserName : str, default is Undefined, optional
        run as user name
    """

    gmsaCredentialSpec?: str

    gmsaCredentialSpecName?: str

    hostProcess?: bool

    runAsUserName?: str

schema RabbitmqClusterV1beta1EphemeralContainersSecurityContextSeccompProfile:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers security context seccomp profile

    Attributes
    ----------
    localhostProfile : str, default is Undefined, optional
        localhost profile
    $type : str, default is Undefined, required
        type
    """

    localhostProfile?: str

    $type: str

schema RabbitmqClusterV1beta1EphemeralContainersSecurityContextSeLinuxOptions:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers security context se linux options

    Attributes
    ----------
    level : str, default is Undefined, optional
        level
    role : str, default is Undefined, optional
        role
    $type : str, default is Undefined, optional
        type
    user : str, default is Undefined, optional
        user
    """

    level?: str

    role?: str

    $type?: str

    user?: str

schema RabbitmqClusterV1beta1EphemeralContainersSecurityContextCapabilities:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers security context capabilities

    Attributes
    ----------
    add : [str], default is Undefined, optional
        add
    drop : [str], default is Undefined, optional
        drop
    """

    add?: [str]

    drop?: [str]

schema RabbitmqClusterV1beta1EphemeralContainersSecurityContextAppArmorProfile:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers security context app armor profile

    Attributes
    ----------
    localhostProfile : str, default is Undefined, optional
        localhost profile
    $type : str, default is Undefined, required
        type
    """

    localhostProfile?: str

    $type: str

schema RabbitmqClusterV1beta1EphemeralContainersRestartPolicyRules:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers restart policy rules

    Attributes
    ----------
    action : str, default is Undefined, required
        action
    exitCodes : RabbitmqClusterV1beta1EphemeralContainersRestartPolicyRulesExitCodes, default is Undefined, optional
        exit codes
    """

    action: str

    exitCodes?: RabbitmqClusterV1beta1EphemeralContainersRestartPolicyRulesExitCodes

schema RabbitmqClusterV1beta1EphemeralContainersRestartPolicyRulesExitCodes:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers restart policy rules exit codes

    Attributes
    ----------
    operator : str, default is Undefined, required
        operator
    values : [int], default is Undefined, optional
        values
    """

    operator: str

    values?: [int]

schema RabbitmqClusterV1beta1EphemeralContainersResources:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers resources

    Attributes
    ----------
    claims : [RabbitmqClusterV1beta1EphemeralContainersResourcesClaims], default is Undefined, optional
        claims
    limits : {str:int | str}, default is Undefined, optional
        limits
    requests : {str:int | str}, default is Undefined, optional
        requests
    """

    claims?: [RabbitmqClusterV1beta1EphemeralContainersResourcesClaims]

    limits?: {str:int | str}

    requests?: {str:int | str}

    check:
        all _, k in limits { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if limits
        all _, k in requests { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if requests

schema RabbitmqClusterV1beta1EphemeralContainersResourcesClaims:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers resources claims

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    request : str, default is Undefined, optional
        request
    """

    name: str

    request?: str

_regex_match = regex.match

schema RabbitmqClusterV1beta1EphemeralContainersResizePolicy:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers resize policy

    Attributes
    ----------
    resourceName : str, default is Undefined, required
        resource name
    restartPolicy : str, default is Undefined, required
        restart policy
    """

    resourceName: str

    restartPolicy: str

schema RabbitmqClusterV1beta1EphemeralContainersReadinessProbe:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers readiness probe

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1EphemeralContainersReadinessProbeExec, default is Undefined, optional
        exec
    failureThreshold : int, default is Undefined, optional
        failure threshold
    grpc : RabbitmqClusterV1beta1EphemeralContainersReadinessProbeGrpc, default is Undefined, optional
        grpc
    httpGet : RabbitmqClusterV1beta1EphemeralContainersReadinessProbeHTTPGet, default is Undefined, optional
        http get
    initialDelaySeconds : int, default is Undefined, optional
        initial delay seconds
    periodSeconds : int, default is Undefined, optional
        period seconds
    successThreshold : int, default is Undefined, optional
        success threshold
    tcpSocket : RabbitmqClusterV1beta1EphemeralContainersReadinessProbeTCPSocket, default is Undefined, optional
        tcp socket
    terminationGracePeriodSeconds : int, default is Undefined, optional
        termination grace period seconds
    timeoutSeconds : int, default is Undefined, optional
        timeout seconds
    """

    exec?: RabbitmqClusterV1beta1EphemeralContainersReadinessProbeExec

    failureThreshold?: int

    grpc?: RabbitmqClusterV1beta1EphemeralContainersReadinessProbeGrpc

    httpGet?: RabbitmqClusterV1beta1EphemeralContainersReadinessProbeHTTPGet

    initialDelaySeconds?: int

    periodSeconds?: int

    successThreshold?: int

    tcpSocket?: RabbitmqClusterV1beta1EphemeralContainersReadinessProbeTCPSocket

    terminationGracePeriodSeconds?: int

    timeoutSeconds?: int

schema RabbitmqClusterV1beta1EphemeralContainersReadinessProbeTCPSocket:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers readiness probe TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1EphemeralContainersReadinessProbeHTTPGet:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers readiness probe HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1EphemeralContainersReadinessProbeHTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1EphemeralContainersReadinessProbeHTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1EphemeralContainersReadinessProbeHTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers readiness probe HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1EphemeralContainersReadinessProbeGrpc:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers readiness probe grpc

    Attributes
    ----------
    mode : str, default is Undefined, optional
        mode
    port : int, default is Undefined, required
        port
    service : str, default is Undefined, optional
        service
    """

    mode?: str

    port: int

    service?: str = ""

schema RabbitmqClusterV1beta1EphemeralContainersReadinessProbeExec:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers readiness probe exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1EphemeralContainersPorts:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers ports

    Attributes
    ----------
    containerPort : int, default is Undefined, required
        container port
    hostIP : str, default is Undefined, optional
        host IP
    hostPort : int, default is Undefined, optional
        host port
    name : str, default is Undefined, optional
        name
    $protocol : str, default is "TCP", optional
        protocol
    """

    containerPort: int

    hostIP?: str

    hostPort?: int

    name?: str

    $protocol?: str = "TCP"

schema RabbitmqClusterV1beta1EphemeralContainersLivenessProbe:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers liveness probe

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1EphemeralContainersLivenessProbeExec, default is Undefined, optional
        exec
    failureThreshold : int, default is Undefined, optional
        failure threshold
    grpc : RabbitmqClusterV1beta1EphemeralContainersLivenessProbeGrpc, default is Undefined, optional
        grpc
    httpGet : RabbitmqClusterV1beta1EphemeralContainersLivenessProbeHTTPGet, default is Undefined, optional
        http get
    initialDelaySeconds : int, default is Undefined, optional
        initial delay seconds
    periodSeconds : int, default is Undefined, optional
        period seconds
    successThreshold : int, default is Undefined, optional
        success threshold
    tcpSocket : RabbitmqClusterV1beta1EphemeralContainersLivenessProbeTCPSocket, default is Undefined, optional
        tcp socket
    terminationGracePeriodSeconds : int, default is Undefined, optional
        termination grace period seconds
    timeoutSeconds : int, default is Undefined, optional
        timeout seconds
    """

    exec?: RabbitmqClusterV1beta1EphemeralContainersLivenessProbeExec

    failureThreshold?: int

    grpc?: RabbitmqClusterV1beta1EphemeralContainersLivenessProbeGrpc

    httpGet?: RabbitmqClusterV1beta1EphemeralContainersLivenessProbeHTTPGet

    initialDelaySeconds?: int

    periodSeconds?: int

    successThreshold?: int

    tcpSocket?: RabbitmqClusterV1beta1EphemeralContainersLivenessProbeTCPSocket

    terminationGracePeriodSeconds?: int

    timeoutSeconds?: int

schema RabbitmqClusterV1beta1EphemeralContainersLivenessProbeTCPSocket:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers liveness probe TCP socket

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    port : int | str, default is Undefined, required
        port
    """

    host?: str

    port: int | str

schema RabbitmqClusterV1beta1EphemeralContainersLivenessProbeHTTPGet:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers liveness probe HTTP get

    Attributes
    ----------
    host : str, default is Undefined, optional
        host
    httpHeaders : [RabbitmqClusterV1beta1EphemeralContainersLivenessProbeHTTPGetHTTPHeaders], default is Undefined, optional
        http headers
    path : str, default is Undefined, optional
        path
    port : int | str, default is Undefined, required
        port
    $protocol : str, default is Undefined, optional
        protocol
    scheme : str, default is Undefined, optional
        scheme
    """

    host?: str

    httpHeaders?: [RabbitmqClusterV1beta1EphemeralContainersLivenessProbeHTTPGetHTTPHeaders]

    path?: str

    port: int | str

    $protocol?: str

    scheme?: str

schema RabbitmqClusterV1beta1EphemeralContainersLivenessProbeHTTPGetHTTPHeaders:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers liveness probe HTTP get HTTP headers

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, required
        value
    """

    name: str

    value: str

schema RabbitmqClusterV1beta1EphemeralContainersLivenessProbeGrpc:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers liveness probe grpc

    Attributes
    ----------
    mode : str, default is Undefined, optional
        mode
    port : int, default is Undefined, required
        port
    service : str, default is Undefined, optional
        service
    """

    mode?: str

    port: int

    service?: str = ""

schema RabbitmqClusterV1beta1EphemeralContainersLivenessProbeExec:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers liveness probe exec

    Attributes
    ----------
    command : [str], default is Undefined, optional
        command
    """

    command?: [str]

schema RabbitmqClusterV1beta1EphemeralContainersLifecycle:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers lifecycle

    Attributes
    ----------
    postStart : RabbitmqClusterV1beta1EphemeralContainersLifecyclePostStart, default is Undefined, optional
        post start
    preStop : RabbitmqClusterV1beta1EphemeralContainersLifecyclePreStop, default is Undefined, optional
        pre stop
    stopSignal : str, default is Undefined, optional
        stop signal
    """

    postStart?: RabbitmqClusterV1beta1EphemeralContainersLifecyclePostStart

    preStop?: RabbitmqClusterV1beta1EphemeralContainersLifecyclePreStop

    stopSignal?: str

schema RabbitmqClusterV1beta1EphemeralContainersLifecyclePreStop:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers lifecycle pre stop

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1LifecyclePreStopExec, default is Undefined, optional
        exec
    httpGet : RabbitmqClusterV1beta1LifecyclePreStopHTTPGet, default is Undefined, optional
        http get
    sleep : RabbitmqClusterV1beta1LifecyclePreStopSleep, default is Undefined, optional
        sleep
    tcpSocket : RabbitmqClusterV1beta1LifecyclePreStopTCPSocket, default is Undefined, optional
        tcp socket
    """

    exec?: RabbitmqClusterV1beta1LifecyclePreStopExec

    httpGet?: RabbitmqClusterV1beta1LifecyclePreStopHTTPGet

    sleep?: RabbitmqClusterV1beta1LifecyclePreStopSleep

    tcpSocket?: RabbitmqClusterV1beta1LifecyclePreStopTCPSocket

schema RabbitmqClusterV1beta1EphemeralContainersLifecyclePostStart:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers lifecycle post start

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1LifecyclePostStartExec, default is Undefined, optional
        exec
    httpGet : RabbitmqClusterV1beta1LifecyclePostStartHTTPGet, default is Undefined, optional
        http get
    sleep : RabbitmqClusterV1beta1LifecyclePostStartSleep, default is Undefined, optional
        sleep
    tcpSocket : RabbitmqClusterV1beta1LifecyclePostStartTCPSocket, default is Undefined, optional
        tcp socket
    """

    exec?: RabbitmqClusterV1beta1LifecyclePostStartExec

    httpGet?: RabbitmqClusterV1beta1LifecyclePostStartHTTPGet

    sleep?: RabbitmqClusterV1beta1LifecyclePostStartSleep

    tcpSocket?: RabbitmqClusterV1beta1LifecyclePostStartTCPSocket

schema RabbitmqClusterV1beta1EphemeralContainersEnv:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers env

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, optional
        value
    valueFrom : RabbitmqClusterV1beta1EphemeralContainersEnvValueFrom, default is Undefined, optional
        value from
    """

    name: str

    value?: str

    valueFrom?: RabbitmqClusterV1beta1EphemeralContainersEnvValueFrom

schema RabbitmqClusterV1beta1EphemeralContainersEnvValueFrom:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers env value from

    Attributes
    ----------
    configMapKeyRef : RabbitmqClusterV1beta1EnvValueFromConfigMapKeyRef, default is Undefined, optional
        config map key ref
    fieldRef : RabbitmqClusterV1beta1EnvValueFromFieldRef, default is Undefined, optional
        field ref
    fileKeyRef : RabbitmqClusterV1beta1EnvValueFromFileKeyRef, default is Undefined, optional
        file key ref
    resourceFieldRef : RabbitmqClusterV1beta1EnvValueFromResourceFieldRef, default is Undefined, optional
        resource field ref
    secretKeyRef : RabbitmqClusterV1beta1EnvValueFromSecretKeyRef, default is Undefined, optional
        secret key ref
    """

    configMapKeyRef?: RabbitmqClusterV1beta1EnvValueFromConfigMapKeyRef

    fieldRef?: RabbitmqClusterV1beta1EnvValueFromFieldRef

    fileKeyRef?: RabbitmqClusterV1beta1EnvValueFromFileKeyRef

    resourceFieldRef?: RabbitmqClusterV1beta1EnvValueFromResourceFieldRef

    secretKeyRef?: RabbitmqClusterV1beta1EnvValueFromSecretKeyRef

schema RabbitmqClusterV1beta1EphemeralContainersEnvFrom:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers env from

    Attributes
    ----------
    configMapRef : RabbitmqClusterV1beta1EphemeralContainersEnvFromConfigMapRef, default is Undefined, optional
        config map ref
    prefix : str, default is Undefined, optional
        prefix
    secretRef : RabbitmqClusterV1beta1EphemeralContainersEnvFromSecretRef, default is Undefined, optional
        secret ref
    """

    configMapRef?: RabbitmqClusterV1beta1EphemeralContainersEnvFromConfigMapRef

    prefix?: str

    secretRef?: RabbitmqClusterV1beta1EphemeralContainersEnvFromSecretRef

schema RabbitmqClusterV1beta1EphemeralContainersEnvFromSecretRef:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers env from secret ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1EphemeralContainersEnvFromConfigMapRef:
    r"""
    rabbitmq cluster v1beta1 ephemeral containers env from config map ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1EnvValueFrom:
    r"""
    rabbitmq cluster v1beta1 env value from

    Attributes
    ----------
    configMapKeyRef : RabbitmqClusterV1beta1ValueFromConfigMapKeyRef, default is Undefined, optional
        config map key ref
    fieldRef : RabbitmqClusterV1beta1ValueFromFieldRef, default is Undefined, optional
        field ref
    fileKeyRef : RabbitmqClusterV1beta1ValueFromFileKeyRef, default is Undefined, optional
        file key ref
    resourceFieldRef : RabbitmqClusterV1beta1ValueFromResourceFieldRef, default is Undefined, optional
        resource field ref
    secretKeyRef : RabbitmqClusterV1beta1ValueFromSecretKeyRef, default is Undefined, optional
        secret key ref
    """

    configMapKeyRef?: RabbitmqClusterV1beta1ValueFromConfigMapKeyRef

    fieldRef?: RabbitmqClusterV1beta1ValueFromFieldRef

    fileKeyRef?: RabbitmqClusterV1beta1ValueFromFileKeyRef

    resourceFieldRef?: RabbitmqClusterV1beta1ValueFromResourceFieldRef

    secretKeyRef?: RabbitmqClusterV1beta1ValueFromSecretKeyRef

schema RabbitmqClusterV1beta1EnvValueFromSecretKeyRef:
    r"""
    rabbitmq cluster v1beta1 env value from secret key ref

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    key: str

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1EnvValueFromResourceFieldRef:
    r"""
    rabbitmq cluster v1beta1 env value from resource field ref

    Attributes
    ----------
    containerName : str, default is Undefined, optional
        container name
    divisor : int | str, default is Undefined, optional
        divisor
    resource : str, default is Undefined, required
        resource
    """

    containerName?: str

    divisor?: int | str

    resource: str

    check:
        _regex_match(str(divisor), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if divisor

schema RabbitmqClusterV1beta1EnvValueFromFileKeyRef:
    r"""
    rabbitmq cluster v1beta1 env value from file key ref

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    optional : bool, default is Undefined, optional
        optional
    path : str, default is Undefined, required
        path
    volumeName : str, default is Undefined, required
        volume name
    """

    key: str

    optional?: bool = False

    path: str

    volumeName: str

_regex_match = regex.match

schema RabbitmqClusterV1beta1EnvValueFromFieldRef:
    r"""
    rabbitmq cluster v1beta1 env value from field ref

    Attributes
    ----------
    apiVersion : str, default is Undefined, optional
        api version
    fieldPath : str, default is Undefined, required
        field path
    """

    apiVersion?: str

    fieldPath: str

schema RabbitmqClusterV1beta1EnvValueFromConfigMapKeyRef:
    r"""
    rabbitmq cluster v1beta1 env value from config map key ref

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    key: str

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1EnvFromSecretRef:
    r"""
    rabbitmq cluster v1beta1 env from secret ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1EnvFromConfigMapRef:
    r"""
    rabbitmq cluster v1beta1 env from config map ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    optional : bool, default is Undefined, optional
        optional
    """

    name?: str = ""

    optional?: bool

schema RabbitmqClusterV1beta1DownwardAPIResourceFieldRef:
    r"""
    rabbitmq cluster v1beta1 downward API resource field ref

    Attributes
    ----------
    containerName : str, default is Undefined, optional
        container name
    divisor : int | str, default is Undefined, optional
        divisor
    resource : str, default is Undefined, required
        resource
    """

    containerName?: str

    divisor?: int | str

    resource: str

    check:
        _regex_match(str(divisor), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if divisor

schema RabbitmqClusterV1beta1DownwardAPIFieldRef:
    r"""
    rabbitmq cluster v1beta1 downward API field ref

    Attributes
    ----------
    apiVersion : str, default is Undefined, optional
        api version
    fieldPath : str, default is Undefined, required
        field path
    """

    apiVersion?: str

    fieldPath: str

_regex_match = regex.match

schema RabbitmqClusterV1beta1DNSConfigOptions:
    r"""
    rabbitmq cluster v1beta1 DNS config options

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    value : str, default is Undefined, optional
        value
    """

    name?: str

    value?: str

schema RabbitmqClusterV1beta1DefaultUserServiceReference:
    r"""
    Reference to the Kubernetes Service serving the cluster.

    Attributes
    ----------
    name : str, default is Undefined, required
        Name of the Service serving the cluster
    namespace : str, default is Undefined, required
        Namespace of the Service serving the cluster
    """

    name: str

    namespace: str

schema RabbitmqClusterV1beta1DefaultUserSecretReference:
    r"""
    Reference to the Kubernetes Secret containing the credentials of the default
    user.

    Attributes
    ----------
    keys : {str:str}, default is Undefined, required
        Key-value pairs in the Secret corresponding to `username`, `password`, `host`, and `port`
    name : str, default is Undefined, required
        Name of the Secret containing the default user credentials
    namespace : str, default is Undefined, required
        Namespace of the Secret containing the default user credentials
    """

    keys: {str:str}

    name: str

    namespace: str

schema RabbitmqClusterV1beta1CsiNodePublishSecretRef:
    r"""
    rabbitmq cluster v1beta1 csi node publish secret ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    """

    name?: str = ""

schema RabbitmqClusterV1beta1ContainersVolumeMounts:
    r"""
    rabbitmq cluster v1beta1 containers volume mounts

    Attributes
    ----------
    bindMountOptions : [str], default is Undefined, optional
        bind mount options
    mountPath : str, default is Undefined, required
        mount path
    mountPropagation : str, default is Undefined, optional
        mount propagation
    name : str, default is Undefined, required
        name
    readOnly : bool, default is Undefined, optional
        read only
    recursiveReadOnly : str, default is Undefined, optional
        recursive read only
    subPath : str, default is Undefined, optional
        sub path
    subPathExpr : str, default is Undefined, optional
        sub path expr
    """

    bindMountOptions?: [str]

    mountPath: str

    mountPropagation?: str

    name: str

    readOnly?: bool

    recursiveReadOnly?: str

    subPath?: str

    subPathExpr?: str

schema RabbitmqClusterV1beta1ContainersVolumeDevices:
    r"""
    rabbitmq cluster v1beta1 containers volume devices

    Attributes
    ----------
    devicePath : str, default is Undefined, required
        device path
    name : str, default is Undefined, required
        name
    """

    devicePath: str

    name: str

schema RabbitmqClusterV1beta1ContainersStartupProbe:
    r"""
    rabbitmq cluster v1beta1 containers startup probe

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1StartupProbeExec, default is Undefined, optional
        exec
    failureThreshold : int, default is Undefined, optional
        failure threshold
    grpc : RabbitmqClusterV1beta1StartupProbeGrpc, default is Undefined, optional
        grpc
    httpGet : RabbitmqClusterV1beta1StartupProbeHTTPGet, default is Undefined, optional
        http get
    initialDelaySeconds : int, default is Undefined, optional
        initial delay seconds
    periodSeconds : int, default is Undefined, optional
        period seconds
    successThreshold : int, default is Undefined, optional
        success threshold
    tcpSocket : RabbitmqClusterV1beta1StartupProbeTCPSocket, default is Undefined, optional
        tcp socket
    terminationGracePeriodSeconds : int, default is Undefined, optional
        termination grace period seconds
    timeoutSeconds : int, default is Undefined, optional
        timeout seconds
    """

    exec?: RabbitmqClusterV1beta1StartupProbeExec

    failureThreshold?: int

    grpc?: RabbitmqClusterV1beta1StartupProbeGrpc

    httpGet?: RabbitmqClusterV1beta1StartupProbeHTTPGet

    initialDelaySeconds?: int

    periodSeconds?: int

    successThreshold?: int

    tcpSocket?: RabbitmqClusterV1beta1StartupProbeTCPSocket

    terminationGracePeriodSeconds?: int

    timeoutSeconds?: int

schema RabbitmqClusterV1beta1ContainersSecurityContext:
    r"""
    rabbitmq cluster v1beta1 containers security context

    Attributes
    ----------
    allowPrivilegeEscalation : bool, default is Undefined, optional
        allow privilege escalation
    appArmorProfile : RabbitmqClusterV1beta1SecurityContextAppArmorProfile, default is Undefined, optional
        app armor profile
    capabilities : RabbitmqClusterV1beta1SecurityContextCapabilities, default is Undefined, optional
        capabilities
    privileged : bool, default is Undefined, optional
        privileged
    procMount : str, default is Undefined, optional
        proc mount
    readOnlyRootFilesystem : bool, default is Undefined, optional
        read only root filesystem
    runAsGroup : int, default is Undefined, optional
        run as group
    runAsNonRoot : bool, default is Undefined, optional
        run as non root
    runAsUser : int, default is Undefined, optional
        run as user
    seLinuxOptions : RabbitmqClusterV1beta1SecurityContextSeLinuxOptions, default is Undefined, optional
        se linux options
    seccompProfile : RabbitmqClusterV1beta1SecurityContextSeccompProfile, default is Undefined, optional
        seccomp profile
    windowsOptions : RabbitmqClusterV1beta1SecurityContextWindowsOptions, default is Undefined, optional
        windows options
    """

    allowPrivilegeEscalation?: bool

    appArmorProfile?: RabbitmqClusterV1beta1SecurityContextAppArmorProfile

    capabilities?: RabbitmqClusterV1beta1SecurityContextCapabilities

    privileged?: bool

    procMount?: str

    readOnlyRootFilesystem?: bool

    runAsGroup?: int

    runAsNonRoot?: bool

    runAsUser?: int

    seLinuxOptions?: RabbitmqClusterV1beta1SecurityContextSeLinuxOptions

    seccompProfile?: RabbitmqClusterV1beta1SecurityContextSeccompProfile

    windowsOptions?: RabbitmqClusterV1beta1SecurityContextWindowsOptions

schema RabbitmqClusterV1beta1ContainersRestartPolicyRules:
    r"""
    rabbitmq cluster v1beta1 containers restart policy rules

    Attributes
    ----------
    action : str, default is Undefined, required
        action
    exitCodes : RabbitmqClusterV1beta1RestartPolicyRulesExitCodes, default is Undefined, optional
        exit codes
    """

    action: str

    exitCodes?: RabbitmqClusterV1beta1RestartPolicyRulesExitCodes

schema RabbitmqClusterV1beta1ContainersResources:
    r"""
    rabbitmq cluster v1beta1 containers resources

    Attributes
    ----------
    claims : [RabbitmqClusterV1beta1ResourcesClaims], default is Undefined, optional
        claims
    limits : {str:int | str}, default is Undefined, optional
        limits
    requests : {str:int | str}, default is Undefined, optional
        requests
    """

    claims?: [RabbitmqClusterV1beta1ResourcesClaims]

    limits?: {str:int | str}

    requests?: {str:int | str}

    check:
        all _, k in limits { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if limits
        all _, k in requests { _regex_match(str(k), r"^(\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))(([KMGTPE]i)|[numkMGTPE]|([eE](\+|-)?(([0-9]+(\.[0-9]*)?)|(\.[0-9]+))))?$") if k } if requests

schema RabbitmqClusterV1beta1ContainersResizePolicy:
    r"""
    rabbitmq cluster v1beta1 containers resize policy

    Attributes
    ----------
    resourceName : str, default is Undefined, required
        resource name
    restartPolicy : str, default is Undefined, required
        restart policy
    """

    resourceName: str

    restartPolicy: str

_regex_match = regex.match

schema RabbitmqClusterV1beta1ContainersReadinessProbe:
    r"""
    rabbitmq cluster v1beta1 containers readiness probe

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1ReadinessProbeExec, default is Undefined, optional
        exec
    failureThreshold : int, default is Undefined, optional
        failure threshold
    grpc : RabbitmqClusterV1beta1ReadinessProbeGrpc, default is Undefined, optional
        grpc
    httpGet : RabbitmqClusterV1beta1ReadinessProbeHTTPGet, default is Undefined, optional
        http get
    initialDelaySeconds : int, default is Undefined, optional
        initial delay seconds
    periodSeconds : int, default is Undefined, optional
        period seconds
    successThreshold : int, default is Undefined, optional
        success threshold
    tcpSocket : RabbitmqClusterV1beta1ReadinessProbeTCPSocket, default is Undefined, optional
        tcp socket
    terminationGracePeriodSeconds : int, default is Undefined, optional
        termination grace period seconds
    timeoutSeconds : int, default is Undefined, optional
        timeout seconds
    """

    exec?: RabbitmqClusterV1beta1ReadinessProbeExec

    failureThreshold?: int

    grpc?: RabbitmqClusterV1beta1ReadinessProbeGrpc

    httpGet?: RabbitmqClusterV1beta1ReadinessProbeHTTPGet

    initialDelaySeconds?: int

    periodSeconds?: int

    successThreshold?: int

    tcpSocket?: RabbitmqClusterV1beta1ReadinessProbeTCPSocket

    terminationGracePeriodSeconds?: int

    timeoutSeconds?: int

schema RabbitmqClusterV1beta1ContainersPorts:
    r"""
    rabbitmq cluster v1beta1 containers ports

    Attributes
    ----------
    containerPort : int, default is Undefined, required
        container port
    hostIP : str, default is Undefined, optional
        host IP
    hostPort : int, default is Undefined, optional
        host port
    name : str, default is Undefined, optional
        name
    $protocol : str, default is "TCP", optional
        protocol
    """

    containerPort: int

    hostIP?: str

    hostPort?: int

    name?: str

    $protocol?: str = "TCP"

schema RabbitmqClusterV1beta1ContainersLivenessProbe:
    r"""
    rabbitmq cluster v1beta1 containers liveness probe

    Attributes
    ----------
    exec : RabbitmqClusterV1beta1LivenessProbeExec, default is Undefined, optional
        exec
    failureThreshold : int, default is Undefined, optional
        failure threshold
    grpc : RabbitmqClusterV1beta1LivenessProbeGrpc, default is Undefined, optional
        grpc
    httpGet : RabbitmqClusterV1beta1LivenessProbeHTTPGet, default is Undefined, optional
        http get
    initialDelaySeconds : int, default is Undefined, optional
        initial delay seconds
    periodSeconds : int, default is Undefined, optional
        period seconds
    successThreshold : int, default is Undefined, optional
        success threshold
    tcpSocket : RabbitmqClusterV1beta1LivenessProbeTCPSocket, default is Undefined, optional
        tcp socket
    terminationGracePeriodSeconds : int, default is Undefined, optional
        termination grace period seconds
    timeoutSeconds : int, default is Undefined, optional
        timeout seconds
    """

    exec?: RabbitmqClusterV1beta1LivenessProbeExec

    failureThreshold?: int

    grpc?: RabbitmqClusterV1beta1LivenessProbeGrpc

    httpGet?: RabbitmqClusterV1beta1LivenessProbeHTTPGet

    initialDelaySeconds?: int

    periodSeconds?: int

    successThreshold?: int

    tcpSocket?: RabbitmqClusterV1beta1LivenessProbeTCPSocket

    terminationGracePeriodSeconds?: int

    timeoutSeconds?: int

schema RabbitmqClusterV1beta1ContainersLifecycle:
    r"""
    rabbitmq cluster v1beta1 containers lifecycle

    Attributes
    ----------
    postStart : RabbitmqClusterV1beta1LifecyclePostStart, default is Undefined, optional
        post start
    preStop : RabbitmqClusterV1beta1LifecyclePreStop, default is Undefined, optional
        pre stop
    stopSignal : str, default is Undefined, optional
        stop signal
    """

    postStart?: RabbitmqClusterV1beta1LifecyclePostStart

    preStop?: RabbitmqClusterV1beta1LifecyclePreStop

    stopSignal?: str

schema RabbitmqClusterV1beta1ContainersEnv:
    r"""
    rabbitmq cluster v1beta1 containers env

    Attributes
    ----------
    name : str, default is Undefined, required
        name
    value : str, default is Undefined, optional
        value
    valueFrom : RabbitmqClusterV1beta1EnvValueFrom, default is Undefined, optional
        value from
    """

    name: str

    value?: str

    valueFrom?: RabbitmqClusterV1beta1EnvValueFrom

schema RabbitmqClusterV1beta1ContainersEnvFrom:
    r"""
    rabbitmq cluster v1beta1 containers env from

    Attributes
    ----------
    configMapRef : RabbitmqClusterV1beta1EnvFromConfigMapRef, default is Undefined, optional
        config map ref
    prefix : str, default is Undefined, optional
        prefix
    secretRef : RabbitmqClusterV1beta1EnvFromSecretRef, default is Undefined, optional
        secret ref
    """

    configMapRef?: RabbitmqClusterV1beta1EnvFromConfigMapRef

    prefix?: str

    secretRef?: RabbitmqClusterV1beta1EnvFromSecretRef

schema RabbitmqClusterV1beta1ClusterTrustBundleLabelSelector:
    r"""
    rabbitmq cluster v1beta1 cluster trust bundle label selector

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1ClusterTrustBundleLabelSelectorMatchExpressions], default is Undefined, optional
        match expressions
    matchLabels : {str:str}, default is Undefined, optional
        match labels
    """

    matchExpressions?: [RabbitmqClusterV1beta1ClusterTrustBundleLabelSelectorMatchExpressions]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1ClusterTrustBundleLabelSelectorMatchExpressions:
    r"""
    rabbitmq cluster v1beta1 cluster trust bundle label selector match expressions

    Attributes
    ----------
    key : str, default is Undefined, required
        key
    operator : str, default is Undefined, required
        operator
    values : [str], default is Undefined, optional
        values
    """

    key: str

    operator: str

    values?: [str]

schema RabbitmqClusterV1beta1CinderSecretRef:
    r"""
    rabbitmq cluster v1beta1 cinder secret ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    """

    name?: str = ""

schema RabbitmqClusterV1beta1CephfsSecretRef:
    r"""
    rabbitmq cluster v1beta1 cephfs secret ref

    Attributes
    ----------
    name : str, default is Undefined, optional
        name
    """

    name?: str = ""

schema RabbitmqClusterV1beta1AffinityPodAntiAffinity:
    r"""
    Describes pod anti-affinity scheduling rules (e.g. avoid putting this pod in the same node, zone, etc. as some other pod(s)).

    Attributes
    ----------
    preferredDuringSchedulingIgnoredDuringExecution : [RabbitmqClusterV1beta1PodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecution], default is Undefined, optional
        The scheduler will prefer to schedule pods to nodes that satisfy
        the anti-affinity expressions specified by this field, but it may choose
        a node that violates one or more of the expressions. The node that is
        most preferred is the one with the greatest sum of weights, i.e.
        for each node that meets all of the scheduling requirements (resource
        request, requiredDuringScheduling anti-affinity expressions, etc.),
        compute a sum by iterating through the elements of this field and subtracting
        "weight" from the sum if the node has pods which matches the corresponding podAffinityTerm; the
        node(s) with the highest sum are the most preferred.
    requiredDuringSchedulingIgnoredDuringExecution : [RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecution], default is Undefined, optional
        If the anti-affinity requirements specified by this field are not met at
        scheduling time, the pod will not be scheduled onto the node.
        If the anti-affinity requirements specified by this field cease to be met
        at some point during pod execution (e.g. due to a pod label update), the
        system may or may not try to eventually evict the pod from its node.
        When there are multiple elements, the lists of nodes corresponding to each
        podAffinityTerm are intersected, i.e. all terms must be satisfied.
    """

    preferredDuringSchedulingIgnoredDuringExecution?: [RabbitmqClusterV1beta1PodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecution]

    requiredDuringSchedulingIgnoredDuringExecution?: [RabbitmqClusterV1beta1PodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecution]

schema RabbitmqClusterV1beta1AffinityPodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecution:
    r"""
    rabbitmq cluster v1beta1 affinity pod anti affinity required during scheduling ignored during execution

    Attributes
    ----------
    labelSelector : RabbitmqClusterV1beta1AffinityPodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelector, default is Undefined, optional
        label selector
    matchLabelKeys : [str], default is Undefined, optional
        match label keys
    mismatchLabelKeys : [str], default is Undefined, optional
        mismatch label keys
    namespaceSelector : RabbitmqClusterV1beta1AffinityPodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelector, default is Undefined, optional
        namespace selector
    namespaces : [str], default is Undefined, optional
        namespaces
    topologyKey : str, default is Undefined, required
        topology key
    """

    labelSelector?: RabbitmqClusterV1beta1AffinityPodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelector

    matchLabelKeys?: [str]

    mismatchLabelKeys?: [str]

    namespaceSelector?: RabbitmqClusterV1beta1AffinityPodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelector

    namespaces?: [str]

    topologyKey: str

schema RabbitmqClusterV1beta1AffinityPodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelector:
    r"""
    rabbitmq cluster v1beta1 affinity pod anti affinity required during scheduling ignored during execution namespace selector

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1NamespaceSelectorMatchExpressions3], default is Undefined, optional
        match expressions
    matchLabels : {str:str}, default is Undefined, optional
        match labels
    """

    matchExpressions?: [RabbitmqClusterV1beta1NamespaceSelectorMatchExpressions3]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1AffinityPodAntiAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelector:
    r"""
    rabbitmq cluster v1beta1 affinity pod anti affinity required during scheduling ignored during execution label selector

    Attributes
    ----------
    matchExpressions : [RabbitmqClusterV1beta1LabelSelectorMatchExpressions3], default is Undefined, optional
        match expressions
    matchLabels : {str:str}, default is Undefined, optional
        match labels
    """

    matchExpressions?: [RabbitmqClusterV1beta1LabelSelectorMatchExpressions3]

    matchLabels?: {str:str}

schema RabbitmqClusterV1beta1AffinityPodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecution:
    r"""
    rabbitmq cluster v1beta1 affinity pod anti affinity preferred during scheduling ignored during execution

    Attributes
    ----------
    podAffinityTerm : RabbitmqClusterV1beta1AffinityPodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTerm, default is Undefined, required
        pod affinity term
    weight : int, default is Undefined, required
        weight
    """

    podAffinityTerm: RabbitmqClusterV1beta1AffinityPodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTerm

    weight: int

schema RabbitmqClusterV1beta1AffinityPodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTerm:
    r"""
    rabbitmq cluster v1beta1 affinity pod anti affinity preferred during scheduling ignored during execution pod affinity term

    Attributes
    ----------
    labelSelector : RabbitmqClusterV1beta1PodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermLabelSelector, default is Undefined, optional
        label selector
    matchLabelKeys : [str], default is Undefined, optional
        match label keys
    mismatchLabelKeys : [str], default is Undefined, optional
        mismatch label keys
    namespaceSelector : RabbitmqClusterV1beta1PodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermNamespaceSelector, default is Undefined, optional
        namespace selector
    namespaces : [str], default is Undefined, optional
        namespaces
    topologyKey : str, default is Undefined, required
        topology key
    """

    labelSelector?: RabbitmqClusterV1beta1PodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermLabelSelector

    matchLabelKeys?: [str]

    mismatchLabelKeys?: [str]

    namespaceSelector?: RabbitmqClusterV1beta1PodAntiAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTermNamespaceSelector

    namespaces?: [str]

    topologyKey: str

schema RabbitmqClusterV1beta1AffinityPodAffinity:
    r"""
    Describes pod affinity scheduling rules (e.g. co-locate this pod in the same node, zone, etc. as some other pod(s)).

    Attributes
    ----------
    preferredDuringSchedulingIgnoredDuringExecution : [RabbitmqClusterV1beta1PodAffinityPreferredDuringSchedulingIgnoredDuringExecution], default is Undefined, optional
        The scheduler will prefer to schedule pods to nodes that satisfy
        the affinity expressions specified by this field, but it may choose
        a node that violates one or more of the expressions. The node that is
        most preferred is the one with the greatest sum of weights, i.e.
        for each node that meets all of the scheduling requirements (resource
        request, requiredDuringScheduling affinity expressions, etc.),
        compute a sum by iterating through the elements of this field and adding
        "weight" to the sum if the node has pods which matches the corresponding podAffinityTerm; the
        node(s) with the highest sum are the most preferred.
    requiredDuringSchedulingIgnoredDuringExecution : [RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecution], default is Undefined, optional
        If the affinity requirements specified by this field are not met at
        scheduling time, the pod will not be scheduled onto the node.
        If the affinity requirements specified by this field cease to be met
        at some point during pod execution (e.g. due to a pod label update), the
        system may or may not try to eventually evict the pod from its node.
        When there are multiple elements, the lists of nodes corresponding to each
        podAffinityTerm are intersected, i.e. all terms must be satisfied.
    """

    preferredDuringSchedulingIgnoredDuringExecution?: [RabbitmqClusterV1beta1PodAffinityPreferredDuringSchedulingIgnoredDuringExecution]

    requiredDuringSchedulingIgnoredDuringExecution?: [RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecution]

schema RabbitmqClusterV1beta1AffinityPodAffinityRequiredDuringSchedulingIgnoredDuringExecution:
    r"""
    rabbitmq cluster v1beta1 affinity pod affinity required during scheduling ignored during execution

    Attributes
    ----------
    labelSelector : RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelector, default is Undefined, optional
        label selector
    matchLabelKeys : [str], default is Undefined, optional
        match label keys
    mismatchLabelKeys : [str], default is Undefined, optional
        mismatch label keys
    namespaceSelector : RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelector, default is Undefined, optional
        namespace selector
    namespaces : [str], default is Undefined, optional
        namespaces
    topologyKey : str, default is Undefined, required
        topology key
    """

    labelSelector?: RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecutionLabelSelector

    matchLabelKeys?: [str]

    mismatchLabelKeys?: [str]

    namespaceSelector?: RabbitmqClusterV1beta1PodAffinityRequiredDuringSchedulingIgnoredDuringExecutionNamespaceSelector

    namespaces?: [str]

    topologyKey: str

schema RabbitmqClusterV1beta1AffinityPodAffinityPreferredDuringSchedulingIgnoredDuringExecution:
    r"""
    rabbitmq cluster v1beta1 affinity pod affinity preferred during scheduling ignored during execution

    Attributes
    ----------
    podAffinityTerm : RabbitmqClusterV1beta1PodAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTerm, default is Undefined, required
        pod affinity term
    weight : int, default is Undefined, required
        weight
    """

    podAffinityTerm: RabbitmqClusterV1beta1PodAffinityPreferredDuringSchedulingIgnoredDuringExecutionPodAffinityTerm

    weight: int

schema RabbitmqClusterV1beta1AffinityNodeAffinity:
    r"""
    Describes node affinity scheduling rules for the pod.

    Attributes
    ----------
    preferredDuringSchedulingIgnoredDuringExecution : [RabbitmqClusterV1beta1NodeAffinityPreferredDuringSchedulingIgnoredDuringExecution], default is Undefined, optional
        The scheduler will prefer to schedule pods to nodes that satisfy
        the affinity expressions specified by this field, but it may choose
        a node that violates one or more of the expressions. The node that is
        most preferred is the one with the greatest sum of weights, i.e.
        for each node that meets all of the scheduling requirements (resource
        request, requiredDuringScheduling affinity expressions, etc.),
        compute a sum by iterating through the elements of this field and adding
        "weight" to the sum if the node matches the corresponding matchExpressions; the
        node(s) with the highest sum are the most preferred.
    requiredDuringSchedulingIgnoredDuringExecution : RabbitmqClusterV1beta1NodeAffinityRequiredDuringSchedulingIgnoredDuringExecution, default is Undefined, optional
        required during scheduling ignored during execution
    """

    preferredDuringSchedulingIgnoredDuringExecution?: [RabbitmqClusterV1beta1NodeAffinityPreferredDuringSchedulingIgnoredDuringExecution]

    requiredDuringSchedulingIgnoredDuringExecution?: RabbitmqClusterV1beta1NodeAffinityRequiredDuringSchedulingIgnoredDuringExecution

schema RabbitmqClusterV1beta1AffinityNodeAffinityRequiredDuringSchedulingIgnoredDuringExecution:
    r"""
    rabbitmq cluster v1beta1 affinity node affinity required during scheduling ignored during execution

    Attributes
    ----------
    nodeSelectorTerms : [RabbitmqClusterV1beta1NodeAffinityRequiredDuringSchedulingIgnoredDuringExecutionNodeSelectorTerms], default is Undefined, required
        node selector terms
    """

    nodeSelectorTerms: [RabbitmqClusterV1beta1NodeAffinityRequiredDuringSchedulingIgnoredDuringExecutionNodeSelectorTerms]

schema RabbitmqClusterV1beta1AffinityNodeAffinityPreferredDuringSchedulingIgnoredDuringExecution:
    r"""
    rabbitmq cluster v1beta1 affinity node affinity preferred during scheduling ignored during execution

    Attributes
    ----------
    preference : RabbitmqClusterV1beta1NodeAffinityPreferredDuringSchedulingIgnoredDuringExecutionPreference, default is Undefined, required
        preference
    weight : int, default is Undefined, required
        weight
    """

    preference: RabbitmqClusterV1beta1NodeAffinityPreferredDuringSchedulingIgnoredDuringExecutionPreference

    weight: int

