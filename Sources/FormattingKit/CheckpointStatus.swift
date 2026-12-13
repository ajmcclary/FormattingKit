// MARK: - CheckpointStatus

/// Lifecycle status of a model checkpoint.
///
/// The raw values are the lowercase case names, which is how the status is encoded.
public nonisolated enum CheckpointStatus: String, Equatable, Codable, Sendable, CaseIterable {
    case candidate
    case promoted
    case archived
    case rejected

    /// A human-readable name for the checkpoint status (e.g. "Promoted", "Archived").
    public var displayName: String {
        switch self {
        case .candidate: "Candidate"
        case .promoted: "Promoted"
        case .archived: "Archived"
        case .rejected: "Rejected"
        }
    }
}
