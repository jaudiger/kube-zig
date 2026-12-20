// Auto-generated from Kubernetes OpenAPI spec.
// Do not edit manually. Regenerate with: zig build generate

const std = @import("std");
const json = std.json;
const api_resource = @import("api_resource.zig");
const core_v1 = @import("core_v1.zig");
const meta_v1 = @import("meta_v1.zig");
const pkg_runtime = @import("pkg_runtime.zig");

/// AllocatedDeviceStatus contains the status of an allocated device, if the driver chooses to report it. This may include driver-specific information.
pub const ResourceV1beta2AllocatedDeviceStatus = struct {
    /// Conditions contains the latest observation of the device's state. If the device has been configured according to the class and claim config references, the `Ready` condition should be True.
    conditions: ?[]const meta_v1.MetaV1Condition = null,
    /// Data contains arbitrary driver-specific data.
    data: ?pkg_runtime.PkgRuntimeRawExtension = null,
    /// Device references one device instance via its name in the driver's resource pool. It must be a DNS label.
    device: []const u8,
    /// Driver specifies the name of the DRA driver whose kubelet plugin should be invoked to process the allocation once the claim is needed on a node.
    driver: []const u8,
    /// NetworkData contains network-related information specific to the device.
    networkData: ?ResourceV1beta2NetworkDeviceData = null,
    /// This name together with the driver name and the device name field identify which device was allocated (`<driver name>/<pool name>/<device name>`).
    pool: []const u8,
    /// ShareID uniquely identifies an individual allocation share of the device.
    shareID: ?[]const u8 = null,
};

/// AllocationResult contains attributes of an allocated resource.
pub const ResourceV1beta2AllocationResult = struct {
    /// allocationTimestamp stores the time when the resources were allocated. This field is not guaranteed to be set, in which case that time is unknown.
    allocationTimestamp: ?meta_v1.MetaV1Time = null,
    /// devices is the result of allocating devices.
    devices: ?ResourceV1beta2DeviceAllocationResult = null,
    /// nodeSelector defines where the allocated resources are available. If unset, they are available everywhere.
    nodeSelector: ?core_v1.CoreV1NodeSelector = null,
};

/// CELDeviceSelector contains a CEL expression for selecting a device.
pub const ResourceV1beta2CELDeviceSelector = struct {
    /// expression is a CEL expression which evaluates a single device. It must evaluate to true when the device under consideration satisfies the desired criteria, and false when it does not. Any other result is an error and causes allocation of devices to abort.
    expression: []const u8,
};

/// CapacityRequestPolicy defines how requests consume device capacity and how devices consume counters.
pub const ResourceV1beta2CapacityRequestPolicy = struct {
    /// default specifies how much of this capacity is consumed by a request that does not contain an entry for it in DeviceRequest's Capacity.
    default: ?api_resource.ApiResourceQuantity = null,
    /// validRange defines an acceptable quantity value range in consuming requests.
    validRange: ?ResourceV1beta2CapacityRequestPolicyRange = null,
    /// validValues defines a set of acceptable quantity values in consuming requests.
    validValues: ?[]const api_resource.ApiResourceQuantity = null,
};

/// CapacityRequestPolicyRange defines a valid range for consumable capacity values.
pub const ResourceV1beta2CapacityRequestPolicyRange = struct {
    /// max defines the upper limit for capacity that can be requested.
    max: ?api_resource.ApiResourceQuantity = null,
    /// min specifies the minimum capacity allowed for a consumption request.
    min: api_resource.ApiResourceQuantity,
    /// step defines the step size between valid capacity amounts within the range.
    step: ?api_resource.ApiResourceQuantity = null,
};

/// CapacityRequirements defines the capacity requirements for a specific device request.
pub const ResourceV1beta2CapacityRequirements = struct {
    /// requests represent individual device capacity requests for distinct resources. Each requested name must be defined as a device capacity and/or a shared capacity (referenced by a device through consumesCounters).
    requests: ?json.ArrayHashMap(api_resource.ApiResourceQuantity) = null,
};

/// Counter describes a quantity that is available in a counter set.
pub const ResourceV1beta2Counter = struct {
    /// consumptionPolicy defines how devices consume this counter. The consumed amount is rounded up according to the policy and must satisfy its limits.
    consumptionPolicy: ?ResourceV1beta2CapacityRequestPolicy = null,
    /// value defines how much of a certain device counter is available.
    value: api_resource.ApiResourceQuantity,
};

/// CounterRequirement describes how much of a counter a device consumes.
pub const ResourceV1beta2CounterRequirement = struct {
    /// value defines the statically consumed amount.
    value: ?api_resource.ApiResourceQuantity = null,
    /// valueFrom looks up the requested capacity value in a ResourceClaim via the capacity name. That value is then consumed from the counter instead of using a static value defined by the driver.
    valueFrom: ?ResourceV1beta2CounterValueFrom = null,
};

/// CounterSet defines a named set of counters that are available to be used by devices defined in the ResourcePool.
pub const ResourceV1beta2CounterSet = struct {
    /// counters defines the set of counters for this CounterSet The name of each counter must be unique in that set and must be a DNS label.
    counters: json.ArrayHashMap(ResourceV1beta2Counter),
    /// name defines the name of the counter set. It must be a DNS label.
    name: []const u8,
};

/// CounterSetConsumption records one allocation's resolved valueFrom consumption from one counter set. The containing DeviceRequestAllocationResult identifies the allocated device and its pool.
pub const ResourceV1beta2CounterSetConsumption = struct {
    /// counterSet identifies a counter set in the pool named by the containing allocation result.
    counterSet: []const u8,
    /// counters records this allocation's resolved quantity for each counter in the set. The map contains at most 32 counters; each quantity must be non-negative.
    counters: json.ArrayHashMap(api_resource.ApiResourceQuantity),
};

