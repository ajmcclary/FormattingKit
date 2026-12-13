import Foundation

/// A collection of static methods for formatting time durations into human-readable strings.
///
/// `DurationFormatting` supports multiple output styles: compact playback time,
/// frame-precision timecode, millisecond precision, prose-style summaries, and more.
/// All methods handle edge cases (negative, infinite, NaN) by returning a sensible zero value.
public nonisolated enum DurationFormatting: Sendable {
    /// Formats a duration as compact playback time.
    ///
    /// Returns `"H:MM:SS"` when the duration is one hour or more, or `"M:SS"` otherwise.
    ///
    /// - Parameter seconds: The duration in seconds. Non-finite or negative values return `"0:00"`.
    /// - Returns: A compact time string such as `"1:23:45"` or `"5:03"`.
    public static func format(_ seconds: Double) -> String {
        guard seconds >= 0, seconds < Double(Int.max) else {
            return "0:00"
        }
        let totalSeconds = Int(seconds)
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        let secs = totalSeconds % 60
        if hours > 0 {
            return String(format: "%d:%02d:%02d", hours, minutes, secs)
        }
        return String(format: "%d:%02d", minutes, secs)
    }

    /// Formats a duration as frame-precision timecode.
    ///
    /// Produces `"HH:MM:SS.FF"` where `FF` is the frame number within the current second,
    /// computed from the fractional part of `seconds` and the given `frameRate`.
    ///
    /// - Parameters:
    ///   - seconds: The duration in seconds. Non-finite or negative values return `"00:00:00.00"`.
    ///   - frameRate: The frame rate used to compute the frame component. Defaults to `24.0`.
    /// - Returns: A timecode string such as `"01:23:45.12"`.
    public static func formatTimecode(_ seconds: Double, frameRate: Double = 24.0) -> String {
        guard seconds >= 0, seconds < Double(Int.max), frameRate > 0, frameRate <= Double(Int32.max) else {
            return "00:00:00.00"
        }
        let totalSeconds = Int(seconds)
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        let secs = totalSeconds % 60
        let frames = Int((seconds - Double(totalSeconds)) * frameRate)
        return String(format: "%02d:%02d:%02d.%02d", hours, minutes, secs, frames)
    }

    /// Formats a duration with sub-second (millisecond) precision.
    ///
    /// Produces `"HH:MM:SS.mmm"` where `mmm` is the millisecond component.
    ///
    /// - Parameter seconds: The duration in seconds. Non-finite or negative values return `"00:00:00.000"`.
    /// - Returns: A time string such as `"01:12:45.380"`.
    public static func formatMilliseconds(_ seconds: Double) -> String {
        guard seconds >= 0, seconds < Double(Int.max) else {
            return "00:00:00.000"
        }
        let totalSeconds = Int(seconds)
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        let secs = totalSeconds % 60
        let millis = Int((seconds - Double(totalSeconds)) * 1000)
        return String(format: "%02d:%02d:%02d.%03d", hours, minutes, secs, millis)
    }

    /// Formats a duration as prose-style text.
    ///
    /// Returns `"Xh Ym"` for durations of one hour or more, or `"Ym"` otherwise.
    ///
    /// - Parameter seconds: The duration in seconds. Non-finite or negative values return `"0m"`.
    /// - Returns: A prose string such as `"1h 23m"` or `"5m"`.
    public static func formatProse(_ seconds: Double) -> String {
        guard seconds >= 0, seconds < Double(Int.max) else {
            return "0m"
        }
        let totalSeconds = Int(seconds)
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        if hours > 0 {
            return "\(hours)h \(minutes)m"
        }
        return "\(minutes)m"
    }

    /// Estimates the remaining time and formats it as prose with a trailing "left" suffix.
    ///
    /// Returns `nil` when `progress` or `total` are zero or negative (no valid estimate).
    /// The minimum displayed value is `"1m left"`.
    ///
    /// - Parameters:
    ///   - total: The total duration in seconds.
    ///   - progress: A value between `0` and `1` representing completion fraction.
    /// - Returns: A string such as `"1h 23m left"` or `"5m left"`, or `nil` if progress is invalid.
    public static func formatRemaining(total: Double, progress: Double) -> String? {
        guard progress > 0, progress <= 1, total > 0,
              let remaining = Int(exactly: (total * (1.0 - progress)).rounded())
        else {
            return nil
        }
        if remaining >= 3600 {
            let hours = remaining / 3600
            let minutes = (remaining % 3600) / 60
            return "\(hours)h \(minutes)m left"
        }
        let minutes = max(1, remaining / 60)
        return "\(minutes)m left"
    }

    /// Formats a duration as verbose hours-minutes-seconds text.
    ///
    /// Returns `"Xh YYm ZZs"` for durations of one hour or more, or `"Ym ZZs"` otherwise.
    /// Minutes and seconds are zero-padded to two digits when hours are present.
    ///
    /// - Parameter seconds: The duration in seconds. Non-finite or non-positive values return `"0m 00s"`.
    /// - Returns: A verbose string such as `"1h 02m 03s"` or `"5m 03s"`.
    public static func formatVerboseHMS(_ seconds: Double) -> String {
        guard seconds > 0, seconds < Double(Int.max) else {
            return "0m 00s"
        }
        let total = Int(seconds)
        let h = total / 3600, m = (total % 3600) / 60, s = total % 60
        if h > 0 {
            return String(format: "%dh %02dm %02ds", h, m, s)
        }
        return String(format: "%dm %02ds", m, s)
    }

    /// Formats a duration with adaptive precision for tracing UIs.
    ///
    /// - `< 1 ms` → microseconds (e.g., `"450µs"`)
    /// - `< 1 s`  → milliseconds (e.g., `"12.3ms"`)
    /// - `≥ 1 s`  → seconds (e.g., `"1.25s"`)
    ///
    /// - Parameter interval: The duration in seconds.
    /// - Returns: A precision-formatted string such as `"450µs"`, `"12.3ms"`, or `"1.25s"`.
    public static func formatTracingPrecision(_ interval: TimeInterval) -> String {
        if interval < 0.001 {
            String(format: "%.0fµs", interval * 1_000_000)
        } else if interval < 1 {
            String(format: "%.1fms", interval * 1000)
        } else {
            String(format: "%.2fs", interval)
        }
    }

    /// Formats a frame index as a comma-separated decimal number.
    ///
    /// Uses the locale's decimal grouping (e.g., `63,456` in en-US).
    ///
    /// - Parameter index: The frame index to format.
    /// - Returns: A locale-formatted string such as `"63,456"`.
    public static func formatFrameCount(_ index: Int) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return formatter.string(from: NSNumber(value: index)) ?? "\(index)"
    }
}
