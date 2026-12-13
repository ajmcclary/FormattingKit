@testable import FormattingKit
import Foundation
import Testing

@Suite("DateFormatting+Extensions")
struct DateFormattingExtensionsTests {
    @Test("compactDurationString delegates")
    func compactDuration() {
        let interval: TimeInterval = 300
        #expect(interval.compactDurationString == "5m")
    }

    @Test("compactDurationString — hours")
    func compactDurationHours() {
        let interval: TimeInterval = 7200
        #expect(interval.compactDurationString == "2h")
    }

    @Test("compactDurationString — days")
    func compactDurationDays() {
        let interval: TimeInterval = 259_200
        #expect(interval.compactDurationString == "3d")
    }

    @Test("detailedDurationString delegates")
    func detailedDuration() {
        let interval: TimeInterval = 330
        #expect(interval.detailedDurationString == "5m 30s")
    }

    @Test("detailedDurationString — hours and minutes")
    func detailedDurationHours() {
        let interval: TimeInterval = 8100
        #expect(interval.detailedDurationString == "2h 15m")
    }

    @Test("relativeTimeString delegates")
    func relativeTime() {
        #expect(Date().relativeTimeString == "Just now")
    }

    @Test("ageString delegates")
    func ageString() {
        #expect(Date().ageString == "Just created")
    }

    @Test("ageString — minutes ago")
    func ageStringMinutes() {
        #expect(Date(timeIntervalSinceNow: -300).ageString == "5m")
    }
}