/// CounterValueFrom looks up the requested capacity value in a ResourceClaim via the capacity name.
pub const ResourceV1beta2CounterValueFrom = struct {
    /// capacityName is the name of a capacity that can be requested in a ResourceClaim. The counter value then defines a capacity that is shared between devices, in contrast to the per-device capacity defined in the device's capacity map. Typically a capacity is either shared or per-device, but it is also valid to use the same capacity name in both places. Requests then need to be satisfied by both.
    capacityName: []const u8,
};

/// Device represents one individual hardware instance that can be selected based on its attributes. Besides the name, exactly one field must be set.
pub const ResourceV1beta2Device = struct {
    /// allNodes indicates that all nodes have access to the device.
    allNodes: ?bool = null,
    /// allowMultipleAllocations marks whether the device is allowed to be allocated to multiple DeviceRequests.
    allowMultipleAllocations: ?bool = null,
    /// attributes defines the set of attributes for this device. The name of each attribute must be unique in that set.
    attributes: ?json.ArrayHashMap(ResourceV1beta2DeviceAttribute) = null,
    /// bindingConditions defines the conditions for proceeding with binding. All of these conditions must be set in the per-device status conditions with a value of True to proceed with binding the pod to the node while scheduling the pod.
    bindingConditions: ?[]const []const u8 = null,
    /// bindingFailureConditions defines the conditions for binding failure. They may be set in the per-device status conditions. If any is set to "True", a binding failure occurred.
    bindingFailureConditions: ?[]const []const u8 = null,
    /// bindsToNode indicates if the usage of an allocation involving this device has to be limited to exactly the node that was chosen when allocating the claim. If set to true, the scheduler will set the ResourceClaim.Status.Allocation.NodeSelector to match the node where the allocation was made.
    bindsToNode: ?bool = null,
    /// capacity defines the set of capacities for this device. The name of each capacity must be unique in that set.
    capacity: ?json.ArrayHashMap(ResourceV1beta2DeviceCapacity) = null,
    /// consumesCounters defines a list of references to sharedCounters and the set of counters that the device will consume from those counter sets.
    consumesCounters: ?[]const ResourceV1beta2DeviceCounterConsumption = null,
    /// name is unique identifier among all devices managed by the driver in the pool. It must be a DNS label.
    name: []const u8,
    /// nodeAllocatableResources defines the mapping of node resources that are managed by the DRA driver exposing this device. This includes resources currently reported in v1.Node `status.allocatable` that are not extended resources (see https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/#extended-resources). Examples include "cpu", "memory", "ephemeral-storage", and hugepages. In addition to standard requests made through the Pod `spec`, these resources can also be requested through claims and allocated by the DRA driver. For example, a CPU DRA driver might allocate exclusive CPUs or auxiliary node memory dependencies of an accelerator device. When the device is allocated for a pod's claim, the scheduler records these resources in the pod's `status.extraNodeAllocatableResources`, as described for mapping and overhead. The keys of this map are the node-allocatable resource names (e.g., "cpu", "memory"). Extended resource names are not permitted as keys.
    nodeAllocatableResources: ?json.ArrayHashMap(ResourceV1beta2NodeAllocatableResource) = null,
    /// nodeName identifies the node where the device is available.
    nodeName: ?[]const u8 = null,
    /// nodeSelector defines the nodes where the device is available.
    nodeSelector: ?core_v1.CoreV1NodeSelector = null,
    /// taints if specified, these are the driver-defined taints.
    taints: ?[]const ResourceV1beta2DeviceTaint = null,
};

/// DeviceAllocationConfiguration gets embedded in an AllocationResult.
pub const ResourceV1beta2DeviceAllocationConfiguration = struct {
    /// opaque provides driver-specific configuration parameters.
    @"opaque": ?ResourceV1beta2OpaqueDeviceConfiguration = null,
    /// requests lists the names of requests where the configuration applies. If empty, its applies to all requests.
    requests: ?[]const []const u8 = null,
    /// source records whether the configuration comes from a class and thus is not something that a normal user would have been able to set or from a claim.
    source: []const u8,
};

/// DeviceAllocationResult is the result of allocating devices.
pub const ResourceV1beta2DeviceAllocationResult = struct {
    /// config is a combination of all the claim and class configuration parameters. Drivers can distinguish between those based on a flag.
    config: ?[]const ResourceV1beta2DeviceAllocationConfiguration = null,
    /// results lists all allocated devices.
    results: ?[]const ResourceV1beta2DeviceRequestAllocationResult = null,
};

/// DeviceAttribute must have exactly one field set.
pub const ResourceV1beta2DeviceAttribute = struct {
    /// bool is a true/false value.
    bool: ?bool = null,
    /// bools is a non-empty list of true/false values.
    bools: ?[]const bool = null,
    /// int is a number.
    int: ?i64 = null,
    /// ints is a non-empty list of numbers.
    ints: ?[]const i64 = null,
    /// string is a string. Must not be longer than 64 characters.
    string: ?[]const u8 = null,
    /// strings is a non-empty list of strings. Each string must not be longer than 64 characters.
    strings: ?[]const []const u8 = null,
    /// version is a semantic version according to semver.org spec 2.0.0. Must not be longer than 64 characters.
    version: ?[]const u8 = null,
    /// versions is a non-empty list of semantic versions according to semver.org spec 2.0.0. Each version string must not be longer than 64 characters.
    versions: ?[]const []const u8 = null,
};

