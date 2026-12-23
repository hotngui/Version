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

/// Versions are ordered by the precedence rules in section 11 of https://semver.org. Build info plays no part, so `1.0.0+1` and
/// `1.0.0+2` are equal. Compare `description` to tell them apart.
extension Version: Comparable, Hashable {
    public static func == (lhs: Version, rhs: Version) -> Bool {
        lhs.numbers == rhs.numbers && lhs.preRelease == rhs.preRelease
    }

    public static func < (lhs: Version, rhs: Version) -> Bool {
        guard lhs.numbers == rhs.numbers else { return lhs.numbers.lexicographicallyPrecedes(rhs.numbers) }

        // A pre-release comes before its release.
        return switch (lhs.preReleaseIdentifiers, rhs.preReleaseIdentifiers) {
        case let (left?, right?): left.lexicographicallyPrecedes(right)
        case (_?, nil): true
        case (nil, _): false
        }
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(major)
        hasher.combine(minor)
        hasher.combine(patch)
        hasher.combine(preRelease)
    }

    private var numbers: [NumericIdentifier] {
        [major, minor, patch].map(NumericIdentifier.init)
    }

    private var preReleaseIdentifiers: [PreReleaseIdentifier]? {
        preRelease?.split(separator: ".").map(PreReleaseIdentifier.init)
    }
}
