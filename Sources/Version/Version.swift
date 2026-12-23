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

/// A semantic version, such as `3.1.0` or `3.2.0-beta.1+exp.5`, as defined at https://semver.org.
public struct Version: Sendable, CustomStringConvertible {
    /// The first number: `"3"` in `3.1.4`.
    public let major: String

    /// The second number: `"1"` in `3.1.4`.
    public let minor: String

    /// The third number: `"4"` in `3.1.4`.
    public let patch: String

    /// The pre-release tag, without its hyphen: `"beta.2"` in `3.1.4-beta.2`. Nil when there is none.
    public let preRelease: String?

    /// The build info, without its plus sign: `"exp.5"` in `3.1.4+exp.5`. Nil when there is none.
    public let build: String?

    /// Creates a version from its numbers: `Version(3, 1, 0)`. Numbers left out are zero.
    public init(_ major: UInt, _ minor: UInt = 0, _ patch: UInt = 0) {
        self.major = String(major)
        self.minor = String(minor)
        self.patch = String(patch)
        self.preRelease = nil
        self.build = nil
    }

    /// Creates a version from its named numbers: `Version(major: 3, minor: 1, patch: 0)`. Numbers left out are zero.
    public init(major: UInt, minor: UInt = 0, patch: UInt = 0) {
        self.init(major, minor, patch)
    }

    /// The full semantic version. It always has three numbers, so a version created from `"3.1"` reads as `"3.1.0"`.
    public var description: String {
        var text = "\(major).\(minor).\(patch)"
        if let preRelease { text += "-\(preRelease)" }
        if let build { text += "+\(build)" }
        return text
    }
}
