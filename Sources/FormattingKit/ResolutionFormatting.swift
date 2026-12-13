import Foundation

/// Maps pixel dimensions to human-readable resolution labels.
///
/// Standard resolutions (4K, 1440p, 1080p, 720p, 480p) are identified by
/// pixel height. Sub-480 content falls back to raw height or `WxH` format
/// depending on whether width is provided.
public nonisolated enum ResolutionFormatting: Sendable {
    /// Returns a human-readable resolution label for the given pixel height.
    ///
    /// Examples: `2160 → "4K"`, `1080 → "1080p"`, `360 → "360p"`.
    /// Zero or negative heights return an empty string.
    ///
    /// - Parameter height: The pixel height of the content.
    /// - Returns: A resolution label such as `"4K"` or `"1080p"`, or `""` for invalid heights.
    public static func label(height: Int) -> String {
        switch height {
        case 2160...: "4K"
        case 1440 ..< 2160: "1440p"
        case 1080 ..< 1440: "1080p"
        case 720 ..< 1080: "720p"
        case 480 ..< 720: "480p"
        case 1...: "\(height)p"
        default: ""
        }
    }

    /// Returns a resolution label, using pixel dimensions for sub-480p content.
    ///
    /// Standard resolutions (480p and above) return the same labels as ``label(height:)``.
    /// Sub-480 content returns a `"WxH"` string (e.g., `"320x240"`).
    /// Zero or negative heights return an empty string.
    ///
    /// - Parameters:
    ///   - width: The pixel width of the content.
    ///   - height: The pixel height of the content.
    /// - Returns: A resolution label such as `"4K"`, `"1080p"`, or `"320x240"`.
    public static func label(width: Int, height: Int) -> String {
        switch height {
        case 2160...: "4K"
        case 1440 ..< 2160: "1440p"
        case 1080 ..< 1440: "1080p"
        case 720 ..< 1080: "720p"
        case 480 ..< 720: "480p"
        case 1...: "\(width)x\(height)"
        default: ""
        }
    }
}
