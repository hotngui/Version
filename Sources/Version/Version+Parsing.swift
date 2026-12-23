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

extension Version {
    /// Creates a version from a string such as `"3.1.0-beta.2+exp.5"`.
    ///
    /// Missing numbers are zero, so `"3.1"` gives `3.1.0`. That is the only way this differs from https://semver.org. Anything else
    /// the spec doesn't allow gives nil, including spaces, a leading `v`, and leading zeros as in `1.01`.
    public init?(_ string: String) {
        // The build comes off first, because it may contain hyphens of its own. Empty pieces are kept so they get rejected.
        let buildSplit = string.split(separator: "+", maxSplits: 1, omittingEmptySubsequences: false)
        let preReleaseSplit = buildSplit[0].split(separator: "-", maxSplits: 1, omittingEmptySubsequences: false)
        let numbers = preReleaseSplit[0].split(separator: ".", omittingEmptySubsequences: false)
        let preRelease = preReleaseSplit.dropFirst().first
        let build = buildSplit.dropFirst().first

        guard numbers.count <= 3, numbers.allSatisfy(Self.isNumber) else { return nil }
        if let preRelease, !Self.pieces(of: preRelease, allSatisfy: Self.isPreReleasePiece) { return nil }
        if let build, !Self.pieces(of: build, allSatisfy: Self.isBuildPiece) { return nil }

        self.major = String(numbers[0])
        self.minor = numbers.count > 1 ? String(numbers[1]) : "0"
        self.patch = numbers.count > 2 ? String(numbers[2]) : "0"
        self.preRelease = preRelease.map(String.init)
        self.build = build.map(String.init)
    }

    private static func pieces(of part: Substring, allSatisfy isValid: (Substring) -> Bool) -> Bool {
        part.split(separator: ".", omittingEmptySubsequences: false).allSatisfy(isValid)
    }

    /// ASCII digits, without a leading zero unless it's zero itself.
    private static func isNumber(_ piece: Substring) -> Bool {
        !piece.isEmpty && piece.utf8.allSatisfy(\.isASCIIDigit) && (piece == "0" || !piece.hasPrefix("0"))
    }

    /// ASCII letters, digits and hyphens.
    private static func isBuildPiece(_ piece: Substring) -> Bool {
        !piece.isEmpty && piece.utf8.allSatisfy { $0.isASCIIDigit || $0.isASCIILetter || $0 == UInt8(ascii: "-") }
    }

    /// The same as a build piece, except that a piece of only digits is a number, so it can't have a leading zero.
    private static func isPreReleasePiece(_ piece: Substring) -> Bool {
        isBuildPiece(piece) && (isNumber(piece) || !piece.utf8.allSatisfy(\.isASCIIDigit))
    }
}

/// Bytes are checked instead of `Character`s, because a `Character` range lets too much through: `"0"..."9"` contains a `1` with a
/// combining accent.
extension UInt8 {
    var isASCIIDigit: Bool {
        (UInt8(ascii: "0")...UInt8(ascii: "9")).contains(self)
    }

    var isASCIILetter: Bool {
        (UInt8(ascii: "a")...UInt8(ascii: "z")).contains(self) || (UInt8(ascii: "A")...UInt8(ascii: "Z")).contains(self)
    }
}
