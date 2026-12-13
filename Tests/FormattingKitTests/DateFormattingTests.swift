@testable import FormattingKit
import Foundation
import Testing

@Suite("DateFormatting")
struct DateFormattingTests {
    // MARK: - Time/Date Formatting

    @Test("formatTimeOnly — produces HH:mm:ss")
    func formatTimeOnly() {
        let result = DateFormatting.formatTimeOnly(Date())
        // HH:mm:ss pattern — 8 characters with two colons
        #expect(result.count == 8)
        #expect(result.count { $0 == ":" } == 2)
    }

    @Test("formatTimeWithMillis — produces HH:mm:ss.SSS")
    func formatTimeWithMillis() {
        let result = DateFormatting.formatTimeWithMillis(Date())
        // HH:mm:ss.SSS pattern — 12 characters
        #expect(result.count == 12)
        #expect(result.contains("."))
    }

    @Test("formatShortDateTime — contains date and time")
    func formatShortDateTime() {
        let result = DateFormatting.formatShortDateTime(Date())
        // Should contain comma separating date from time
        #expect(result.contains(","))
    }

    @Test("formatMediumDateTime — abbreviated date with time")
    func formatMediumDateTime() {
        let result = DateFormatting.formatMediumDateTime(Date())
        // Should contain "at" separating date and time, e.g. "Mar 23, 2026 at 10:30 AM"
        #expect(result.contains("at"))
    }

    @Test("formatFullTimestamp — produces yyyy-MM-dd HH:mm:ss.SSS")
    func formatFullTimestamp() {
        let result = DateFormatting.formatFullTimestamp(Date())
        // yyyy-MM-dd HH:mm:ss.SSS — 23 characters
        #expect(result.count == 23)
        #expect(result.contains("-"))
        #expect(result.contains("."))
    }

    @Test("formatFileTimestamp — produces filesystem-safe string")
    func formatFileTimestamp() {
        let result = DateFormatting.formatFileTimestamp(Date())
        // yyyy-MM-dd_HHmmss — 17 characters, no colons or spaces
        #expect(result.count == 17)
        #expect(!result.contains(":"))
        #expect(!result.contains(" "))
        #expect(result.contains("_"))
    }

    @Test("formatISO8601Fractional — produces valid ISO8601")
    func formatISO8601Fractional() {
        let date = Date()
        let result = DateFormatting.formatISO8601Fractional(date)
        #expect(result.contains("T"))
        // Should be parseable back
        #expect(DateFormatting.parseISO8601Flexible(result) != nil)
    }

    // MARK: - Compact Duration
    @Test("compact duration — seconds")
    func compactSeconds() {
        #expect(DateFormatting.formatCompactDuration(30) == "30s")
    }

    @Test("compact duration — minutes")
    func compactMinutes() {
        #expect(DateFormatting.formatCompactDuration(300) == "5m")
    }

    @Test("compact duration — hours")
    func compactHours() {
        #expect(DateFormatting.formatCompactDuration(7200) == "2h")
    }

    @Test("compact duration — days")
    func compactDays() {
        #expect(DateFormatting.formatCompactDuration(259_200) == "3d")
    }

    @Test("compact duration — zero")
    func compactZero() {
        #expect(DateFormatting.formatCompactDuration(0) == "0s")
    }

    @Test("compact duration — minute boundary")
    func compactMinuteBoundary() {
        #expect(DateFormatting.formatCompactDuration(59) == "59s")
        #expect(DateFormatting.formatCompactDuration(60) == "1m")
    }

    @Test("compact duration — hour boundary")
    func compactHourBoundary() {
        #expect(DateFormatting.formatCompactDuration(3599) == "59m")
        #expect(DateFormatting.formatCompactDuration(3600) == "1h")
    }

    @Test("compact duration — day boundary")
    func compactDayBoundary() {
        #expect(DateFormatting.formatCompactDuration(86399) == "23h")
        #expect(DateFormatting.formatCompactDuration(86400) == "1d")
    }

    @Test("compact duration — negative returns fallback")
    func compactNegative() {
        #expect(DateFormatting.formatCompactDuration(-100) == "0s")
    }

    @Test("compact duration — NaN returns fallback")
    func compactNaN() {
        #expect(DateFormatting.formatCompactDuration(.nan) == "0s")
    }

    // MARK: - Detailed Duration
    @Test("detailed duration — seconds")
    func detailedSeconds() {
        #expect(DateFormatting.formatDetailedDuration(45) == "45s")
    }

    @Test("detailed duration — minutes and seconds")
    func detailedMinSec() {
        #expect(DateFormatting.formatDetailedDuration(330) == "5m 30s")
    }

