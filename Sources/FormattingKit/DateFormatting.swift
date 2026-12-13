import Foundation

// MARK: - DateFormatting

/// Centralized date formatters for the application.
/// Uses value-type `Date.FormatStyle` and `Date.ISO8601FormatStyle` for
/// concurrency safety — no shared mutable state across isolation domains.
public nonisolated enum DateFormatting: Sendable {
    // MARK: - Formatting Functions

    /// Formats a date as time only: `"HH:mm:ss"`.
    ///
    /// - Parameter date: The date to format.
    /// - Returns: A 24-hour time string such as `"14:30:00"`.
    public static func formatTimeOnly(_ date: Date) -> String {
        date.formatted(
            .dateTime
                .hour(.twoDigits(amPM: .omitted))
                .minute(.twoDigits)
                .second(.twoDigits)
        )
    }

    /// Formats a date as time with milliseconds: `"HH:mm:ss.SSS"`.
    ///
    /// Uses a per-call `DateFormatter` because `Date.FormatStyle` does not expose sub-second precision.
    ///
    /// - Parameter date: The date to format.
    /// - Returns: A time string with milliseconds such as `"14:30:00.123"`.
    public static func formatTimeWithMillis(_ date: Date) -> String {
        // Date.FormatStyle doesn't expose sub-second precision — use per-call DateFormatter
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm:ss.SSS"
        return formatter.string(from: date)
    }

    /// Formats a date as short date with standard time.
    ///
    /// - Parameter date: The date to format.
    /// - Returns: A short date/time string such as `"3/23/26, 2:30:00 PM"`.
    public static func formatShortDateTime(_ date: Date) -> String {
        date.formatted(date: .numeric, time: .standard)
    }

    /// Formats a date as medium date with short time: `"Jan 1, 2024 at 10:30 AM"`.
    ///
    /// - Parameter date: The date to format.
    /// - Returns: An abbreviated date/time string such as `"Mar 23, 2026 at 2:30 PM"`.
    public static func formatMediumDateTime(_ date: Date) -> String {
        date.formatted(date: .abbreviated, time: .shortened)
    }

    /// Formats a date as full timestamp: `"yyyy-MM-dd HH:mm:ss.SSS"`.
    ///
    /// Uses a per-call `DateFormatter` for sub-second precision.
    ///
    /// - Parameter date: The date to format.
    /// - Returns: A full timestamp string such as `"2026-03-23 14:30:00.123"`.
    public static func formatFullTimestamp(_ date: Date) -> String {
        // Sub-second precision requires per-call DateFormatter
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss.SSS"
        return formatter.string(from: date)
    }

    /// Formats a date for use in filenames: `"yyyy-MM-dd_HHmmss"`.
    ///
    /// Produces a filesystem-safe string with no colons or spaces.
    ///
    /// - Parameter date: The date to format.
    /// - Returns: A filename-safe timestamp such as `"2026-03-23_143000"`.
    public static func formatFileTimestamp(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd_HHmmss"
        return formatter.string(from: date)
    }

    // MARK: - ISO8601 Formatting

    /// Formats a date as ISO 8601 with fractional seconds.
    ///
    /// - Parameter date: The date to format.
    /// - Returns: An ISO 8601 string such as `"2026-03-23T14:30:00.123Z"`.
    public static func formatISO8601Fractional(_ date: Date) -> String {
        date.formatted(
            .iso8601
                .year()
                .month()
                .day()
                .dateSeparator(.dash)
                .time(includingFractionalSeconds: true)
                .timeSeparator(.colon)
                .timeZone(separator: .omitted)
        )
    }

    // MARK: - Duration Formatting

    private static let minute: TimeInterval = 60
    private static let hour: TimeInterval = 3600
    private static let day: TimeInterval = 86400

    /// Compact duration string: "5s", "5m", "2h", "3d"
    ///
    /// Non-finite or negative values return `"0s"`.
    ///
    /// - Parameter interval: The duration in seconds.
    /// - Returns: A compact string such as `"5m"` or `"2h"`.
    public static func formatCompactDuration(_ interval: TimeInterval) -> String {
        guard interval.isFinite, interval >= 0 else {
            return "0s"
        }
        if interval < minute {
            return "\(Int(interval))s"
        } else if interval < hour {
            return "\(Int(interval / minute))m"
        } else if interval < day {
            return "\(Int(interval / hour))h"
        } else {
            return "\(Int(interval / day))d"
        }
    }

    /// Detailed duration string: "5m 30s", "2h 15m", "3d 2h"
    ///
    /// Non-finite or negative values return `"0s"`.
    ///
    /// - Parameter interval: The duration in seconds.
    /// - Returns: A detailed string such as `"5m 30s"` or `"2h 15m"`.
    public static func formatDetailedDuration(_ interval: TimeInterval) -> String {
        guard interval.isFinite, interval >= 0 else {
            return "0s"
        }
        if interval < minute {
            return "\(Int(interval))s"
        } else if interval < hour {
            let mins = Int(interval / minute)
            let secs = Int(interval.truncatingRemainder(dividingBy: minute))
            return "\(mins)m \(secs)s"
        } else if interval < day {
            let hours = Int(interval / hour)
            let mins = Int((interval.truncatingRemainder(dividingBy: hour)) / minute)
            return "\(hours)h \(mins)m"
        } else {
            let days = Int(interval / day)
            let hours = Int((interval.truncatingRemainder(dividingBy: day)) / hour)
            return "\(days)d \(hours)h"
        }
    }

    /// Relative time string: "Just now", "5m ago", "2h ago", "3d ago"
    ///
    /// Future dates (negative interval) return `"Just now"`.
    ///
    /// - Parameter date: The reference date to measure elapsed time from.
    /// - Returns: A relative time string such as `"5m ago"` or `"Just now"`.
    public static func formatRelativeTime(since date: Date) -> String {
        let interval = -date.timeIntervalSinceNow
        guard interval >= 0 else {
            return "Just now"
        }
        if interval < minute {
            return "Just now"
        } else if interval < hour {
            return "\(Int(interval / minute))m ago"
        } else if interval < day {
            return "\(Int(interval / hour))h ago"
        } else {
            return "\(Int(interval / day))d ago"
        }
    }

    /// Resource age string: "Just created", "5m", "2h", "3d"
    ///
    /// Future dates (negative interval) return `"Just created"`.
    ///
    /// - Parameter date: The reference date to measure age from.
    /// - Returns: An age string such as `"5m"` or `"Just created"`.
    public static func formatAge(since date: Date) -> String {
        let interval = -date.timeIntervalSinceNow
        guard interval >= 0 else {
            return "Just created"
        }
        if interval < minute {
            return "Just created"
        } else if interval < hour {
            return "\(Int(interval / minute))m"
        } else if interval < day {
            return "\(Int(interval / hour))h"
        } else {
            return "\(Int(interval / day))d"
        }
    }

    // MARK: - ISO8601/RFC3339 Timestamp Parsing

    /// Parses an ISO 8601 / RFC 3339 timestamp string, trying multiple formats in order.
    ///
    /// The parser attempts these formats in sequence:
    /// 1. ISO 8601 with fractional seconds (e.g., `"2024-01-15T10:30:00.123Z"`)
    /// 2. ISO 8601 standard (e.g., `"2024-01-15T10:30:00Z"`)
    /// 3. RFC 3339 with milliseconds and timezone offset
    /// 4. RFC 3339 with microseconds and timezone offset
    /// 5. RFC 3339 without fractional seconds
    ///
    /// Returns `nil` if none of the formats match, including for empty strings.
    ///
    /// - Parameter dateString: The timestamp string to parse.
    /// - Returns: The parsed `Date`, or `nil` if the string does not match any supported format.
    public static func parseISO8601Flexible(_ dateString: String) -> Date? {
        // Try ISO8601 with fractional seconds first (most common)
        if let date = try? Date.ISO8601FormatStyle(includingFractionalSeconds: true)
            .parse(dateString)
        {
            return date
        }

        // Try standard ISO8601
        if let date = try? Date.ISO8601FormatStyle(includingFractionalSeconds: false)
            .parse(dateString)
        {
            return date
        }

        // RFC3339 with fractional seconds fallback
        let rfc3339Fractional = DateFormatter()
        rfc3339Fractional.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
        rfc3339Fractional.locale = Locale(identifier: "en_US_POSIX")
        if let date = rfc3339Fractional.date(from: dateString) {
            return date
        }

        // RFC3339 with microsecond precision
        let rfc3339Micro = DateFormatter()
        rfc3339Micro.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSSZ"
        rfc3339Micro.locale = Locale(identifier: "en_US_POSIX")
        if let date = rfc3339Micro.date(from: dateString) {
            return date
        }

        // RFC3339 without fractional seconds fallback
        let rfc3339 = DateFormatter()
        rfc3339.dateFormat = "yyyy-MM-dd'T'HH:mm:ssZ"
        rfc3339.locale = Locale(identifier: "en_US_POSIX")
        if let date = rfc3339.date(from: dateString) {
            return date
        }

        return nil
    }
}
