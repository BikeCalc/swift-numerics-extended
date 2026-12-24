// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Hashable Tests")
internal struct Decimal128HashableTests {
    internal init() {}

    @Test(
        "Equal values produce equal hashes",
        arguments: [
            ("1", "1"),
            ("-1", "-1"),
            ("0.5", "0.5"),
            ("-0.5", "-0.5")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func equalValuesProduceEqualHashes(
        lhs: String,
        rhs: String
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        #expect(lhs == rhs)
        #expect(lhs.hashValue == rhs.hashValue)
        #expect(Set([lhs, rhs]).count == 1)
    }
}

// MARK: - NaN

extension Decimal128HashableTests {
    @Test("NaN values remain distinct hash keys")
    @available(anyAppleOS 26.0, *)
    internal func nanValuesRemainDistinctHashKeys() {
        let value: Decimal128 = .nan
        #expect(Set([value, value]).count == 2)
    }
}

// MARK: - Negative Infinity

extension Decimal128HashableTests {
    @Test("Equal negative infinity values produce equal hashes")
    @available(anyAppleOS 26.0, *)
    internal func equalNegativeInfinityValuesProduceEqualHashes() {
        #expect(Decimal128.negativeInfinity.hashValue == Decimal128.negativeInfinity.hashValue)
        #expect(Set([Decimal128.negativeInfinity, Decimal128.negativeInfinity]).count == 1)
    }
}

// MARK: - Negative Zero

extension Decimal128HashableTests {
    @Test(
        "Negative zero hashing follows floating-point rules",
        arguments: [
            ("-0", "-0"),
            ("-0", "0")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func negativeZeroHashingFollowsFloatingPointRules(
        lhs: String,
        rhs: String
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        #expect(lhs == rhs)
        #expect(lhs.hashValue == rhs.hashValue)
        #expect(Set([lhs, rhs]).count == 1)
    }
}

// MARK: - Positive Infinity

extension Decimal128HashableTests {
    @Test("Equal positive infinity values produce equal hashes")
    @available(anyAppleOS 26.0, *)
    internal func equalPositiveInfinityValuesProduceEqualHashes() {
        #expect(Decimal128.infinity.hashValue == Decimal128.infinity.hashValue)
        #expect(Set([Decimal128.infinity, Decimal128.infinity]).count == 1)
    }
}

// MARK: - Positive Zero

extension Decimal128HashableTests {
    @Test(
        "Positive zero hashing follows floating-point rules",
        arguments: [
            ("0", "0"),
            ("0", "-0")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func positiveZeroHashingFollowsFloatingPointRules(
        lhs: String,
        rhs: String
    ) throws {
        let lhs: Decimal128 = try #require(Decimal128(lhs))
        let rhs: Decimal128 = try #require(Decimal128(rhs))
        #expect(lhs == rhs)
        #expect(lhs.hashValue == rhs.hashValue)
        #expect(Set([lhs, rhs]).count == 1)
    }
}

// MARK: - Signaling NaN

extension Decimal128HashableTests {
    @Test("Signaling NaN values remain distinct hash keys")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNValuesRemainDistinctHashKeys() {
        let value: Decimal128 = .signalingNaN
        #expect(Set([value, value]).count == 2)
    }
}