/// DeviceCapacity describes a quantity associated with a device.
pub const ResourceV1beta2DeviceCapacity = struct {
    /// requestPolicy defines how this DeviceCapacity must be consumed when the device is allowed to be shared by multiple allocations.
    requestPolicy: ?ResourceV1beta2CapacityRequestPolicy = null,
    /// value defines how much of a certain capacity that device has.
    value: api_resource.ApiResourceQuantity,
};

/// DeviceClaim defines how to request devices with a ResourceClaim.
pub const ResourceV1beta2DeviceClaim = struct {
    /// config holds configuration for multiple potential drivers which could satisfy requests in this claim. It is ignored while allocating the claim.
    config: ?[]const ResourceV1beta2DeviceClaimConfiguration = null,
    /// constraints must be satisfied by the set of devices that get allocated for the claim.
    constraints: ?[]const ResourceV1beta2DeviceConstraint = null,
    /// requests represent individual requests for distinct devices which must all be satisfied. If empty, nothing needs to be allocated.
    requests: ?[]const ResourceV1beta2DeviceRequest = null,
};

/// DeviceClaimConfiguration is used for configuration parameters in DeviceClaim.
pub const ResourceV1beta2DeviceClaimConfiguration = struct {
    /// opaque provides driver-specific configuration parameters.
    @"opaque": ?ResourceV1beta2OpaqueDeviceConfiguration = null,
    /// requests lists the names of requests where the configuration applies. If empty, it applies to all requests.
    requests: ?[]const []const u8 = null,
};

/// DeviceClass is a vendor- or admin-provided resource that contains device configuration and selectors. It can be referenced in the device requests of a claim to apply these presets. Cluster scoped.
pub const ResourceV1beta2DeviceClass = struct {
    pub const resource_meta = .{
        .group = "resource.k8s.io",
        .version = "v1beta2",
        .kind = "DeviceClass",
        .resource = "deviceclasses",
        .namespaced = false,
        .list_kind = ResourceV1beta2DeviceClassList,
    };

    /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    apiVersion: ?[]const u8 = null,
    /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    kind: ?[]const u8 = null,
    /// metadata is the standard object metadata.
    metadata: ?meta_v1.MetaV1ObjectMeta = null,
    /// spec defines what can be allocated and how to configure it.
    spec: ?ResourceV1beta2DeviceClassSpec = null,
};

/// DeviceClassConfiguration is used in DeviceClass.
pub const ResourceV1beta2DeviceClassConfiguration = struct {
    /// opaque provides driver-specific configuration parameters.
    @"opaque": ?ResourceV1beta2OpaqueDeviceConfiguration = null,
};

/// DeviceClassList is a collection of classes.
pub const ResourceV1beta2DeviceClassList = struct {
    /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    apiVersion: ?[]const u8 = null,
    /// Items is the list of resource classes.
    items: []const ResourceV1beta2DeviceClass,
    /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    kind: ?[]const u8 = null,
    /// Standard list metadata
    metadata: ?meta_v1.MetaV1ListMeta = null,
};

/// DeviceClassSpec is used in a [DeviceClass] to define what can be allocated and how to configure it.
pub const ResourceV1beta2DeviceClassSpec = struct {
    /// config defines configuration parameters that apply to each device that is claimed via this class. Some classses may potentially be satisfied by multiple drivers, so each instance of a vendor configuration applies to exactly one driver.
    config: ?[]const ResourceV1beta2DeviceClassConfiguration = null,
    /// extendedResourceName is the extended resource name for the devices of this class. The devices of this class can be used to satisfy a pod's extended resource requests. It has the same format as the name of a pod's extended resource. It should be unique among all the device classes in a cluster. If two device classes have the same name, then the class created later is picked to satisfy a pod's extended resource requests. If two classes are created at the same time, then the name of the class lexicographically sorted first is picked.
    extendedResourceName: ?[]const u8 = null,
    /// extendedResourceRequest defines how the scheduler populates the device request of each ResourceClaim it synthesizes to satisfy the extended resource of this class.
    extendedResourceRequest: ?ResourceV1beta2ExtendedResourceRequest = null,
    /// selectors must be satisfied by a device which is claimed via this class.
    selectors: ?[]const ResourceV1beta2DeviceSelector = null,
};

/// DeviceConstraint must have exactly one field set besides Requests.
pub const ResourceV1beta2DeviceConstraint = struct {
    /// distinctAttribute requires that all devices in question have this attribute and that its type and value are unique across those devices.
    distinctAttribute: ?[]const u8 = null,
    /// matchAttribute requires that all devices in question have this attribute and that its type and value are the same across those devices.
    matchAttribute: ?[]const u8 = null,
    /// requests is a list of the one or more requests in this claim which must co-satisfy this constraint. If a request is fulfilled by multiple devices, then all of the devices must satisfy the constraint. If this is not specified, this constraint applies to all requests in this claim.
    requests: ?[]const []const u8 = null,
};

/// DeviceCounterConsumption defines a set of counters that a device will consume from a CounterSet.
pub const ResourceV1beta2DeviceCounterConsumption = struct {
    /// compatibilityGroups is a list of opaque group names for this counter set consumption.
    compatibilityGroups: ?[]const []const u8 = null,
    /// counterSet is the name of the set from which the counters defined will be consumed.
    counterSet: []const u8,
    /// counters defines the counters that will be consumed by the device.
    counters: json.ArrayHashMap(ResourceV1beta2CounterRequirement),
};

/// DeviceDerivedAttribute defines a derived attribute computed via CEL.
pub const ResourceV1beta2DeviceDerivedAttribute = struct {
    /// expression is a CEL expression evaluated against each candidate device. The expression must evaluate to a primitive scalar (string, integer, boolean, or semver) or a list of these scalars ([]string, []int64, []bool, []semver) to act as a virtual grouping key. Any other return type is an error and causes CEL evaluation for the device to fail.
    expression: []const u8,
    /// name is the identifier for this derived attribute, used in constraints.
    name: []const u8,
};

