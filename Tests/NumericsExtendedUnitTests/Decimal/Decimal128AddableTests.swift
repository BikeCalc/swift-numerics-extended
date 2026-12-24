// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Addable Tests")
internal struct Decimal128AddableTests {
    internal init() {}

    private static let additionArguments: Array<(String, String, String)> = [
        ("2", "3", "5"),
        ("3", "4", "7"),
        ("-2", "3", "1"),
        ("-3", "-4", "-7"),
        ("0.5", "1.5", "2"),
        ("1.5", "2.5", "4"),
        ("-0.5", "1.5", "1"),
        ("-1.5", "-2.5", "-4")
    ]

    @Test(
        "Addition succeeds",
        arguments: Self.additionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func additionSucceeds(
        augend: String,
        addend: String,
        sum: String
    ) throws {
        let augend: Decimal128 = try #require(Decimal128(augend))
        let addend: Decimal128.Addend = try #require(Decimal128(addend))
        let sum: Decimal128 = try #require(Decimal128(sum))
        let result: Decimal128 = augend + addend
        #expect(result == sum)
    }

    @Test(
        "Addition equal succeeds",
        arguments: Self.additionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func additionEqualSucceeds(
        augend: String,
        addend: String,
        sum: String
    ) throws {
        let augend: Decimal128 = try #require(Decimal128(augend))
        let addend: Decimal128.Addend = try #require(Decimal128(addend))
        let sum: Decimal128 = try #require(Decimal128(sum))
        var result: Decimal128 = augend
        result += addend
        #expect(result == sum)
    }

    @Test(
        "Adding succeeds",
        arguments: Self.additionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func addingSucceeds(
        augend: String,
        addend: String,
        sum: String
    ) throws {
        let augend: Decimal128 = try #require(Decimal128(augend))
        let addend: Decimal128.Addend = try #require(Decimal128(addend))
        let sum: Decimal128 = try #require(Decimal128(sum))
        let result: Decimal128 = try augend.adding(addend)
        #expect(result == sum)
    }

    @Test(
        "Add succeeds",
        arguments: Self.additionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func addSucceeds(
        augend: String,
        addend: String,
        sum: String
    ) throws {
        let augend: Decimal128 = try #require(Decimal128(augend))
        let addend: Decimal128.Addend = try #require(Decimal128(addend))
        let sum: Decimal128 = try #require(Decimal128(sum))
        var result: Decimal128 = augend
        try result.add(addend)
        #expect(result == sum)
    }
}

extension Decimal128AddableTests {
    @Test(
        "Addition is commutative",
        arguments: Self.additionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func additionIsCommutative(
        augend: String,
        addend: String,
        sum _: String
    ) throws {
        let augend: Decimal128 = try #require(Decimal128(augend))
        let addend: Decimal128.Addend = try #require(Decimal128(addend))
        let result: Decimal128 = augend + addend
        #expect(result == addend + augend)
    }
}

// MARK: - NaN

extension Decimal128AddableTests {
    @Test("Adding positive infinity to negative infinity returns NaN")
    @available(anyAppleOS 26.0, *)
    internal func addingPositiveInfinityToNegativeInfinityReturnsNaN() {
        let result: Decimal128 = Decimal128.negativeInfinity + .infinity
        #expect(result.isNaN == true)
    }

    @Test("Adding negative infinity to positive infinity returns NaN")
    @available(anyAppleOS 26.0, *)
    internal func addingNegativeInfinityToPositiveInfinityReturnsNaN() {
        let result: Decimal128 = Decimal128.infinity + .negativeInfinity
        #expect(result.isNaN == true)
    }

    @Test(
        "Adding to NaN returns NaN",
        arguments: [
            "nan",
            "0",
            "-0",
            "1",
            "-1",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func addingToNaNReturnsNaN(addend: String) throws {
        let addend: Decimal128.Addend = try #require(Decimal128(addend))
        let result: Decimal128 = Decimal128.nan + addend
        #expect(result.isNaN == true)
    }

    @Test(
        "Adding NaN returns NaN",
        arguments: [
            "0",
            "-0",
            "1",
            "-1",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func addingNaNReturnsNaN(augend: String) throws {
        let augend: Decimal128 = try #require(Decimal128(augend))
        let result: Decimal128 = augend + Decimal128.nan
        #expect(result.isNaN == true)
    }
}

// MARK: - Negative Infinity

extension Decimal128AddableTests {
    @Test(
        "Adding to negative infinity follows floating-point rules",
        arguments: [
            "-infinity",
            "1",
            "-1"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func addingToNegativeInfinityFollowsFloatingPointRules(addend: String) throws {
        let addend: Decimal128.Addend = try #require(Decimal128(addend))
        let result: Decimal128 = Decimal128.negativeInfinity + addend
        #expect(result == .negativeInfinity)
    }
}

// MARK: - Negative Zero

extension Decimal128AddableTests {
    @Test(
        "Adding to negative zero follows floating-point rules",
        arguments: [
            ("0", "0"),
            ("-0", "-0"),
            ("1", "1"),
            ("-1", "-1")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func addingToNegativeZeroFollowsFloatingPointRules(
        addend: String,
        sum: String
    ) throws {
        let addend: Decimal128.Addend = try #require(Decimal128(addend))
        let sum: Decimal128 = try #require(Decimal128(sum))
        let result: Decimal128 = Decimal128.negativeZero + addend
        #expect(result == sum)
        #expect(result.sign == sum.sign)
    }
}

// MARK: - Positive Infinity

extension Decimal128AddableTests {
    @Test(
        "Adding to positive infinity follows floating-point rules",
        arguments: [
            "infinity",
            "1",
            "-1"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func addingToPositiveInfinityFollowsFloatingPointRules(addend: String) throws {
        let addend: Decimal128.Addend = try #require(Decimal128(addend))
        let result: Decimal128 = Decimal128.infinity + addend
        #expect(result == .infinity)
    }
}

// MARK: - Positive Zero

extension Decimal128AddableTests {
    @Test(
        "Adding opposite values returns positive zero",
        arguments: [
            ("2", "-2"),
            ("3", "-3"),
            ("-2", "2"),
            ("-3", "3"),
            ("0.5", "-0.5"),
            ("1.5", "-1.5"),
            ("-0.5", "0.5"),
            ("-1.5", "1.5")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func addingOppositeValuesReturnsPositiveZero(
        augend: String,
        addend: String
    ) throws {
        let augend: Decimal128 = try #require(Decimal128(augend))
        let addend: Decimal128.Addend = try #require(Decimal128(addend))
        let result: Decimal128 = augend + addend
        #expect(result == Decimal128.zero)
        #expect(result.sign == .plus)
    }

    @Test(
        "Adding positive zero preserves augend",
        arguments: [
            "2",
            "3",
            "-2",
            "-3",
            "0.5",
            "1.5",
            "-0.5",
            "-1.5"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func addingPositiveZeroPreservesAugend(augend: String) throws {
        let augend: Decimal128 = try #require(Decimal128(augend))
        let result: Decimal128 = augend + Decimal128.zero
        #expect(result == augend)
    }

    @Test(
        "Adding to positive zero follows floating-point rules",
        arguments: [
            ("0", "0"),
            ("-0", "0"),
            ("1", "1"),
            ("-1", "-1")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func addingToPositiveZeroFollowsFloatingPointRules(
        addend: String,
        sum: String
    ) throws {
        let addend: Decimal128.Addend = try #require(Decimal128(addend))
        let sum: Decimal128 = try #require(Decimal128(sum))
        let result: Decimal128 = Decimal128.zero + addend
        #expect(result == sum)
        #expect(result.sign == sum.sign)
    }
}

// MARK: - Signaling NaN

extension Decimal128AddableTests {
    @Test(
        "Adding to signaling NaN returns NaN",
        arguments: [
            "snan",
            "0",
            "-0",
            "1",
            "-1",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func addingToSignalingNaNReturnsNaN(addend: String) throws {
        let addend: Decimal128.Addend = try #require(Decimal128(addend))
        let result: Decimal128 = Decimal128.signalingNaN + addend
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }

    @Test(
        "Adding signaling NaN returns NaN",
        arguments: [
            "0",
            "-0",
            "1",
            "-1",
            "infinity",
            "-infinity"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func addingSignalingNaNReturnsNaN(augend: String) throws {
        let augend: Decimal128 = try #require(Decimal128(augend))
        let result: Decimal128 = augend + Decimal128.signalingNaN
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }
}
