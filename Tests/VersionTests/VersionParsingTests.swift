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

/// Valid according to the pattern published on semver.org.
private let validExamples = [
    "0.0.4", "1.2.3", "10.20.30", "1.1.2-prerelease+meta", "1.1.2+meta", "1.1.2+meta-valid", "1.0.0-alpha",
    "1.0.0-alpha.beta.1", "1.0.0-alpha0.valid", "1.0.0-alpha.0valid", "1.0.0-alpha-a.b-c-somethinglong+build.1-aef.1-its-okay",
    "1.0.0-rc.1+build.1", "10.2.3-DEV-SNAPSHOT", "1.2.3-SNAPSHOT-123", "2.0.0+build.1848", "2.0.1-alpha.1227",
    "1.0.0-alpha+beta", "1.2.3----RC-SNAPSHOT.12.9.1--.12+788", "1.2.3----R-S.12.9.1--.12+meta",
    "1.0.0+0.build.1-rc.10000aaa-kk-0.1", "99999999999999999999999.999999999999999999.99999999999999999", "1.0.0-0A.is.legal",
    "1.0.0-0", "1.0.0-0a", "1.0.0+001"
]

/// Invalid according to the same pattern. Versions that only miss a number, such as `1.2`, aren't listed, because `Version` accepts
/// those on purpose.
private let invalidExamples = [
    "1.2.3-0123", "1.2.3-0123.0123", "1.0.0-00", "1.1.2+.123", "+invalid", "-invalid", "-invalid+invalid", "alpha",
    "alpha.beta.1", "alpha_beta", "alpha.", "1.0.0-alpha_beta", "1.0.0-alpha..", "1.0.0-alpha..1", "01.1.1", "1.01.1", "1.1.01",
    "1.2.3.4", "1.2.3.DEV", "-1.0.3-gamma+b7718", "+justmeta", "9.8.7+meta+meta", "9.8.7-whatever+meta+meta", "1..3", "1.", ".1",
    "1.0.0-", "1.0.0+", "1.0.0-+5"
]

struct VersionParsingTests {
    @Test func readsEveryPart() throws {
        let version = try #require(Version("3.1.4-beta.2+exp.sha.5114f85"))

        #expect(version.major == "3")
        #expect(version.minor == "1")
        #expect(version.patch == "4")
        #expect(version.preRelease == "beta.2")
        #expect(version.build == "exp.sha.5114f85")
        #expect(version.description == "3.1.4-beta.2+exp.sha.5114f85")
    }

    @Test(arguments: [
        ("3", "3.0.0"), ("0", "0.0.0"), ("3.1", "3.1.0"), ("3.1-beta.2", "3.1.0-beta.2"), ("3.1+5", "3.1.0+5"),
        ("1.2-RC-SNAPSHOT", "1.2.0-RC-SNAPSHOT")
    ])
    func fillsInMissingNumbers(input: String, expected: String) {
        #expect(Version(input)?.description == expected)
    }

    @Test func laterHyphensBelongToTheirPart() throws {
        let hyphenFirst = try #require(Version("1.0.0--1"))
        #expect(hyphenFirst.preRelease == "-1")
        #expect(hyphenFirst.build == nil)

        let hyphenInBuild = try #require(Version("1.0.0+a-b"))
        #expect(hyphenInBuild.preRelease == nil)
        #expect(hyphenInBuild.build == "a-b")

        let hyphenInBoth = try #require(Version("1.0.0-a-b+c-d"))
        #expect(hyphenInBoth.preRelease == "a-b")
        #expect(hyphenInBoth.build == "c-d")
    }

    @Test(arguments: validExamples)
    func acceptsValidVersions(input: String) {
        #expect(Version(input)?.description == input)
    }

    @Test(arguments: invalidExamples)
    func rejectsInvalidVersions(input: String) {
        #expect(Version(input)?.description == nil)
    }

    @Test(arguments: ["1.01", "3.01", "3.1.01", "03"])
    func rejectsLeadingZeros(input: String) {
        #expect(Version(input)?.description == nil)
    }

    @Test(arguments: ["", " ", " 1.2.3", "1.2.3 ", "1.2.3\n", "1.2.3\r\n", "1. 2.3", "v1.2.3", "V1.2.3"])
    func rejectsSpacesAndPrefixes(input: String) {
        #expect(Version(input)?.description == nil)
    }

    @Test(arguments: ["\u{0663}.1.0", "\u{FF13}.1.0", "1\u{301}.0.0", "1.0.0-a\u{301}", "1.0.0-\u{E9}", "1.0.0+\u{0663}"])
    func rejectsNonASCIILookalikes(input: String) {
        #expect(Version(input)?.description == nil)
    }
}
