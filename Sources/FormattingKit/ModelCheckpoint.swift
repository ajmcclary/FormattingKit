import Foundation

// MARK: - ModelCheckpoint

/// Represents a saved model checkpoint from a training run.
/// Encodes to and decodes from snake_case JSON keys; see ``CodingKeys``.
public nonisolated struct ModelCheckpoint: Equatable, Identifiable, Codable, Sendable {
    public nonisolated enum CodingKeys: String, CodingKey {
        case id
        case trainingRunID = "training_run_id"
        case modelType = "model_type"
        case versionTag = "version_tag"
        case storageKey = "storage_key"
        case sizeBytes = "size_bytes"
        case evalMetrics = "eval_metrics"
        case status
        case promotedDate = "promoted_at"
        case createdDate = "created_at"
    }

    public let id: UUID
    public let trainingRunID: UUID
    public var modelType: String
    public var versionTag: String
    public var storageKey: String
    public var sizeBytes: Int?
    /// Numeric evaluation metrics, keyed by metric name.
    public var evalMetrics: [String: Double]?
    public var status: CheckpointStatus
    public var promotedDate: Date?
    public var createdDate: Date

    public init(
        id: UUID = UUID(),
        trainingRunID: UUID = UUID(),
        modelType: String = "whisper",
        versionTag: String = "",
        storageKey: String = "",
        sizeBytes: Int? = nil,
        evalMetrics: [String: Double]? = nil,
        status: CheckpointStatus = .candidate,
        promotedDate: Date? = nil,
        createdDate: Date = .now
    ) {
        self.id = id
        self.trainingRunID = trainingRunID
        self.modelType = modelType
        self.versionTag = versionTag
        self.storageKey = storageKey
        self.sizeBytes = sizeBytes
        self.evalMetrics = evalMetrics
        self.status = status
        self.promotedDate = promotedDate
        self.createdDate = createdDate
    }
}
