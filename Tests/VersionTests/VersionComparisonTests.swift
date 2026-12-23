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

struct VersionComparisonTests {
    @Test func ordersEveryPair() throws {
        let ascending = try [
            "1.0.0-alpha", "1.0.0-alpha.1", "1.0.0-alpha.beta", "1.0.0-beta", "1.0.0-beta.2", "1.0.0-beta.11", "1.0.0-rc.1",
            "1.0.0", "1.0.1", "1.9.0", "1.10.0", "2.0.0-alpha", "2.0.0", "2.1.0", "2.1.1"
        ].map { try #require(Version($0)) }

        for (leftIndex, left) in ascending.enumerated() {
            for (rightIndex, right) in ascending.enumerated() {
                #expect((left < right) == (leftIndex < rightIndex), "\(left) < \(right)")
                #expect((left > right) == (leftIndex > rightIndex), "\(left) > \(right)")
                #expect((left == right) == (leftIndex == rightIndex), "\(left) == \(right)")
            }
        }
    }

    @Test(arguments: [
        ("9.0.0", "99999999999999999999999.0.0"),
        ("99999999999999999999998.0.0", "99999999999999999999999.0.0"),
        ("1.0.0-9", "1.0.0-99999999999999999999999"),
        ("1.0.0-99999999999999999999999", "1.0.0-a"),
        ("1.0.0-1", "1.0.0--1"), // "-1" is text, and numbers come before text.
        ("1.0.0-Beta", "1.0.0-alpha") // ASCII order puts capitals first.
    ])
    func ordersEdgeCases(earlier: String, later: String) throws {
        let earlier = try #require(Version(earlier))
        let later = try #require(Version(later))

        #expect(earlier < later)
        #expect(!(later < earlier))
    }

    @Test func ignoresBuild() throws {
        let first = try #require(Version("1.0.0+1"))
        let second = try #require(Version("1.0.0+2"))

        #expect(first == second)
        #expect(!(first < second))
        #expect(!(second < first))
        #expect(Set([first, second]).count == 1)
    }

    @Test func sameVersionHoweverCreated() {
        #expect(Set([Version("3.1"), Version("3.1.0"), Version(3, 1), Version(major: 3, minor: 1, patch: 0)]).count == 1)
    }

    @Test func preReleaseIsNotItsRelease() {
        #expect(Version("1.0.0-beta") != Version("1.0.0"))
    }

    @Test func findsOutWhetherAnAppNeedsUpdating() throws {
        let current = try #require(Version("3.1"))

        #expect(current < Version(3, 2, 0))
        #expect(!(current < Version(3, 1, 0)))
        #expect(!(current < Version(3, 0, 9)))
    }
}