/// DeviceRequest is a request for devices required for a claim. This is typically a request for a single resource like a device, but can also ask for several identical devices. With FirstAvailable it is also possible to provide a prioritized list of requests.
pub const ResourceV1beta2DeviceRequest = struct {
    /// exactly specifies the details for a single request that must be met exactly for the request to be satisfied.
    exactly: ?ResourceV1beta2ExactDeviceRequest = null,
    /// firstAvailable contains subrequests, of which exactly one will be selected by the scheduler. It tries to satisfy them in the order in which they are listed here. So if there are two entries in the list, the scheduler will only check the second one if it determines that the first one can not be used.
    firstAvailable: ?[]const ResourceV1beta2DeviceSubRequest = null,
    /// name can be used to reference this request in a pod.spec.containers[].resources.claims entry and in a constraint of the claim.
    name: []const u8,
};

/// DeviceRequestAllocationResult contains the allocation result for one request.
pub const ResourceV1beta2DeviceRequestAllocationResult = struct {
    /// adminAccess indicates that this device was allocated for administrative access. See the corresponding request field for a definition of mode.
    adminAccess: ?bool = null,
    /// bindingConditions contains a copy of the BindingConditions from the corresponding ResourceSlice at the time of allocation.
    bindingConditions: ?[]const []const u8 = null,
    /// bindingFailureConditions contains a copy of the BindingFailureConditions from the corresponding ResourceSlice at the time of allocation.
    bindingFailureConditions: ?[]const []const u8 = null,
    /// consumedCapacity tracks the amount of capacity consumed per device as part of the claim request. The consumed amount may differ from the requested amount: it is rounded up to the nearest valid value based on the device’s requestPolicy if applicable (i.e., may not be less than the requested amount).
    consumedCapacity: ?json.ArrayHashMap(api_resource.ApiResourceQuantity) = null,
    /// consumedCounters records resolved valueFrom consumption for the single device identified by this allocation result, grouped by counter set in that device's pool. Each result records only its own request-dependent amounts. The scheduler sums these amounts across non-admin allocation results, including multiple shares of the same device. Releasing one allocation releases its recorded amounts without changing those of other allocations.
    consumedCounters: ?[]const ResourceV1beta2CounterSetConsumption = null,
    /// device references one device instance via its name in the driver's resource pool. It must be a DNS label.
    device: []const u8,
    /// driver specifies the name of the DRA driver whose kubelet plugin should be invoked to process the allocation once the claim is needed on a node.
    driver: []const u8,
    /// pool together with the driver name and the device name field identify which device was allocated (`<driver name>/<pool name>/<device name>`).
    pool: []const u8,
    /// request is the name of the request in the claim which caused this device to be allocated. If it references a subrequest in the firstAvailable list on a DeviceRequest, this field must include both the name of the main request and the subrequest using the format <main request>/<subrequest>.
    request: []const u8,
    /// shareID uniquely identifies an individual allocation share of the device, used when the device supports multiple simultaneous allocations. It serves as an additional map key to differentiate concurrent shares of the same device.
    shareID: ?[]const u8 = null,
    /// skipNodeOperations lists node-local resource operations (gRPC calls) that will be skipped for this allocated device when determining whether operations are necessary on the node. If all allocated devices for a driver in a claim skip an operation, that gRPC call will be skipped. It is a copy of the ResourceSlice.spec.skipNodeOperations value at the time when the device was allocated.
    skipNodeOperations: ?[]const []const u8 = null,
    /// tolerations is a copy of all tolerations specified in the request at the time when the device got allocated.
    tolerations: ?[]const ResourceV1beta2DeviceToleration = null,
};

/// DeviceSelector must have exactly one field set.
pub const ResourceV1beta2DeviceSelector = struct {
    /// cel contains a CEL expression for selecting a device.
    cel: ?ResourceV1beta2CELDeviceSelector = null,
};

/// DeviceSubRequest describes a request for device provided in the claim.spec.devices.requests[].firstAvailable array. Each is typically a request for a single resource like a device, but can also ask for several identical devices.
pub const ResourceV1beta2DeviceSubRequest = struct {
    /// allocationMode and its related fields define how devices are allocated to satisfy this subrequest. Supported values are:
    allocationMode: ?[]const u8 = null,
    /// capacity define resource requirements against each capacity.
    capacity: ?ResourceV1beta2CapacityRequirements = null,
    /// count is used only when the count mode is "ExactCount". Must be greater than zero. If AllocationMode is ExactCount and this field is not specified, the default is one.
    count: ?i64 = null,
    /// derivedAttributes defines a set of virtual attributes computed via CEL expressions for each candidate device. These virtual attributes can be referenced in `.devices.constraints` to align and match different devices (e.g., co-allocating a GPU and a NIC on the same NUMA node) even if their drivers publish different attributes. Derived attributes are not available via `device.attributes` in the CEL environment when evaluating selector expressions.
    derivedAttributes: ?[]const ResourceV1beta2DeviceDerivedAttribute = null,
    /// deviceClassName references a specific DeviceClass, which can define additional configuration and selectors to be inherited by this subrequest.
    deviceClassName: []const u8,
    /// name can be used to reference this subrequest in the list of constraints or the list of configurations for the claim. References must use the format <main request>/<subrequest>.
    name: []const u8,
    /// selectors define criteria which must be satisfied by a specific device in order for that device to be considered for this subrequest. All selectors must be satisfied for a device to be considered.
    selectors: ?[]const ResourceV1beta2DeviceSelector = null,
    /// tolerations if specified, the request's tolerations.
    tolerations: ?[]const ResourceV1beta2DeviceToleration = null,
};

