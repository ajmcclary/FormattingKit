import FormattingKit
import Foundation
import Testing

@Suite("CheckpointStatus")
struct CheckpointStatusTests {
    @Test("all cases have non-empty displayName")
    func allCasesHaveDisplayName() {
        for status in CheckpointStatus.allCases {
            #expect(!status.displayName.isEmpty)
        }
    }

    @Test("round-trips through JSON encoding")
    func jsonRoundTrip() throws {
        for status in CheckpointStatus.allCases {
            let data = try JSONEncoder().encode(status)
            let decoded = try JSONDecoder().decode(CheckpointStatus.self, from: data)
            #expect(decoded == status)
        }
    }

    @Test("rawValue matches expected strings")
    func rawValues() {
        #expect(CheckpointStatus.candidate.rawValue == "candidate")
        #expect(CheckpointStatus.promoted.rawValue == "promoted")
        #expect(CheckpointStatus.archived.rawValue == "archived")
        #expect(CheckpointStatus.rejected.rawValue == "rejected")
    }
}

// MARK: - ModelCheckpointJSONTests

@Suite("ModelCheckpoint JSON")
struct ModelCheckpointJSONTests {
    /// The JSON shown in the README, on one line with sorted keys.
    private static let minimalJSON = """
    {"created_at":"2023-11-14T22:13:20Z",\
    "id":"11111111-2222-3333-4444-555555555555",\
    "model_type":"whisper",\
    "status":"candidate",\
    "storage_key":"example-checkpoint",\
    "training_run_id":"AAAAAAAA-BBBB-CCCC-DDDD-EEEEEEEEEEEE",\
    "version_tag":"v1"}
    """

    private func makeCheckpoint() throws -> ModelCheckpoint {
        let id = try #require(UUID(uuidString: "11111111-2222-3333-4444-555555555555"))
        let trainingRunID = try #require(UUID(uuidString: "AAAAAAAA-BBBB-CCCC-DDDD-EEEEEEEEEEEE"))
        return ModelCheckpoint(
            id: id,
            trainingRunID: trainingRunID,
            versionTag: "v1",
            storageKey: "example-checkpoint",
            createdDate: Date(timeIntervalSince1970: 1_700_000_000)
        )
    }

    private func makeEncoder() -> JSONEncoder {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        encoder.outputFormatting = .sortedKeys
        return encoder
    }

    private func makeDecoder() -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }

    @Test("README example: nil optionals are omitted and the value round-trips")
    func minimalRoundTrip() throws {
        let checkpoint = try makeCheckpoint()
        let data = try makeEncoder().encode(checkpoint)
        #expect(String(bytes: data, encoding: .utf8) == Self.minimalJSON)

        let decoded = try makeDecoder().decode(ModelCheckpoint.self, from: data)
        #expect(decoded == checkpoint)
    }

    @Test("optional fields use their snake_case keys and round-trip")
    func optionalFieldsRoundTrip() throws {
        var checkpoint = try makeCheckpoint()
        checkpoint.sizeBytes = 5_000_000
        checkpoint.evalMetrics = ["wordErrorRate": 0.25]
        checkpoint.status = .promoted
        checkpoint.promotedDate = Date(timeIntervalSince1970: 1_700_000_060)

        let data = try makeEncoder().encode(checkpoint)
        let json = try JSONSerialization.jsonObject(with: data)
        let object = try #require(json as? [String: Any])
        #expect(object["size_bytes"] as? Int == 5_000_000)
        #expect(object["eval_metrics"] as? [String: Double] == ["wordErrorRate": 0.25])
        #expect(object["status"] as? String == "promoted")
        #expect(object["promoted_at"] as? String == "2023-11-14T22:14:20Z")

        let decoded = try makeDecoder().decode(ModelCheckpoint.self, from: data)
        #expect(decoded == checkpoint)
    }

    @Test(
        "a missing required key throws instead of using the initializer default",
        arguments: [
            "id", "training_run_id", "model_type", "version_tag", "storage_key", "status", "created_at",
        ]
    )
    func missingRequiredKey(key: String) throws {
        let json = try JSONSerialization.jsonObject(with: Data(Self.minimalJSON.utf8))
        var object = try #require(json as? [String: Any])
        object[key] = nil
        let data = try JSONSerialization.data(withJSONObject: object)

        let error = try #require(throws: DecodingError.self) {
            try makeDecoder().decode(ModelCheckpoint.self, from: data)
        }
        guard case let .keyNotFound(missingKey, _) = error else {
            Issue.record("Expected keyNotFound, got \(error)")
            return
        }
        #expect(missingKey.stringValue == key)
    }

    @Test("an unknown status throws at the status key", arguments: ["retired", "Candidate"])
    func unknownStatus(status: String) throws {
        let json = Self.minimalJSON.replacingOccurrences(of: "\"candidate\"", with: "\"\(status)\"")
        let error = try #require(throws: DecodingError.self) {
            try makeDecoder().decode(ModelCheckpoint.self, from: Data(json.utf8))
        }
        guard case let .dataCorrupted(context) = error else {
            Issue.record("Expected dataCorrupted, got \(error)")
            return
        }
        #expect(context.codingPath.map(\.stringValue) == ["status"])
    }
}