    @Test("detailed duration — hours and minutes")
    func detailedHrMin() {
        #expect(DateFormatting.formatDetailedDuration(8100) == "2h 15m")
    }

    @Test("detailed duration — days and hours")
    func detailedDayHr() {
        #expect(DateFormatting.formatDetailedDuration(266_400) == "3d 2h")
    }

    @Test("detailed duration — negative returns fallback")
    func detailedNegative() {
        #expect(DateFormatting.formatDetailedDuration(-100) == "0s")
    }

    @Test("detailed duration — infinity returns fallback")
    func detailedInfinity() {
        #expect(DateFormatting.formatDetailedDuration(.infinity) == "0s")
    }

    // MARK: - Relative Time
    @Test("relative time — just now")
    func relativeJustNow() {
        #expect(DateFormatting.formatRelativeTime(since: Date()) == "Just now")
    }

    @Test("relative time — minutes ago")
    func relativeMinutes() {
        #expect(DateFormatting.formatRelativeTime(since: Date(timeIntervalSinceNow: -300)) == "5m ago")
    }

    @Test("relative time — hours ago")
    func relativeHours() {
        #expect(DateFormatting.formatRelativeTime(since: Date(timeIntervalSinceNow: -7200)) == "2h ago")
    }

    @Test("relative time — days ago")
    func relativeDays() {
        #expect(DateFormatting.formatRelativeTime(since: Date(timeIntervalSinceNow: -259_200)) == "3d ago")
    }

    @Test("relative time — future date returns Just now")
    func relativeFutureDate() {
        #expect(DateFormatting.formatRelativeTime(since: Date(timeIntervalSinceNow: 300)) == "Just now")
    }

    // MARK: - Age Strings
    @Test("age — just created")
    func ageJustCreated() {
        #expect(DateFormatting.formatAge(since: Date()) == "Just created")
    }

    @Test("age — minutes")
    func ageMinutes() {
        #expect(DateFormatting.formatAge(since: Date(timeIntervalSinceNow: -300)) == "5m")
    }

    @Test("age — hours")
    func ageHours() {
        #expect(DateFormatting.formatAge(since: Date(timeIntervalSinceNow: -7200)) == "2h")
    }

    @Test("age — days")
    func ageDays() {
        #expect(DateFormatting.formatAge(since: Date(timeIntervalSinceNow: -259_200)) == "3d")
    }

    @Test("age — future date returns Just created")
    func ageFutureDate() {
        #expect(DateFormatting.formatAge(since: Date(timeIntervalSinceNow: 300)) == "Just created")
    }

    // MARK: - ISO8601 Parsing
    @Test("parse ISO8601 standard")
    func parseISO8601Standard() throws {
        let date = DateFormatting.parseISO8601Flexible("2024-01-15T10:30:00Z")
        #expect(date != nil)
        // Verify the parsed components
        let calendar = Calendar(identifier: .gregorian)
        let components = try calendar.dateComponents(
            in: #require(TimeZone(identifier: "UTC")),
            from: #require(date)
        )
        #expect(components.year == 2024)
        #expect(components.month == 1)
        #expect(components.day == 15)
        #expect(components.hour == 10)
        #expect(components.minute == 30)
    }

    @Test("parse ISO8601 with fractional seconds")
    func parseISO8601Fractional() throws {
        let date = DateFormatting.parseISO8601Flexible("2024-01-15T10:30:00.123Z")
        #expect(date != nil)
        let calendar = Calendar(identifier: .gregorian)
        let components = try calendar.dateComponents(
            in: #require(TimeZone(identifier: "UTC")),
            from: #require(date)
        )
        #expect(components.year == 2024)
        #expect(components.hour == 10)
    }

    @Test("parse RFC3339 with timezone offset")
    func parseRFC3339() {
        #expect(DateFormatting.parseISO8601Flexible("2024-01-15T10:30:00+0000") != nil)
    }

    @Test("parse RFC3339 with microseconds")
    func parseRFC3339Microseconds() {
        #expect(DateFormatting.parseISO8601Flexible("2024-01-15T10:30:00.123456Z") != nil)
    }

    @Test("parse invalid returns nil")
    func parseInvalid() {
        #expect(DateFormatting.parseISO8601Flexible("not-a-date") == nil)
    }

    @Test("parse empty string returns nil")
    func parseEmpty() {
        #expect(DateFormatting.parseISO8601Flexible("") == nil)
    }

    // MARK: - ISO8601 Formatting Round-Trip
    @Test("ISO8601 fractional format round-trips")
    func iso8601RoundTrip() {
        let date = Date()
        let formatted = DateFormatting.formatISO8601Fractional(date)
        let parsed = DateFormatting.parseISO8601Flexible(formatted)
        #expect(parsed != nil)
    }
}
