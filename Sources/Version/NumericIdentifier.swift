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

/// A whole number of any size, kept as its digits because the spec sets no upper limit.
struct NumericIdentifier: Comparable {
    /// ASCII digits without leading zeros.
    let digits: String

    /// Without leading zeros, the number with more digits is the larger one. With equally many, digit order is number order.
    static func < (lhs: Self, rhs: Self) -> Bool {
        let lhsCount = lhs.digits.utf8.count
        let rhsCount = rhs.digits.utf8.count
        return lhsCount == rhsCount ? lhs.digits < rhs.digits : lhsCount < rhsCount
    }
}