/// The device this taint is attached to has the "effect" on any claim which does not tolerate the taint and, through the claim, to pods using the claim.
pub const ResourceV1beta2DeviceTaint = struct {
    /// effect is the effect of the taint on claims that do not tolerate the taint and through such claims on the pods using them.
    effect: []const u8,
    /// key is the taint key to be applied to a device. Must be a label name.
    key: []const u8,
    /// timeAdded represents the time at which the taint was added or (only in a DeviceTaintRule) the effect was modified. Added automatically during create or update if not set.
    timeAdded: ?meta_v1.MetaV1Time = null,
    /// value is the taint value corresponding to the taint key. Must be a label value.
    value: ?[]const u8 = null,
};

/// DeviceTaintRule adds one taint to all devices which match the selector. This has the same effect as if the taint was specified directly in the ResourceSlice by the DRA driver.
pub const ResourceV1beta2DeviceTaintRule = struct {
    pub const resource_meta = .{
        .group = "resource.k8s.io",
        .version = "v1beta2",
        .kind = "DeviceTaintRule",
        .resource = "devicetaintrules",
        .namespaced = false,
        .list_kind = ResourceV1beta2DeviceTaintRuleList,
    };

    /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    apiVersion: ?[]const u8 = null,
    /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    kind: ?[]const u8 = null,
    /// metadata is the standard object metadata.
    metadata: ?meta_v1.MetaV1ObjectMeta = null,
    /// spec specifies the selector and one taint.
    spec: ResourceV1beta2DeviceTaintRuleSpec,
    /// status provides information about what was requested in the spec.
    status: ?ResourceV1beta2DeviceTaintRuleStatus = null,
};

/// DeviceTaintRuleList is a collection of DeviceTaintRules.
pub const ResourceV1beta2DeviceTaintRuleList = struct {
    /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    apiVersion: ?[]const u8 = null,
    /// Items is the list of DeviceTaintRules.
    items: []const ResourceV1beta2DeviceTaintRule,
    /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    kind: ?[]const u8 = null,
    /// Standard list metadata
    metadata: ?meta_v1.MetaV1ListMeta = null,
};

/// DeviceTaintRuleSpec specifies the selector and one taint.
pub const ResourceV1beta2DeviceTaintRuleSpec = struct {
    /// deviceSelector defines which device(s) the taint is applied to. All selector criteria must be satisfied for a device to match. The empty selector matches all devices. Without a selector, no devices are matches.
    deviceSelector: ?ResourceV1beta2DeviceTaintSelector = null,
    /// taint is the taint that gets applied to matching devices.
    taint: ResourceV1beta2DeviceTaint,
};

/// DeviceTaintRuleStatus provides information about an on-going pod eviction.
pub const ResourceV1beta2DeviceTaintRuleStatus = struct {
    /// conditions provide information about the state of the DeviceTaintRule and the cluster at some point in time, in a machine-readable and human-readable format.
    conditions: ?[]const meta_v1.MetaV1Condition = null,
};

/// DeviceTaintSelector defines which device(s) a DeviceTaintRule applies to. The empty selector matches all devices. Without a selector, no devices are matched.
pub const ResourceV1beta2DeviceTaintSelector = struct {
    /// all explicitly selects every device from every driver in the cluster when set to true. It must not be combined with driver, pool, or device: those must all be unset when all is true.
    all: ?bool = null,
    /// device is the device name. If device is set, only devices with that name are selected. This field corresponds to slice.spec.devices[].name.
    device: ?[]const u8 = null,
    /// driver is the driver name. If driver is set, only devices from that driver are selected. This fields corresponds to slice.spec.driver.
    driver: ?[]const u8 = null,
    /// pool is the pool name. If pool is set, only devices in that pool are selected.
    pool: ?[]const u8 = null,
};

/// The ResourceClaim this DeviceToleration is attached to tolerates any taint that matches the triple <key,value,effect> using the matching operator <operator>.
pub const ResourceV1beta2DeviceToleration = struct {
    /// effect indicates the taint effect to match. Empty means match all taint effects. When specified, allowed values are NoSchedule and NoExecute.
    effect: ?[]const u8 = null,
    /// key is the taint key that the toleration applies to. Empty means match all taint keys. If the key is empty, operator must be Exists; this combination means to match all values and all keys. Must be a label name.
    key: ?[]const u8 = null,
    /// operator represents a key's relationship to the value. Valid operators are Exists and Equal. Defaults to Equal. Exists is equivalent to wildcard for value, so that a ResourceClaim can tolerate all taints of a particular category.
    operator: ?[]const u8 = null,
    /// tolerationSeconds represents the period of time the toleration (which must be of effect NoExecute, otherwise this field is ignored) tolerates the taint. By default, it is not set, which means tolerate the taint forever (do not evict). Zero and negative values will be treated as 0 (evict immediately) by the system. If larger than zero, the time when the pod needs to be evicted is calculated as <time when taint was adedd> + <toleration seconds>.
    tolerationSeconds: ?i64 = null,
    /// value is the taint value the toleration matches to. If the operator is Exists, the value must be empty, otherwise just a regular string. Must be a label value.
    value: ?[]const u8 = null,
};

