@testable import FormattingKit
import Foundation
import Testing

@Suite("DurationFormatting")
struct DurationFormattingTests {
    @Test(arguments: [Double.infinity, Double.nan, Double.greatestFiniteMagnitude])
    func outOfRangeInputs(_ input: Double) {
        #expect(DurationFormatting.formatRemaining(total: input, progress: 0.5) == nil)
        #expect(DurationFormatting.formatRemaining(total: 1, progress: input) == nil)
        #expect(DurationFormatting.formatTimecode(1.5, frameRate: input) == "00:00:00.00")
        #expect(DurationFormatting.format(input) == "0:00")
    }

    // MARK: - format()

    @Test("zero seconds")
    func formatZero() {
        #expect(DurationFormatting.format(0) == "0:00")
    }

    @Test("seconds only")
    func formatSecondsOnly() {
        #expect(DurationFormatting.format(45) == "0:45")
    }

    @Test("minutes and seconds")
    func formatMinutesAndSeconds() {
        #expect(DurationFormatting.format(65) == "1:05")
    }

    @Test("hours, minutes, seconds")
    func formatHoursMinutesSeconds() {
        #expect(DurationFormatting.format(3661) == "1:01:01")
    }

    @Test("negative returns fallback")
    func formatNegative() {
        #expect(DurationFormatting.format(-5) == "0:00")
    }

    @Test("infinity returns fallback")
    func formatInfinity() {
        #expect(DurationFormatting.format(.infinity) == "0:00")
    }

    @Test("NaN returns fallback")
    func formatNaN() {
        #expect(DurationFormatting.format(.nan) == "0:00")
    }

    // MARK: - formatTimecode()

    @Test("timecode with default frame rate")
    func timecodeDefault() {
        let result = DurationFormatting.formatTimecode(3661.5)
        #expect(result == "01:01:01.12")
    }

    @Test("timecode zero")
    func timecodeZero() {
        #expect(DurationFormatting.formatTimecode(0) == "00:00:00.00")
    }

    @Test("timecode at 30fps")
    func timecode30fps() {
        let result = DurationFormatting.formatTimecode(1.5, frameRate: 30.0)
        #expect(result == "00:00:01.15")
    }

    @Test("timecode at 60fps")
    func timecode60fps() {
        let result = DurationFormatting.formatTimecode(1.5, frameRate: 60.0)
        #expect(result == "00:00:01.30")
    }

    @Test("timecode negative returns fallback")
    func timecodeNegative() {
        #expect(DurationFormatting.formatTimecode(-1) == "00:00:00.00")
    }

    // MARK: - formatMilliseconds()

    @Test("millisecond precision")
    func milliseconds() {
        let result = DurationFormatting.formatMilliseconds(3661.38)
        #expect(result == "01:01:01.380")
    }

    @Test("milliseconds zero")
    func millisecondsZero() {
        #expect(DurationFormatting.formatMilliseconds(0) == "00:00:00.000")
    }

    @Test("milliseconds negative returns fallback")
    func millisecondsNegative() {
        #expect(DurationFormatting.formatMilliseconds(-1) == "00:00:00.000")
    }

    // MARK: - formatProse()

    @Test("prose with hours")
    func proseHours() {
        #expect(DurationFormatting.formatProse(5580) == "1h 33m")
    }

    @Test("prose minutes only")
    func proseMinutes() {
        #expect(DurationFormatting.formatProse(300) == "5m")
    }

    @Test("prose zero")
    func proseZero() {
        #expect(DurationFormatting.formatProse(0) == "0m")
    }

    @Test("prose negative returns fallback")
    func proseNegative() {
        #expect(DurationFormatting.formatProse(-10) == "0m")
    }

    @Test("prose NaN returns fallback")
    func proseNaN() {
        #expect(DurationFormatting.formatProse(.nan) == "0m")
    }

    // MARK: - formatRemaining()

    @Test("remaining with hours")
    func remainingHours() {
        let result = DurationFormatting.formatRemaining(total: 7200, progress: 0.5)
        #expect(result == "1h 0m left")
    }

    @Test("remaining nil for zero progress")
    func remainingNilZeroProgress() {
        #expect(DurationFormatting.formatRemaining(total: 100, progress: 0) == nil)
    }

    @Test("remaining with minutes only")
    func remainingMinutes() {
        let result = DurationFormatting.formatRemaining(total: 600, progress: 0.5)
        #expect(result == "5m left")
    }

    @Test("remaining nil for negative total")
    func remainingNilNegativeTotal() {
        #expect(DurationFormatting.formatRemaining(total: -100, progress: 0.5) == nil)
    }

    @Test("remaining at full progress returns minimum")
    func remainingFullProgress() {
        let result = DurationFormatting.formatRemaining(total: 600, progress: 1.0)
        #expect(result == "1m left")
    }

    // MARK: - formatVerboseHMS()

    @Test("verbose with hours")
    func verboseHours() {
        #expect(DurationFormatting.formatVerboseHMS(3723) == "1h 02m 03s")
    }

    @Test("verbose minutes only")
    func verboseMinutes() {
        #expect(DurationFormatting.formatVerboseHMS(303) == "5m 03s")
    }

    @Test("verbose zero")
    func verboseZero() {
        #expect(DurationFormatting.formatVerboseHMS(0) == "0m 00s")
    }

    @Test("verbose negative returns fallback")
    func verboseNegative() {
        #expect(DurationFormatting.formatVerboseHMS(-5) == "0m 00s")
    }

    // MARK: - formatFrameCount()

    @Test("frame count with commas")
    func frameCountCommas() {
        #expect(DurationFormatting.formatFrameCount(63456) == "63,456")
    }

    @Test("frame count small")
    func frameCountSmall() {
        #expect(DurationFormatting.formatFrameCount(42) == "42")
    }
}
