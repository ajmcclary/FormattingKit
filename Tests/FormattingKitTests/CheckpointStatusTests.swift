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
