import Foundation

/// A utility for formatting byte counts into human-readable file size strings.
///
/// Wraps Foundation's `ByteCountFormatter` with the `.file` count style
/// to produce strings like `"1.2 MB"` or `"500 KB"`.
public nonisolated enum ByteFormatting: Sendable {
    /// Formats a byte count as a human-readable file size string.
    ///
    /// Uses Foundation's `ByteCountFormatter` with `.file` count style.
    /// Zero or negative values return `"0 KB"`.
    ///
    /// - Parameter bytes: The number of bytes to format.
    /// - Returns: A file size string such as `"1.2 MB"` or `"500 KB"`.
    public static func formatByteCount(_ bytes: Int) -> String {
        guard bytes > 0 else {
            return "0 KB"
        }
        let formatter = ByteCountFormatter()
        formatter.countStyle = .file
        return formatter.string(fromByteCount: Int64(bytes))
    }

    /// Formats a byte count (Int64) as a human-readable file size string.
    ///
    /// Uses Foundation's `ByteCountFormatter` with `.file` count style.
    /// Zero or negative values return `"0 KB"`.
    ///
    /// - Parameters:
    ///   - bytes: The number of bytes to format.
    ///   - allowedUnits: Optional units to constrain output (e.g., `.useGB`).
    /// - Returns: A file size string such as `"1.2 MB"` or `"500 KB"`.
    public static func formatByteCount(_ bytes: Int64, allowedUnits: ByteCountFormatter.Units? = nil) -> String {
        guard bytes > 0 else {
            return "0 KB"
        }
        let formatter = ByteCountFormatter()
        formatter.countStyle = .file
        if let allowedUnits {
            formatter.allowedUnits = allowedUnits
        }
        return formatter.string(fromByteCount: bytes)
    }
}
