@testable import FormattingKit
import Testing

@Suite("Set+ToggleMembership")
struct SetToggleMembershipTests {
    @Test("inserts when absent")
    func insertWhenAbsent() {
        var set: Set = [1, 2, 3]
        set.toggleMembership(4)
        #expect(set.contains(4))
    }

    @Test("removes when present")
    func removeWhenPresent() {
        var set: Set = [1, 2, 3]
        set.toggleMembership(2)
        #expect(!set.contains(2))
    }

    @Test("toggle twice returns to original")
    func toggleTwice() {
        var set: Set = [1, 2, 3]
        set.toggleMembership(4)
        set.toggleMembership(4)
        #expect(set == [1, 2, 3])
    }
}