/// ExactDeviceRequest is a request for one or more identical devices.
pub const ResourceV1beta2ExactDeviceRequest = struct {
    /// adminAccess indicates that this is a claim for administrative access to the device(s). Claims with AdminAccess are expected to be used for monitoring or other management services for a device.  They ignore all ordinary claims to the device with respect to access modes and any resource allocations.
    adminAccess: ?bool = null,
    /// allocationMode and its related fields define how devices are allocated to satisfy this request. Supported values are:
    allocationMode: ?[]const u8 = null,
    /// capacity define resource requirements against each capacity.
    capacity: ?ResourceV1beta2CapacityRequirements = null,
    /// count is used only when the count mode is "ExactCount". Must be greater than zero. If AllocationMode is ExactCount and this field is not specified, the default is one.
    count: ?i64 = null,
    /// derivedAttributes defines a set of virtual attributes computed via CEL expressions for each candidate device. These virtual attributes can be referenced in `.devices.constraints` to align and match different devices (e.g., co-allocating a GPU and a NIC on the same NUMA node) even if their drivers publish different attributes. Derived attributes are not available via `device.attributes` in the CEL environment when evaluating selector expressions.
    derivedAttributes: ?[]const ResourceV1beta2DeviceDerivedAttribute = null,
    /// deviceClassName references a specific DeviceClass, which can define additional configuration and selectors to be inherited by this request.
    deviceClassName: []const u8,
    /// selectors define criteria which must be satisfied by a specific device in order for that device to be considered for this request. All selectors must be satisfied for a device to be considered.
    selectors: ?[]const ResourceV1beta2DeviceSelector = null,
    /// tolerations if specified, the request's tolerations.
    tolerations: ?[]const ResourceV1beta2DeviceToleration = null,
};

/// ExtendedResourceRequest defines fields which the scheduler copies onto the device request it synthesizes for an extended resource.
pub const ResourceV1beta2ExtendedResourceRequest = struct {
    /// capacity defines the fixed capacity amounts that the scheduler requests on every ResourceClaim it synthesizes to satisfy the extended resource of this class.
    capacity: ?ResourceV1beta2CapacityRequirements = null,
};

/// NetworkDeviceData provides network-related details for the allocated device. This information may be filled by drivers or other components to configure or identify the device within a network context.
pub const ResourceV1beta2NetworkDeviceData = struct {
    /// hardwareAddress represents the hardware address (e.g. MAC Address) of the device's network interface.
    hardwareAddress: ?[]const u8 = null,
    /// interfaceName specifies the name of the network interface associated with the allocated device. This might be the name of a physical or virtual network interface being configured in the pod.
    interfaceName: ?[]const u8 = null,
    /// ips lists the network addresses assigned to the device's network interface. This can include both IPv4 and IPv6 addresses. The IPs are in the CIDR notation, which includes both the address and the associated subnet mask. e.g.: "192.0.2.5/24" for IPv4 and "2001:db8::5/64" for IPv6.
    ips: ?[]const []const u8 = null,
};

/// NodeAllocatableMapping defines how a DRA allocation directly translates into a node allocatable resource quantity. The mapping can be derived from either the count of allocated devices (via deviceMultiplier) or the specific capacity consumed (via capacityKey and capacityMultiplier). These options are mutually exclusive. The scheduler records the mapped quantity in the pod's `status.extraNodeAllocatableResources`: once in the requests and limits of the pod level entry, and in the limits of the container entry of each container referencing the claim, so that each of these containers can use all of it while the pod level entry caps their total usage.
pub const ResourceV1beta2NodeAllocatableMapping = struct {
    /// capacityKey references a capacity name defined as a key in the `spec.devices[*].capacity` map. When this field is set, the value associated with this key in the `status.allocation.devices.results[*].consumedCapacity` map (for a specific claim allocation) determines the base quantity for the node allocatable resource. `capacityMultiplier` must also be set and is multiplied with the base quantity.
    capacityKey: ?[]const u8 = null,
    /// capacityMultiplier is used as a multiplier for the allocated capacity consumed. It is only valid if `capacityKey` is set. The final node allocatable resource amount is `consumedCapacity[capacityKey]` * `capacityMultiplier`. For example, if a Device's capacity "dra.example.com/cores" is consumed, and each "core" provides 2 "cpu"s, the mapping would be: {ResourceName: "cpu", capacityKey: "dra.example.com/cores", capacityMultiplier: "2"}. If a claim consumes 8 "dra.example.com/cores", the CPU footprint is 8 * 2 = 16.
    capacityMultiplier: ?api_resource.ApiResourceQuantity = null,
    /// deviceMultiplier is used as a multiplier for the allocated device count in the claim. The final node allocatable resource amount is `deviceCount` * `deviceMultiplier`. For example, a DRA driver representing each cache complex (CCX) as a device would have {ResourceName: "cpu", deviceMultiplier: "8"} in its `nodeAllocatableResources`. If 2 devices (CCX) are allocated to the claim, 2 * 8 = 16 CPUs would be considered as allocated. It is only valid when `capacityKey` and `capacityMultiplier` are not set.
    deviceMultiplier: ?api_resource.ApiResourceQuantity = null,
};

/// NodeAllocatableOverhead defines auxiliary resource overheads incurred when allocating a device. Overheads can be specified as a fixed cost per pod referencing the claim, a variable cost per container reference, or both. The scheduler records the overhead in the pod's `status.extraNodeAllocatableResources`, as described for perContainer.
pub const ResourceV1beta2NodeAllocatableOverhead = struct {
    /// perContainer is applied per container reference to the claim. This models overhead scaling linearly with the number of containers actively using the device. When both PerPod and PerContainer are specified, the total overhead allocated for each pod referencing the claim is computed as: Quantity = PerPod + (PerContainer * NumReferences) The scheduler records this overhead in the pod's `status.extraNodeAllocatableResources`: - The pod level entry (requests and limits) gets PerPod + (PerContainer * NumReferences).
    perContainer: ?api_resource.ApiResourceQuantity = null,
    /// perPod is overhead applied once per pod referencing the claim on this node. This is a flat overhead incurred for every pod referencing the claim.
    perPod: ?api_resource.ApiResourceQuantity = null,
};

