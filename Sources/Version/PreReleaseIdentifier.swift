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

/// One dot-separated piece of a pre-release tag, such as `beta` or `2` in `beta.2`.
///
/// The compiler writes `<` from the order of the cases, which is the order the spec asks for: every number comes before every text.
enum PreReleaseIdentifier: Comparable {
    case number(NumericIdentifier)
    case text(String)

    init(_ piece: Substring) {
        self = piece.utf8.allSatisfy(\.isASCIIDigit) ? .number(NumericIdentifier(digits: String(piece))) : .text(String(piece))
    }
}
