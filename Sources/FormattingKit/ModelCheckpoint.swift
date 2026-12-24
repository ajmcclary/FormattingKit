import Foundation

// MARK: - ModelCheckpoint

/// Represents a saved model checkpoint from a training run.
/// Encodes to and decodes from snake_case JSON keys; see ``CodingKeys``.
///
/// The type is a plain value: it doesn't read the stored file, validate its fields, or keep ``status`` and
/// ``promotedDate`` consistent with each other. Those rules belong to the caller.
///
/// ## Dates
///
/// The encoder and decoder you supply choose how ``createdDate`` and ``promotedDate`` are written. Set the same
/// strategy on both sides. `JSONEncoder` defaults to a number of seconds since January 1, 2001, which other systems
/// can mistake for a Unix timestamp. `.iso8601` is easier to exchange but writes whole seconds, so a date with a
/// fractional part, such as the default ``createdDate``, doesn't compare equal after a round trip.
///
/// ## Missing and null values
///
/// The defaults in the initializer don't apply to decoding. ``sizeBytes``, ``evalMetrics`` and ``promotedDate`` decode
/// as `nil` when their key is absent or null, and their keys are left out when a `nil` value is encoded. Every other
/// key is required: decoding throws a `DecodingError` if one is absent or null.
///
/// ## Key strategies
///
/// ``CodingKeys`` already holds the snake_case names, so leave `JSONDecoder.keyDecodingStrategy` at its default.
/// `.convertFromSnakeCase` rewrites the incoming keys so that they no longer match.
public nonisolated struct ModelCheckpoint: Equatable, Identifiable, Codable, Sendable {
    /// The JSON key for each property.
    ///
    /// Two names differ by more than case: ``createdDate`` is `created_at` and ``promotedDate`` is `promoted_at`.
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

    /// Identifies this checkpoint.
    public let id: UUID
    /// Identifies the training run that produced this checkpoint. Checkpoints from one run share this value.
    public let trainingRunID: UUID
    /// The kind of model, as a name the caller defines. It isn't checked against a known list.
    public var modelType: String
    /// The caller's version label. No version format is assumed.
    public var versionTag: String
    /// The caller's key for locating the stored checkpoint. It isn't resolved or checked for existence.
    public var storageKey: String
    /// The checkpoint's size in bytes, or `nil` if it isn't known.
    public var sizeBytes: Int?
    /// Numeric evaluation metrics, keyed by metric name, or `nil` if none were recorded.
    ///
    /// The caller defines the names and units. An empty dictionary is distinct from `nil` and encodes as `{}`.
    /// `JSONEncoder` throws on infinite and not-a-number values unless you set its
    /// `nonConformingFloatEncodingStrategy`.
    public var evalMetrics: [String: Double]?
    /// Where the checkpoint is in its lifecycle. Changing it doesn't update ``promotedDate``.
    public var status: CheckpointStatus
    /// When the checkpoint was promoted, or `nil` if no promotion time is recorded. The caller sets it.
    public var promotedDate: Date?
    /// When the checkpoint was created, as recorded by the caller.
    public var createdDate: Date

    /// Creates a checkpoint record.
    ///
    /// The defaults suit a new record. Each call that omits `id`, `trainingRunID` or `createdDate` gets a new random
    /// identifier or the current time, so pass all three when you rebuild an existing record or need a fixed value.
    ///
    /// - Parameters:
    ///   - id: The checkpoint's identifier. Defaults to a new random UUID.
    ///   - trainingRunID: The run that produced the checkpoint. The default is a new random UUID, which links to no
    ///     existing run, so pass the run's identifier when there is one.
    ///   - modelType: The kind of model. Defaults to `"whisper"`; pass a value for any other model.
    ///   - versionTag: The version label. Defaults to an empty string.
    ///   - storageKey: The key for locating the stored checkpoint. Defaults to an empty string.
    ///   - sizeBytes: The size in bytes. Defaults to `nil`, meaning unknown.
    ///   - evalMetrics: Evaluation metrics by name. Defaults to `nil`, meaning none were recorded.
    ///   - status: The lifecycle status. Defaults to ``CheckpointStatus/candidate``.
    ///   - promotedDate: The promotion time. Defaults to `nil`, whatever `status` is.
    ///   - createdDate: The creation time. Defaults to the time of the call.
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