/// NodeAllocatableResource defines the translation between the DRA device/capacity units requested to the corresponding quantity of the node allocatable resource. At least one of Mapping or Overhead must be specified. Not specifying either is an invalid configuration.
pub const ResourceV1beta2NodeAllocatableResource = struct {
    /// mapping is used when the device directly models a node allocatable resource like standard CPU or memory (e.g., with a CPU DRA driver). The calculated quantity is accounted for exactly once per claim instance on the node. To prevent node cgroup isolation friction, the scheduler explicitly blocks sharing mapped device claims across multiple pods.
    mapping: ?ResourceV1beta2NodeAllocatableMapping = null,
    /// overhead contains fields for modeling auxiliary overhead incurred on node allocatable resources when allocating devices that are not themselves modeling a node allocatable resource (e.g., host memory overhead for GPUs). Sharing overhead-mapped claims across multiple pods is allowed. The node allocatable overhead is accounted for individually for each pod referencing the claim. Overhead is always subtracted from the node's allocatable capacity for the resource, even when mapping is specified for the same resource. Eg: If a device models memory capacity per socket as a consumable capacity pool via Mapping (with CapacityKey), any overhead specified for the same resource will be subtracted from the node's general allocatable capacity and not from the per-socket capacity pool in Mapping.
    overhead: ?ResourceV1beta2NodeAllocatableOverhead = null,
};

/// OpaqueDeviceConfiguration contains configuration parameters for a driver in a format defined by the driver vendor.
pub const ResourceV1beta2OpaqueDeviceConfiguration = struct {
    /// driver is used to determine which kubelet plugin needs to be passed these configuration parameters.
    driver: []const u8,
    /// parameters can contain arbitrary data. It is the responsibility of the driver developer to handle validation and versioning. Typically this includes self-identification and a version ("kind" + "apiVersion" for Kubernetes types), with conversion between different versions.
    parameters: pkg_runtime.PkgRuntimeRawExtension,
};

/// ResourceClaim describes a request for access to resources in the cluster, for use by workloads. For example, if a workload needs an accelerator device with specific properties, this is how that request is expressed. The status stanza tracks whether this claim has been satisfied and what specific resources have been allocated.
pub const ResourceV1beta2ResourceClaim = struct {
    pub const resource_meta = .{
        .group = "resource.k8s.io",
        .version = "v1beta2",
        .kind = "ResourceClaim",
        .resource = "resourceclaims",
        .namespaced = true,
        .list_kind = ResourceV1beta2ResourceClaimList,
    };

    /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    apiVersion: ?[]const u8 = null,
    /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    kind: ?[]const u8 = null,
    /// metadata is the standard object metadata.
    metadata: ?meta_v1.MetaV1ObjectMeta = null,
    /// spec describes what is being requested and how to configure it. The spec is immutable.
    spec: ?ResourceV1beta2ResourceClaimSpec = null,
    /// status describes whether the claim is ready to use and what has been allocated.
    status: ?ResourceV1beta2ResourceClaimStatus = null,
};

/// ResourceClaimConsumerReference contains enough information to let you locate the consumer of a ResourceClaim. The user must be a resource in the same namespace as the ResourceClaim.
pub const ResourceV1beta2ResourceClaimConsumerReference = struct {
    /// apiGroup is the group for the resource being referenced. It is empty for the core API. This matches the group in the APIVersion that is used when creating the resources.
    apiGroup: ?[]const u8 = null,
    /// name is the name of resource being referenced.
    name: []const u8,
    /// resource is the type of resource being referenced, for example "pods".
    resource: []const u8,
    /// uid identifies exactly one incarnation of the resource.
    uid: []const u8,
};

/// ResourceClaimList is a collection of claims.
pub const ResourceV1beta2ResourceClaimList = struct {
    /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    apiVersion: ?[]const u8 = null,
    /// Items is the list of resource claims.
    items: []const ResourceV1beta2ResourceClaim,
    /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    kind: ?[]const u8 = null,
    /// Standard list metadata
    metadata: ?meta_v1.MetaV1ListMeta = null,
};

/// ResourceClaimSpec defines what is being requested in a ResourceClaim and how to configure it.
pub const ResourceV1beta2ResourceClaimSpec = struct {
    /// devices defines how to request devices.
    devices: ?ResourceV1beta2DeviceClaim = null,
};

/// ResourceClaimStatus tracks whether the resource has been allocated and what the result of that was.
pub const ResourceV1beta2ResourceClaimStatus = struct {
    /// allocation is set once the claim has been allocated successfully.
    allocation: ?ResourceV1beta2AllocationResult = null,
    /// devices contains the status of each device allocated for this claim, as reported by the driver. This can include driver-specific information. Entries are owned by their respective drivers.
    devices: ?[]const ResourceV1beta2AllocatedDeviceStatus = null,
    /// reservedFor indicates which entities are currently allowed to use the claim. A Pod which references a ResourceClaim which is not reserved for that Pod will not be started. A claim that is in use or might be in use because it has been reserved must not get deallocated.
    reservedFor: ?[]const ResourceV1beta2ResourceClaimConsumerReference = null,
};

