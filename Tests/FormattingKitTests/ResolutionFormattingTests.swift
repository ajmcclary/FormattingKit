@testable import FormattingKit
import Foundation
import Testing

@Suite("ResolutionFormatting")
struct ResolutionFormattingTests {
    // MARK: - label(height:)

    @Test("4K for 2160 and above")
    func heightOnly4K() {
        #expect(ResolutionFormatting.label(height: 2160) == "4K")
        #expect(ResolutionFormatting.label(height: 4320) == "4K")
    }

    @Test("1440p")
    func heightOnly1440p() {
        #expect(ResolutionFormatting.label(height: 1440) == "1440p")
        #expect(ResolutionFormatting.label(height: 2159) == "1440p")
    }

    @Test("1080p")
    func heightOnly1080p() {
        #expect(ResolutionFormatting.label(height: 1080) == "1080p")
        #expect(ResolutionFormatting.label(height: 1439) == "1080p")
    }

    @Test("720p")
    func heightOnly720p() {
        #expect(ResolutionFormatting.label(height: 720) == "720p")
        #expect(ResolutionFormatting.label(height: 1079) == "720p")
    }

    @Test("480p")
    func heightOnly480p() {
        #expect(ResolutionFormatting.label(height: 480) == "480p")
        #expect(ResolutionFormatting.label(height: 719) == "480p")
    }

    @Test("sub-480 shows raw height with p suffix")
    func heightOnlySub480() {
        #expect(ResolutionFormatting.label(height: 360) == "360p")
        #expect(ResolutionFormatting.label(height: 1) == "1p")
    }

    @Test("zero returns empty string")
    func heightOnlyZero() {
        #expect(ResolutionFormatting.label(height: 0).isEmpty)
    }

    @Test("negative returns empty string")
    func heightOnlyNegative() {
        #expect(ResolutionFormatting.label(height: -100).isEmpty)
    }

    // MARK: - label(width:height:)

    @Test("4K with width+height")
    func widthHeight4K() {
        #expect(ResolutionFormatting.label(width: 3840, height: 2160) == "4K")
    }

    @Test("standard resolutions with width+height")
    func widthHeightStandard() {
        #expect(ResolutionFormatting.label(width: 2560, height: 1440) == "1440p")
        #expect(ResolutionFormatting.label(width: 1920, height: 1080) == "1080p")
        #expect(ResolutionFormatting.label(width: 1280, height: 720) == "720p")
        #expect(ResolutionFormatting.label(width: 854, height: 480) == "480p")
    }

    @Test("sub-480 shows WxH format")
    func widthHeightSub480() {
        #expect(ResolutionFormatting.label(width: 320, height: 240) == "320x240")
        #expect(ResolutionFormatting.label(width: 640, height: 360) == "640x360")
    }

    @Test("zero height with width returns empty string")
    func widthHeightZero() {
        #expect(ResolutionFormatting.label(width: 320, height: 0).isEmpty)
    }

    @Test("negative height with width returns empty string")
    func widthHeightNegative() {
        #expect(ResolutionFormatting.label(width: 320, height: -1).isEmpty)
    }
}
