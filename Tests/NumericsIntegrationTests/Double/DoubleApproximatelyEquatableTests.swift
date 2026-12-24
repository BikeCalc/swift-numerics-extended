// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Numerics
import NumericsExtended
import Testing

@Suite("Double ApproximatelyEquatable Tests")
internal struct DoubleApproximatelyEquatableTests {
    internal init() {}

    @Test(
        "Is approximately equal",
        arguments: [
            (1, 1.25, 0.5, 0, true),
            (8, 9, 0, 0.25, true),
            (1, 2, 0.125, 0.125, false)
        ] as Array<(Double, Double, Double, Double, Bool)>
    )
    internal func isApproximatelyEqual(
        lhs: Double,
        rhs: Double,
        absoluteTolerance: Double,
        relativeTolerance: Double,
        expected: Bool
    ) {
        let result: Bool = Self.genericApproximatelyEqual(
            lhs,
            rhs,
            absoluteTolerance: absoluteTolerance,
            relativeTolerance: relativeTolerance
        )
        #expect(result == expected)
    }

    private static func genericApproximatelyEqual<Value>(
        _ lhs: Value,
        _ rhs: Value,
        absoluteTolerance: Value.AbsoluteTolerance,
        relativeTolerance: Value.RelativeTolerance
    ) -> Bool
    where Value: ApproximatelyEquatable {
        return lhs.isApproximatelyEqual(
            to: rhs,
            absoluteTolerance: absoluteTolerance,
            relativeTolerance: relativeTolerance
        )
    }
}

// MARK: - NaN

extension DoubleApproximatelyEquatableTests {
    @Test(
        "NaN is not approximately equal to any value",
        arguments: [
            (.nan, 1, 0, 0),
            (1, .nan, 0, 0),
            (.nan, .nan, 0, 0)
        ] as Array<(Double, Double, Double, Double)>
    )
    internal func nanIsNotApproximatelyEqualToAnyValue(
        lhs: Double,
        rhs: Double,
        absoluteTolerance: Double,
        relativeTolerance: Double
    ) {
        let result: Bool = Self.genericApproximatelyEqual(
            lhs,
            rhs,
            absoluteTolerance: absoluteTolerance,
            relativeTolerance: relativeTolerance
        )
        #expect(result == false)
    }
}

// MARK: - Signaling NaN

extension DoubleApproximatelyEquatableTests {
    @Test(
        "Signaling NaN is not approximately equal to any value",
        arguments: [
            (.signalingNaN, 1, 0, 0),
            (1, .signalingNaN, 0, 0),
            (.signalingNaN, .signalingNaN, 0, 0)
        ] as Array<(Double, Double, Double, Double)>
    )
    internal func signalingNaNIsNotApproximatelyEqualToAnyValue(
        lhs: Double,
        rhs: Double,
        absoluteTolerance: Double,
        relativeTolerance: Double
    ) {
        let result: Bool = Self.genericApproximatelyEqual(
            lhs,
            rhs,
            absoluteTolerance: absoluteTolerance,
            relativeTolerance: relativeTolerance
        )
        #expect(result == false)
    }
}
