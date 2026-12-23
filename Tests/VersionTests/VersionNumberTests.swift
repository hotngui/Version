// -----------------------------------------------------------------------------
// Created by Joey Jarosz on 12/23/26.
// Copyright (c) 2026 hot-n-GUI, LLC. All rights reserved.
//
// LinkedIn: https://www.linkedin.com/in/joeyjarosz/
// Website: https://www.hotngui.com
// Github: https://github.com/hotngui
// YouTube 1: https://www.youtube.com/@GeorgeKnowsCode
// YouTube 2: https://www.youtube.com/@GamblingGeorgeRose
// -----------------------------------------------------------------------------

import Testing
import Version

struct VersionNumberTests {
    @Test func unnamedNumbers() {
        let version = Version(3, 1, 4)

        #expect(version.major == "3")
        #expect(version.minor == "1")
        #expect(version.patch == "4")
        #expect(version.preRelease == nil)
        #expect(version.build == nil)
        #expect(version.description == "3.1.4")
    }

    @Test func namedNumbers() {
        let version = Version(major: 3, minor: 1, patch: 4)

        #expect(version.major == "3")
        #expect(version.minor == "1")
        #expect(version.patch == "4")
        #expect(version.preRelease == nil)
        #expect(version.build == nil)
        #expect(version.description == "3.1.4")
    }

    @Test func missingNumbersBecomeZero() {
        #expect(Version(3).description == "3.0.0")
        #expect(Version(3, 1).description == "3.1.0")
        #expect(Version(major: 3).description == "3.0.0")
        #expect(Version(major: 3, minor: 1).description == "3.1.0")
    }

    @Test func largestNumber() {
        #expect(Version(.max).major == String(UInt.max))
    }
}
