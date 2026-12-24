// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Canonicalized Decimal128 Tests")
internal struct CanonicalizedDecimal128Tests {
    internal init() {}

    private static let canonicalizationArguments: Array<(String, String)> = [
        ("1.2300", "1.23"),
        ("-1.2300", "-1.23"),
        ("0.00100", "0.001"),
        ("-0.00100", "-0.001"),
        ("1.203", "1.203"),
        ("-1.203", "-1.203"),
        ("1200.00", "12E2"),
        ("12E2", "12E2")
    ]

    @Test(
        "Initialization canonicalizes values",
        arguments: Self.canonicalizationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func initializationCanonicalizesValues(
        value: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let expected: Decimal128 = try #require(Decimal128(expected))
        @Canonicalized var canonicalizedValue: Decimal128 = value
        #expect(canonicalizedValue.bitPattern == expected.bitPattern)
    }

    @Test(
        "Assignment canonicalizes values",
        arguments: Self.canonicalizationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func assignmentCanonicalizesValues(
        value: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let expected: Decimal128 = try #require(Decimal128(expected))
        @Canonicalized var canonicalizedValue: Decimal128 = .zero
        canonicalizedValue = value
        #expect(canonicalizedValue.bitPattern == expected.bitPattern)
    }
}

// MARK: - NaN

extension CanonicalizedDecimal128Tests {
    @Test("NaN is preserved")
    @available(anyAppleOS 26.0, *)
    internal func nanIsPreserved() {
        @Canonicalized var value: Decimal128 = .nan
        #expect(value.isNaN == true)
    }
}

// MARK: - Negative Infinity

extension CanonicalizedDecimal128Tests {
    @Test("Negative infinity is preserved")
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityIsPreserved() {
        @Canonicalized var value: Decimal128 = .negativeInfinity
        #expect(value == .negativeInfinity)
    }
}

// MARK: - Negative Zero

extension CanonicalizedDecimal128Tests {
    @Test(
        "Negative zero canonicalization preserves the sign",
        arguments: [
            "-0",
            "-0.00",
            "-0E5"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroCanonicalizationPreservesTheSign(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        @Canonicalized var initializedValue: Decimal128 = value
        @Canonicalized var assignedValue: Decimal128 = 1
        assignedValue = value
        #expect(initializedValue.isZero == true)
        #expect(initializedValue.sign == .minus)
        #expect(initializedValue.quantum == 1)
        #expect(assignedValue.isZero == true)
        #expect(assignedValue.sign == .minus)
        #expect(assignedValue.quantum == 1)
    }
}

// MARK: - Positive Infinity

extension CanonicalizedDecimal128Tests {
    @Test("Positive infinity is preserved")
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityIsPreserved() {
        @Canonicalized var value: Decimal128 = .infinity
        #expect(value == .infinity)
    }
}

// MARK: - Positive Zero

extension CanonicalizedDecimal128Tests {
    @Test(
        "Positive zero canonicalization preserves the sign",
        arguments: [
            "0",
            "0.00",
            "0E5"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroCanonicalizationPreservesTheSign(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        @Canonicalized var initializedValue: Decimal128 = value
        @Canonicalized var assignedValue: Decimal128 = 1
        assignedValue = value
        #expect(initializedValue.isZero == true)
        #expect(initializedValue.sign == .plus)
        #expect(initializedValue.quantum == 1)
        #expect(assignedValue.isZero == true)
        #expect(assignedValue.sign == .plus)
        #expect(assignedValue.quantum == 1)
    }
}

// MARK: - Signaling NaN

extension CanonicalizedDecimal128Tests {
    @Test("Signaling NaN is preserved")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNIsPreserved() {
        @Canonicalized var value: Decimal128 = .signalingNaN
        #expect(value.isSignalingNaN == true)
    }
}
