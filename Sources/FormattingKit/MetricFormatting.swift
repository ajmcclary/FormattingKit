import Foundation

/// Shared formatting for ML evaluation metrics.
///
/// Provides consistent display of Word Error Rate and latency values
/// across client applications.
public nonisolated enum MetricFormatting: Sendable {
    /// Formats WER (Word Error Rate) as a percentage string.
    ///
    /// Input is a raw ratio (e.g., `0.082` for 8.2%). The result is
    /// formatted to two decimal places with a `%` suffix.
    ///
    /// - Parameter value: The WER as a decimal ratio (e.g., `0.082`).
    /// - Returns: A percentage string such as `"8.20%"`.
    public static func formatWER(_ value: Double) -> String {
        String(format: "%.2f%%", value * 100)
    }

    /// Formats a latency value in milliseconds.
    ///
    /// The value is rounded to the nearest integer and suffixed with `" ms"`.
    ///
    /// - Parameter value: The latency in milliseconds.
    /// - Returns: A latency string such as `"245 ms"`.
    public static func formatLatencyMs(_ value: Double) -> String {
        String(format: "%.0f ms", value)
    }
}
