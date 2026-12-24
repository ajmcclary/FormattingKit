// MARK: - CheckpointStatus

/// Lifecycle status of a model checkpoint.
///
/// The raw values are the lowercase case names, which is how the status is encoded.
/// Matching is exact: decoding any other string, including a different capitalization, throws a `DecodingError`.
/// There is no fallback case, so a caller reading data that may hold newer statuses has to handle that error.
///
/// The type doesn't restrict which status can follow another.
public nonisolated enum CheckpointStatus: String, Equatable, Codable, Sendable, CaseIterable {
    /// Not yet promoted, archived or rejected. This is the default for a new ``ModelCheckpoint``.
    case candidate
    /// Chosen for use. ``ModelCheckpoint/promotedDate`` can record when.
    case promoted
    /// Kept for reference rather than active use.
    case archived
    /// Evaluated and turned down.
    case rejected

    /// A human-readable name for the checkpoint status (e.g. "Promoted", "Archived").
    ///
    /// The name is in English and isn't localized. Use `rawValue` for storage.
    public var displayName: String {
        switch self {
        case .candidate: "Candidate"
        case .promoted: "Promoted"
        case .archived: "Archived"
        case .rejected: "Rejected"
        }
    }
}
