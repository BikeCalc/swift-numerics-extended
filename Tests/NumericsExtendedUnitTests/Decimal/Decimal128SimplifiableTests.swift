// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Simplifiable Tests")
internal struct Decimal128SimplifiableTests {
    internal init() {}

    private static let simplificationArguments: Array<(String, String)> = [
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
        "Is simplifiable",
        arguments: Self.simplificationArguments.map { $0.0 }
    )
    @available(anyAppleOS 26.0, *)
    internal func isSimplifiable(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        #expect(value.isSimplifiable == true)
    }

    @Test(
        "Is simplified",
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
    internal func isSimplified(
        value: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        #expect(value.isSimplified == expected)
    }

    @Test(
        "Simplification succeeds",
        arguments: Self.simplificationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func simplificationSucceeds(
        value: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.simplified()
        #expect(result == expected)
        #expect(result.hasSameQuantum(as: expected) == true)
        #expect(result.isSimplified == true)
    }

    @Test(
        "Simplify succeeds",
        arguments: Self.simplificationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func simplifySucceeds(
        value: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let expected: Decimal128 = try #require(Decimal128(expected))
        var result: Decimal128 = value
        result.simplify()
        #expect(result == expected)
        #expect(result.hasSameQuantum(as: expected) == true)
    }

    @Test(
        "Simplification is idempotent",
        arguments: Self.simplificationArguments.map { $0.0 }
    )
    @available(anyAppleOS 26.0, *)
    internal func simplificationIsIdempotent(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.simplified()
        let repeatedResult: Decimal128 = result.simplified()
        #expect(repeatedResult == result)
        #expect(repeatedResult.hasSameQuantum(as: result) == true)
    }
}

// MARK: - NaN

extension Decimal128SimplifiableTests {
    @Test("NaN is preserved")
    @available(anyAppleOS 26.0, *)
    internal func nanIsPreserved() {
        let value: Decimal128 = .nan
        #expect(value.isSimplifiable == true)
        #expect(value.isSimplified == true)
        let result: Decimal128 = value.simplified()
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }
}

// MARK: - Negative Infinity

extension Decimal128SimplifiableTests {
    @Test("Negative infinity is preserved")
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityIsPreserved() {
        let value: Decimal128 = .negativeInfinity
        #expect(value.isSimplifiable == true)
        #expect(value.isSimplified == true)
        let result: Decimal128 = value.simplified()
        #expect(result == .negativeInfinity)
    }
}

// MARK: - Negative Zero

extension Decimal128SimplifiableTests {
    @Test(
        "Negative zero simplification preserves the sign",
        arguments: [
            ("-0", true),
            ("-0.00", false),
            ("-0E5", false)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroSimplificationPreservesTheSign(
        value: String,
        isSimplified: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        #expect(value.isSimplifiable == true)
        #expect(value.isSimplified == isSimplified)
        let result: Decimal128 = value.simplified()
        #expect(result.isZero == true)
        #expect(result.sign == .minus)
        #expect(result.quantum == 1)
    }
}

// MARK: - Positive Infinity

extension Decimal128SimplifiableTests {
    @Test("Positive infinity is preserved")
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityIsPreserved() {
        let value: Decimal128 = .infinity
        #expect(value.isSimplifiable == true)
        #expect(value.isSimplified == true)
        let result: Decimal128 = value.simplified()
        #expect(result == .infinity)
    }
}

// MARK: - Positive Zero

extension Decimal128SimplifiableTests {
    @Test(
        "Positive zero simplification preserves the sign",
        arguments: [
            ("0", true),
            ("0.00", false),
            ("0E5", false)
        ] as Array<(String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroSimplificationPreservesTheSign(
        value: String,
        isSimplified: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        #expect(value.isSimplifiable == true)
        #expect(value.isSimplified == isSimplified)
        let result: Decimal128 = value.simplified()
        #expect(result.isZero == true)
        #expect(result.sign == .plus)
        #expect(result.quantum == 1)
    }
}

// MARK: - Signaling NaN

extension Decimal128SimplifiableTests {
    @Test("Signaling NaN is preserved")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNIsPreserved() {
        let value: Decimal128 = .signalingNaN
        #expect(value.isSimplifiable == true)
        #expect(value.isSimplified == true)
        let result: Decimal128 = value.simplified()
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == true)
    }
}
