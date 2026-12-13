import Foundation

// MARK: - TimeInterval Extensions

public nonisolated extension TimeInterval {
    /// Compact duration string for row views: `"5m"`, `"2h"`, `"3d"`.
    ///
    /// Delegates to ``DateFormatting/formatCompactDuration(_:)``.
    ///
    /// - Returns: A compact duration string such as `"5m"` or `"2h"`.
    var compactDurationString: String {
        DateFormatting.formatCompactDuration(self)
    }

    /// Detailed duration string for detail views: `"5m 30s"`, `"2h 15m"`.
    ///
    /// Delegates to ``DateFormatting/formatDetailedDuration(_:)``.
    ///
    /// - Returns: A detailed duration string such as `"5m 30s"` or `"2h 15m"`.
    var detailedDurationString: String {
        DateFormatting.formatDetailedDuration(self)
    }
}

// MARK: - Date Extensions

public nonisolated extension Date {
    /// Relative time string: `"Just now"`, `"5m ago"`, `"2h ago"`.
    ///
    /// Delegates to ``DateFormatting/formatRelativeTime(since:)``.
    ///
    /// - Returns: A relative time string such as `"5m ago"` or `"Just now"`.
    var relativeTimeString: String {
        DateFormatting.formatRelativeTime(since: self)
    }

    /// Age string for resource display: `"Just created"`, `"5m"`, `"2h"`.
    ///
    /// Delegates to ``DateFormatting/formatAge(since:)``.
    ///
    /// - Returns: An age string such as `"5m"` or `"Just created"`.
    var ageString: String {
        DateFormatting.formatAge(since: self)
    }
}