/// ResourceClaimTemplate is used to produce ResourceClaim objects.
pub const ResourceV1beta2ResourceClaimTemplate = struct {
    pub const resource_meta = .{
        .group = "resource.k8s.io",
        .version = "v1beta2",
        .kind = "ResourceClaimTemplate",
        .resource = "resourceclaimtemplates",
        .namespaced = true,
        .list_kind = ResourceV1beta2ResourceClaimTemplateList,
    };

    /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    apiVersion: ?[]const u8 = null,
    /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    kind: ?[]const u8 = null,
    /// metadata is the standard object metadata.
    metadata: ?meta_v1.MetaV1ObjectMeta = null,
    /// spec describes the ResourceClaim that is to be generated.
    spec: ?ResourceV1beta2ResourceClaimTemplateSpec = null,
};

/// ResourceClaimTemplateList is a collection of claim templates.
pub const ResourceV1beta2ResourceClaimTemplateList = struct {
    /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    apiVersion: ?[]const u8 = null,
    /// Items is the list of resource claim templates.
    items: []const ResourceV1beta2ResourceClaimTemplate,
    /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    kind: ?[]const u8 = null,
    /// Standard list metadata
    metadata: ?meta_v1.MetaV1ListMeta = null,
};

/// ResourceClaimTemplateSpec contains the metadata and fields for a ResourceClaim.
pub const ResourceV1beta2ResourceClaimTemplateSpec = struct {
    /// metadata may contain labels and annotations that will be copied into the ResourceClaim when creating it. No other fields are allowed and will be rejected during validation.
    metadata: ?meta_v1.MetaV1ObjectMeta = null,
    /// spec for the ResourceClaim. The entire content is copied unchanged into the ResourceClaim that gets created from this template. The same fields as in a ResourceClaim are also valid here.
    spec: ?ResourceV1beta2ResourceClaimSpec = null,
};

/// ResourcePool describes the pool that ResourceSlices belong to.
pub const ResourceV1beta2ResourcePool = struct {
    /// generation tracks the change in a pool over time. Whenever a driver changes something about one or more of the resources in a pool, it must change the generation in all ResourceSlices which are part of that pool. Consumers of ResourceSlices should only consider resources from the pool with the highest generation number. The generation may be reset by drivers, which should be fine for consumers, assuming that all ResourceSlices in a pool are updated to match or deleted.
    generation: i64,
    /// name is used to identify the pool. For node-local devices, this is often the node name, but this is not required. A field selector can be used to list only ResourceSlice objects belonging to a certain pool.
    name: []const u8,
    /// resourceSliceCount is the total number of ResourceSlices in the pool at this generation number. Must be greater than zero.
    resourceSliceCount: i64,
};

/// ResourceSlice represents one or more resources in a pool of similar resources, managed by a common driver. A pool may span more than one ResourceSlice, and exactly how many ResourceSlices comprise a pool is determined by the driver.
pub const ResourceV1beta2ResourceSlice = struct {
    pub const resource_meta = .{
        .group = "resource.k8s.io",
        .version = "v1beta2",
        .kind = "ResourceSlice",
        .resource = "resourceslices",
        .namespaced = false,
        .list_kind = ResourceV1beta2ResourceSliceList,
    };

    /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    apiVersion: ?[]const u8 = null,
    /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    kind: ?[]const u8 = null,
    /// metadata is the standard object metadata.
    metadata: ?meta_v1.MetaV1ObjectMeta = null,
    /// spec contains the information published by the driver.
    spec: ResourceV1beta2ResourceSliceSpec,
};

/// ResourceSliceList is a collection of ResourceSlices.
pub const ResourceV1beta2ResourceSliceList = struct {
    /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    apiVersion: ?[]const u8 = null,
    /// Items is the list of resource ResourceSlices.
    items: []const ResourceV1beta2ResourceSlice,
    /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    kind: ?[]const u8 = null,
    /// Standard list metadata
    metadata: ?meta_v1.MetaV1ListMeta = null,
};

/// ResourceSliceSpec contains the information published by the driver in one ResourceSlice.
pub const ResourceV1beta2ResourceSliceSpec = struct {
    /// allNodes indicates that all nodes have access to the resources in the pool.
    allNodes: ?bool = null,
    /// devices lists some or all of the devices in this pool.
    devices: ?[]const ResourceV1beta2Device = null,
    /// driver identifies the DRA driver providing the capacity information. A field selector can be used to list only ResourceSlice objects with a certain driver name.
    driver: []const u8,
    /// nodeName identifies the node which provides the resources in this pool. A field selector can be used to list only ResourceSlice objects belonging to a certain node.
    nodeName: ?[]const u8 = null,
    /// nodeSelector defines which nodes have access to the resources in the pool, when that pool is not limited to a single node.
    nodeSelector: ?core_v1.CoreV1NodeSelector = null,
    /// partitionTypeAttribute names a string device attribute (by fully qualified name, e.g. "gpu.example.com/profile") whose value labels each device with its partition type, such as "Full" or "Half" for a MIG-style GPU.
    partitionTypeAttribute: ?[]const u8 = null,
    /// perDeviceNodeSelection defines whether the access from nodes to resources in the pool is set on the ResourceSlice level or on each device. If it is set to true, every device defined the ResourceSlice must specify this individually.
    perDeviceNodeSelection: ?bool = null,
    /// pool describes the pool that this ResourceSlice belongs to.
    pool: ResourceV1beta2ResourcePool,
    /// sharedCounters defines a list of counter sets, each of which has a name and a list of counters available.
    sharedCounters: ?[]const ResourceV1beta2CounterSet = null,
    /// skipNodeOperations lists node-local resource operations (gRPC calls) that will be skipped for the devices in this slice when determining whether operations are necessary on the node. If all allocated devices for a driver in a claim skip an operation, that gRPC call will be skipped. Valid values are:
    skipNodeOperations: ?[]const []const u8 = null,
};
