# FormattingKit

Formatting helpers for Swift apps. Each one is a static function on a caseless enum, so there is no formatter
object to create or keep, and the same value is formatted the same way on every screen.

- **`ByteFormatting`** turns a byte count into a file size such as "5 MB".
- **`DateFormatting`** formats times, timestamps, relative times and ages, and parses ISO 8601 with or without
  fractional seconds.
- **`DurationFormatting`** formats seconds as a clock ("1:05"), a timecode, prose, milliseconds or time remaining.
  Infinite and not-a-number inputs give a zero duration instead of trapping.
- **`MetricFormatting`** formats a word error rate and a latency in milliseconds.
- **`ResolutionFormatting`** names a video resolution from its height, or its width and height.
- **`Set.toggleMembership(_:)`** inserts an element that is absent and removes one that is present.
- **`ModelCheckpoint`** and **`CheckpointStatus`** are a `Codable` record of a saved model checkpoint and its
  lifecycle status, with snake_case JSON keys.

## Requirements

- Swift 6.3+ (Swift 6 language mode)
- macOS 15+, iOS 18+, visionOS 2+, tvOS 18+, watchOS 11+

## Installation

```swift
dependencies: [
    .package(url: "https://github.com/ajmcclary/FormattingKit.git", from: "1.0.0"),
],
targets: [
    .target(
        name: "MyFeature",
        dependencies: [
            .product(name: "FormattingKit", package: "FormattingKit"),
        ]
    ),
]
```

## Usage

```swift
import FormattingKit

DurationFormatting.format(65)                    // "1:05"
ByteFormatting.formatByteCount(5_000_000)        // "5 MB"

var selected: Set<Int> = [1, 2, 3]
selected.toggleMembership(4)                     // inserts 4
selected.toggleMembership(2)                     // removes 2
```

## Testing

```bash
swift test
```

## License

MIT. See [LICENSE](LICENSE).
