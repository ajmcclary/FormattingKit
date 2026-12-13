@testable import FormattingKit
import Foundation
import Testing

@Suite("MetricFormatting")
struct MetricFormattingTests {
    @Test("formatWER — zero")
    func werZero() {
        #expect(MetricFormatting.formatWER(0) == "0.00%")
    }

    @Test("formatWER — typical value")
    func werTypical() {
        #expect(MetricFormatting.formatWER(0.082) == "8.20%")
    }

    @Test("formatWER — 100%")
    func werFull() {
        #expect(MetricFormatting.formatWER(1.0) == "100.00%")
    }

    @Test("formatWER — negative input")
    func werNegative() {
        #expect(MetricFormatting.formatWER(-0.1) == "-10.00%")
    }

    @Test("formatWER — greater than 1.0")
    func werOverOne() {
        #expect(MetricFormatting.formatWER(1.5) == "150.00%")
    }

    @Test("formatWER — NaN produces NaN string")
    func werNaN() {
        let result = MetricFormatting.formatWER(.nan)
        #expect(result.contains("NaN") || result.contains("nan"))
    }

    @Test("formatWER — infinity produces inf string")
    func werInfinity() {
        let result = MetricFormatting.formatWER(.infinity)
        #expect(result.contains("inf") || result.contains("Inf"))
    }

    @Test("formatLatencyMs — zero")
    func latencyZero() {
        #expect(MetricFormatting.formatLatencyMs(0) == "0 ms")
    }

    @Test("formatLatencyMs — integer-like")
    func latencyInteger() {
        #expect(MetricFormatting.formatLatencyMs(42) == "42 ms")
    }

    @Test("formatLatencyMs — fractional rounds")
    func latencyFractional() {
        #expect(MetricFormatting.formatLatencyMs(42.7) == "43 ms")
    }

    @Test("formatLatencyMs — negative")
    func latencyNegative() {
        #expect(MetricFormatting.formatLatencyMs(-5) == "-5 ms")
    }

    @Test("formatLatencyMs — NaN produces NaN string")
    func latencyNaN() {
        let result = MetricFormatting.formatLatencyMs(.nan)
        #expect(result.contains("NaN") || result.contains("nan"))
    }
}
