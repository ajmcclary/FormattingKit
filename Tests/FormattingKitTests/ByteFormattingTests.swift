@testable import FormattingKit
import Foundation
import Testing

@Suite("ByteFormatting")
struct ByteFormattingTests {
    @Test("zero bytes")
    func zeroBytes() {
        #expect(ByteFormatting.formatByteCount(0) == "0 KB")
    }

    @Test("negative bytes")
    func negativeBytes() {
        #expect(ByteFormatting.formatByteCount(-100) == "0 KB")
    }

    @Test("kilobytes")
    func kilobytes() {
        let result = ByteFormatting.formatByteCount(1500)
        // ByteCountFormatter uses either "KB" or "kB" depending on OS version
        #expect(result.localizedStandardContains("KB") || result.localizedStandardContains("kB"))
        #expect(!result.contains("MB"))
    }

    @Test("megabytes")
    func megabytes() {
        let result = ByteFormatting.formatByteCount(5_000_000)
        #expect(result.contains("MB"))
    }

    @Test("gigabytes")
    func gigabytes() {
        let result = ByteFormatting.formatByteCount(2_000_000_000)
        #expect(result.contains("GB"))
    }

    @Test("Int64 overload formats correctly")
    func int64Overload() {
        let result = ByteFormatting.formatByteCount(Int64(5_000_000))
        #expect(result.contains("MB"))
    }

    @Test("allowedUnits constrains output")
    func allowedUnits() {
        let result = ByteFormatting.formatByteCount(Int64(5_000_000_000), allowedUnits: [.useGB])
        #expect(result.contains("GB"))
    }
}
