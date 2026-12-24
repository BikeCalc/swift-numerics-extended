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

@Suite("Decimal128 ApproximatelyEquatable Tests")
internal struct Decimal128ApproximatelyEquatableTests {
    internal init() {}

    @Test(
        "Is approximately equal",
        arguments: [
            ("1", "1.25", "0.5", "0", true),
            ("8", "9", "0", "0.25", true),
            ("1", "2", "0.125", "0.125", false),
            ("0.1", "0.3", "0.2", "0", true)
        ] as Array<(String, String, String, String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func isApproximatelyEqual(
        lhs: String,
        rhs: String,
        absoluteTolerance: String,
        relativeTolerance: String,
        expected: Bool
    ) throws {
        let result: Bool = Self.genericApproximatelyEqual(
            try #require(Decimal128(lhs)),
            try #require(Decimal128(rhs)),
            absoluteTolerance: try #require(Decimal128(absoluteTolerance)),
            relativeTolerance: try #require(Decimal128(relativeTolerance))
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

extension Decimal128ApproximatelyEquatableTests {
    @Test(
        "NaN is not approximately equal to any value",
        arguments: [
            ("nan", "1", "0", "0"),
            ("1", "nan", "0", "0"),
            ("nan", "nan", "0", "0")
        ] as Array<(String, String, String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func nanIsNotApproximatelyEqualToAnyValue(
        lhs: String,
        rhs: String,
        absoluteTolerance: String,
        relativeTolerance: String
    ) throws {
        let result: Bool = Self.genericApproximatelyEqual(
            try #require(Decimal128(lhs)),
            try #require(Decimal128(rhs)),
            absoluteTolerance: try #require(Decimal128(absoluteTolerance)),
            relativeTolerance: try #require(Decimal128(relativeTolerance))
        )
        #expect(result == false)
    }
}

// MARK: - Signaling NaN

extension Decimal128ApproximatelyEquatableTests {
    @Test(
        "Signaling NaN is not approximately equal to any value",
        arguments: [
            ("snan", "1", "0", "0"),
            ("1", "snan", "0", "0"),
            ("snan", "snan", "0", "0")
        ] as Array<(String, String, String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNIsNotApproximatelyEqualToAnyValue(
        lhs: String,
        rhs: String,
        absoluteTolerance: String,
        relativeTolerance: String
    ) throws {
        let result: Bool = Self.genericApproximatelyEqual(
            try #require(Decimal128(lhs)),
            try #require(Decimal128(rhs)),
            absoluteTolerance: try #require(Decimal128(absoluteTolerance)),
            relativeTolerance: try #require(Decimal128(relativeTolerance))
        )
        #expect(result == false)
    }
}
