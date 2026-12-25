// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Canonicalizable Tests")
internal struct Decimal128CanonicalizableTests {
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
        "Is canonicalizable",
        arguments: Self.canonicalizationArguments.map { $0.0 }
    )
    @available(anyAppleOS 26.0, *)
    internal func isCanonicalizable(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        #expect(value.isCanonicalizable == true)
    }

    @Test(
        "Is canonicalized",
        arguments: [
            ("1.2300", false),
            ("-1.2300", false),
            ("0.00100", false),
            ("-0.00100", false),
            ("1.203", true),
            ("-1.203", true),
            ("1200.00", false),
            ("12E2", true)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func isCanonicalized(
        value: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        #expect(value.isCanonicalized == expected)
    }

    @Test(
        "Canonicalization succeeds",
        arguments: Self.canonicalizationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func canonicalizationSucceeds(
        value: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.canonicalized()
        #expect(result == expected)
        #expect(result.hasSameQuantum(as: expected) == true)
        #expect(result.isCanonicalized == true)
    }

    @Test(
        "Canonicalize succeeds",
        arguments: Self.canonicalizationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func canonicalizeSucceeds(
        value: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let expected: Decimal128 = try #require(Decimal128(expected))
        var result: Decimal128 = value
        result.canonicalize()
        #expect(result == expected)
        #expect(result.hasSameQuantum(as: expected) == true)
    }

    @Test(
        "Canonicalization is idempotent",
        arguments: Self.canonicalizationArguments.map { $0.0 }
    )
    @available(anyAppleOS 26.0, *)
    internal func canonicalizationIsIdempotent(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.canonicalized()
        let repeatedResult: Decimal128 = result.canonicalized()
        #expect(repeatedResult == result)
        #expect(repeatedResult.hasSameQuantum(as: result) == true)
    }
}

// MARK: - NaN

extension Decimal128CanonicalizableTests {
    @Test("NaN is preserved")
    @available(anyAppleOS 26.0, *)
    internal func nanIsPreserved() {
        let value: Decimal128 = .nan
        #expect(value.isCanonicalizable == true)
        #expect(value.isCanonicalized == true)
        let result: Decimal128 = value.canonicalized()
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }
}

// MARK: - Negative Infinity

extension Decimal128CanonicalizableTests {
    @Test("Negative infinity is preserved")
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityIsPreserved() {
        let value: Decimal128 = .negativeInfinity
        #expect(value.isCanonicalizable == true)
        #expect(value.isCanonicalized == true)
        let result: Decimal128 = value.canonicalized()
        #expect(result == .negativeInfinity)
    }
}

// MARK: - Negative Zero

extension Decimal128CanonicalizableTests {
    @Test(
        "Negative zero canonicalization preserves the sign",
        arguments: [
            ("-0", true),
            ("-0.00", false),
            ("-0E5", false)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroCanonicalizationPreservesTheSign(
        value: String,
        isCanonicalized: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        #expect(value.isCanonicalizable == true)
        #expect(value.isCanonicalized == isCanonicalized)
        let result: Decimal128 = value.canonicalized()
        #expect(result.isZero == true)
        #expect(result.sign == .minus)
        #expect(result.quantum == 1)
    }
}

// MARK: - Positive Infinity

extension Decimal128CanonicalizableTests {
    @Test("Positive infinity is preserved")
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityIsPreserved() {
        let value: Decimal128 = .infinity
        #expect(value.isCanonicalizable == true)
        #expect(value.isCanonicalized == true)
        let result: Decimal128 = value.canonicalized()
        #expect(result == .infinity)
    }
}

// MARK: - Positive Zero

extension Decimal128CanonicalizableTests {
    @Test(
        "Positive zero canonicalization preserves the sign",
        arguments: [
            ("0", true),
            ("0.00", false),
            ("0E5", false)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroCanonicalizationPreservesTheSign(
        value: String,
        isCanonicalized: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        #expect(value.isCanonicalizable == true)
        #expect(value.isCanonicalized == isCanonicalized)
        let result: Decimal128 = value.canonicalized()
        #expect(result.isZero == true)
        #expect(result.sign == .plus)
        #expect(result.quantum == 1)
    }
}

// MARK: - Signaling NaN

extension Decimal128CanonicalizableTests {
    @Test("Signaling NaN is preserved")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNIsPreserved() {
        let value: Decimal128 = .signalingNaN
        #expect(value.isCanonicalizable == true)
        #expect(value.isCanonicalized == true)
        let result: Decimal128 = value.canonicalized()
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == true)
    }
}
