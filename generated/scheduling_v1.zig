// Auto-generated from Kubernetes OpenAPI spec.
// Do not edit manually. Regenerate with: zig build generate

const std = @import("std");
const json = std.json;
const meta_v1 = @import("meta_v1.zig");

/// PriorityClass defines mapping from a priority class name to the priority integer value. The value can be any valid integer.
pub const SchedulingV1PriorityClass = struct {
    pub const resource_meta = .{
        .group = "scheduling.k8s.io",
        .version = "v1",
        .kind = "PriorityClass",
        .resource = "priorityclasses",
        .namespaced = false,
        .list_kind = SchedulingV1PriorityClassList,
    };

    /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    apiVersion: ?[]const u8 = null,
    /// description is an arbitrary string that usually provides guidelines on when this priority class should be used.
    description: ?[]const u8 = null,
    /// globalDefault specifies whether this PriorityClass should be considered as the default priority for pods that do not have any priority class. Only one PriorityClass can be marked as `globalDefault`. However, if more than one PriorityClasses exists with their `globalDefault` field set to true, the smallest value of such global default PriorityClasses will be used as the default priority.
    globalDefault: ?bool = null,
    /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    kind: ?[]const u8 = null,
    /// metadata is the standard object metadata. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata
    metadata: ?meta_v1.MetaV1ObjectMeta = null,
    /// preemptionPolicy is the Policy for preempting pods with lower priority. One of Never, PreemptLowerPriority. Defaults to PreemptLowerPriority if unset.
    preemptionPolicy: ?[]const u8 = null,
    /// value represents the integer value of this priority class. This is the actual priority that pods receive when they have the name of this class in their pod spec.
    value: ?i32 = null,
};

/// PriorityClassList is a collection of priority classes.
pub const SchedulingV1PriorityClassList = struct {
    /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
    apiVersion: ?[]const u8 = null,
    /// items is the list of PriorityClasses
    items: []const SchedulingV1PriorityClass,
    /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
    kind: ?[]const u8 = null,
    /// Standard list metadata More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata
    metadata: ?meta_v1.MetaV1ListMeta = null,
};

/// WorkloadPodGroupAllDisruptionMode indicates that all pods in the group must be disrupted together.
pub const SchedulingV1WorkloadPodGroupAllDisruptionMode = json.ArrayHashMap(json.Value);

/// WorkloadPodGroupBasicSchedulingPolicy indicates standard Kubernetes scheduling behavior.
pub const SchedulingV1WorkloadPodGroupBasicSchedulingPolicy = json.ArrayHashMap(json.Value);

/// WorkloadPodGroupDisruptionMode defines how individual pods within a group can be disrupted. Exactly one mode must be set.
pub const SchedulingV1WorkloadPodGroupDisruptionMode = struct {
    /// all specifies that all pods in the group must be disrupted together.
    all: ?SchedulingV1WorkloadPodGroupAllDisruptionMode = null,
    /// single specifies that pods can be disrupted independently from each other.
    single: ?SchedulingV1WorkloadPodGroupSingleDisruptionMode = null,
};

/// WorkloadPodGroupGangSchedulingPolicy defines the parameters for gang (all-or-nothing) scheduling.
pub const SchedulingV1WorkloadPodGroupGangSchedulingPolicy = struct {
    /// minCount is the minimum number of pods that must be scheduled at the same time for the scheduler to admit the entire group. This field is optional. If it is not specified, the controller should inject a context-specific sane default (e.g., parallelism for a Job). If set, it must be a positive integer.
    minCount: ?i32 = null,
};

/// WorkloadPodGroupResourceClaim references a dynamic resource claim that is shared across pods in the group.
pub const SchedulingV1WorkloadPodGroupResourceClaim = struct {
    /// name uniquely identifies this resource claim inside the group. This field is required. It must be a DNS_LABEL.
    name: []const u8,
    /// resourceClaimName is the name of a ResourceClaim object in the same namespace. This field is optional. If it is not specified, no resource claim is used. If set, it must be a DNS subdomain.
    resourceClaimName: ?[]const u8 = null,
    /// resourceClaimTemplateName is the name of a ResourceClaimTemplate object in the same namespace. This field is optional. If it is not specified, no resource claim template is used. If set, it must be a DNS subdomain.
    resourceClaimTemplateName: ?[]const u8 = null,
};

/// WorkloadPodGroupSchedulingConstraints defines leaf-level scheduling constraints, such as topology.
pub const SchedulingV1WorkloadPodGroupSchedulingConstraints = struct {
    /// topology specifies desired topological placements for all pods within the pod group. If unset, no topology placement is requested.
    topology: ?[]const SchedulingV1WorkloadTopologyConstraint = null,
};

/// WorkloadPodGroupSchedulingPolicy defines the scheduling policy for a group of pods managed by a workload controller. Exactly one policy must be set.
pub const SchedulingV1WorkloadPodGroupSchedulingPolicy = struct {
    /// basic specifies that standard, pod-by-pod Kubernetes scheduling behavior should be used.
    basic: ?SchedulingV1WorkloadPodGroupBasicSchedulingPolicy = null,
    /// gang specifies all-or-nothing scheduling semantics.
    gang: ?SchedulingV1WorkloadPodGroupGangSchedulingPolicy = null,
};

/// WorkloadPodGroupSingleDisruptionMode indicates that individual pods can be disrupted independently.
pub const SchedulingV1WorkloadPodGroupSingleDisruptionMode = json.ArrayHashMap(json.Value);

/// WorkloadTopologyConstraint defines a topology constraint for a group of pods managed by a workload controller.
pub const SchedulingV1WorkloadTopologyConstraint = struct {
    /// key specifies the key of the node label representing the topology domain. All pods within the PodGroup (or CompositePodGroup) must be colocated within the same domain instance. Different groups can land on different domain instances even if they derive from the same template. Nodes where this label is missing or has an empty value do not belong to any domain instance, so pods within the PodGroup/CompositePodGroup cannot be scheduled onto them. Examples: "topology.kubernetes.io/rack"
    key: []const u8,
};
