// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Subtractable Tests")
internal struct Decimal128SubtractableTests {
    internal init() {}

    private static let subtractionArguments: Array<(String, String, String)> = [
        ("3", "2", "1"),
        ("5", "3", "2"),
        ("-3", "2", "-5"),
        ("-5", "-3", "-2"),
        ("1.5", "0.5", "1"),
        ("3.5", "1.5", "2"),
        ("-1.5", "0.5", "-2"),
        ("-3.5", "-1.5", "-2")
    ]

    @Test(
        "Subtraction succeeds",
        arguments: Self.subtractionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func subtractionSucceeds(
        minuend: String,
        subtrahend: String,
        difference: String
    ) throws {
        let minuend: Decimal128 = try #require(Decimal128(minuend))
        let subtrahend: Decimal128.Subtrahend = try #require(Decimal128(subtrahend))
        let difference: Decimal128 = try #require(Decimal128(difference))
        let result: Decimal128 = minuend - subtrahend
        #expect(result == difference)
    }

    @Test(
        "Subtraction equal succeeds",
        arguments: Self.subtractionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func subtractionEqualSucceeds(
        minuend: String,
        subtrahend: String,
        difference: String
    ) throws {
        let minuend: Decimal128 = try #require(Decimal128(minuend))
        let subtrahend: Decimal128.Subtrahend = try #require(Decimal128(subtrahend))
        let difference: Decimal128 = try #require(Decimal128(difference))
        var result: Decimal128 = minuend
        result -= subtrahend
        #expect(result == difference)
    }

    @Test(
        "Subtracting succeeds",
        arguments: Self.subtractionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func subtractingSucceeds(
        minuend: String,
        subtrahend: String,
        difference: String
    ) throws {
        let minuend: Decimal128 = try #require(Decimal128(minuend))
        let subtrahend: Decimal128.Subtrahend = try #require(Decimal128(subtrahend))
        let difference: Decimal128 = try #require(Decimal128(difference))
        let result: Decimal128 = try minuend.subtracting(subtrahend)
        #expect(result == difference)
    }

    @Test(
        "Subtract succeeds",
        arguments: Self.subtractionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func subtractSucceeds(
        minuend: String,
        subtrahend: String,
        difference: String
    ) throws {
        let minuend: Decimal128 = try #require(Decimal128(minuend))
        let subtrahend: Decimal128.Subtrahend = try #require(Decimal128(subtrahend))
        let difference: Decimal128 = try #require(Decimal128(difference))
        var result: Decimal128 = minuend
        try result.subtract(subtrahend)
        #expect(result == difference)
    }
}

extension Decimal128SubtractableTests {
    @Test(
        "Subtraction is not commutative",
        arguments: Self.subtractionArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func subtractionIsNotCommutative(
        minuend: String,
        subtrahend: String,
        difference _: String
    ) throws {
        let minuend: Decimal128 = try #require(Decimal128(minuend))
        let subtrahend: Decimal128.Subtrahend = try #require(Decimal128(subtrahend))
        let result: Decimal128 = minuend - subtrahend
        #expect(result != subtrahend - minuend)
    }
}

// MARK: - NaN

extension Decimal128SubtractableTests {
    @Test("Subtracting positive infinity from itself returns NaN")
    @available(anyAppleOS 26.0, *)
    internal func subtractingPositiveInfinityFromItselfReturnsNaN() {
        let result: Decimal128 = Decimal128.infinity - .infinity
        #expect(result.isNaN == true)
    }

    @Test("Subtracting negative infinity from itself returns NaN")
    @available(anyAppleOS 26.0, *)
    internal func subtractingNegativeInfinityFromItselfReturnsNaN() {
        let result: Decimal128 = Decimal128.negativeInfinity - .negativeInfinity
        #expect(result.isNaN == true)
    }

    @Test(
        "Subtracting from NaN returns NaN",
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
    internal func subtractingFromNaNReturnsNaN(subtrahend: String) throws {
        let subtrahend: Decimal128.Subtrahend = try #require(Decimal128(subtrahend))
        let result: Decimal128 = Decimal128.nan - subtrahend
        #expect(result.isNaN == true)
    }

    @Test(
        "Subtracting NaN returns NaN",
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
    internal func subtractingNaNReturnsNaN(minuend: String) throws {
        let minuend: Decimal128 = try #require(Decimal128(minuend))
        let result: Decimal128 = minuend - Decimal128.nan
        #expect(result.isNaN == true)
    }
}

// MARK: - Negative Infinity

extension Decimal128SubtractableTests {
    @Test(
        "Subtracting negative infinity follows floating-point rules",
        arguments: [
            ("-infinity", "infinity", "-infinity"),
            ("-infinity", "1", "-infinity"),
            ("1", "-infinity", "infinity")
        ] as Array<(String, String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func subtractingNegativeInfinityFollowsFloatingPointRules(
        minuend: String,
        subtrahend: String,
        difference: String
    ) throws {
        let minuend: Decimal128 = try #require(Decimal128(minuend))
        let subtrahend: Decimal128.Subtrahend = try #require(Decimal128(subtrahend))
        let difference: Decimal128 = try #require(Decimal128(difference))
        let result: Decimal128 = minuend - subtrahend
        #expect(result == difference)
    }
}

// MARK: - Negative Zero

extension Decimal128SubtractableTests {
    @Test(
        "Subtracting from negative zero follows floating-point rules",
        arguments: [
            ("0", "-0"),
            ("-0", "0"),
            ("1", "-1"),
            ("-1", "1")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func subtractingFromNegativeZeroFollowsFloatingPointRules(
        subtrahend: String,
        difference: String
    ) throws {
        let subtrahend: Decimal128.Subtrahend = try #require(Decimal128(subtrahend))
        let difference: Decimal128 = try #require(Decimal128(difference))
        let result: Decimal128 = Decimal128.negativeZero - subtrahend
        #expect(result == difference)
        #expect(result.sign == difference.sign)
    }
}

// MARK: - Positive Infinity

extension Decimal128SubtractableTests {
    @Test(
        "Subtracting positive infinity follows floating-point rules",
        arguments: [
            ("infinity", "-infinity", "infinity"),
            ("infinity", "1", "infinity"),
            ("1", "infinity", "-infinity")
        ] as Array<(String, String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func subtractingPositiveInfinityFollowsFloatingPointRules(
        minuend: String,
        subtrahend: String,
        difference: String
    ) throws {
        let minuend: Decimal128 = try #require(Decimal128(minuend))
        let subtrahend: Decimal128.Subtrahend = try #require(Decimal128(subtrahend))
        let difference: Decimal128 = try #require(Decimal128(difference))
        let result: Decimal128 = minuend - subtrahend
        #expect(result == difference)
    }
}

// MARK: - Positive Zero

extension Decimal128SubtractableTests {
    @Test(
        "Subtracting positive zero preserves minuend",
        arguments: [
            "3",
            "5",
            "-3",
            "-5",
            "1.5",
            "3.5",
            "-1.5",
            "-3.5"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func subtractingPositiveZeroPreservesMinuend(minuend: String) throws {
        let minuend: Decimal128 = try #require(Decimal128(minuend))
        let result: Decimal128 = minuend - Decimal128.zero
        #expect(result == minuend)
    }

    @Test(
        "Subtracting from positive zero follows floating-point rules",
        arguments: [
            ("0", "0"),
            ("-0", "0"),
            ("1", "-1"),
            ("-1", "1")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func subtractingFromPositiveZeroFollowsFloatingPointRules(
        subtrahend: String,
        difference: String
    ) throws {
        let subtrahend: Decimal128.Subtrahend = try #require(Decimal128(subtrahend))
        let difference: Decimal128 = try #require(Decimal128(difference))
        let result: Decimal128 = Decimal128.zero - subtrahend
        #expect(result == difference)
        #expect(result.sign == difference.sign)
    }

    @Test(
        "Subtracting self returns positive zero",
        arguments: [
            "3",
            "5",
            "-3",
            "-5",
            "1.5",
            "3.5",
            "-1.5",
            "-3.5"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func subtractingSelfReturnsPositiveZero(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value - value
        #expect(result == Decimal128.zero)
        #expect(result.sign == .plus)
    }
}

// MARK: - Signaling NaN

extension Decimal128SubtractableTests {
    @Test(
        "Subtracting from signaling NaN returns NaN",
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
    internal func subtractingFromSignalingNaNReturnsNaN(subtrahend: String) throws {
        let subtrahend: Decimal128.Subtrahend = try #require(Decimal128(subtrahend))
        let result: Decimal128 = Decimal128.signalingNaN - subtrahend
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }

    @Test(
        "Subtracting signaling NaN returns NaN",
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
    internal func subtractingSignalingNaNReturnsNaN(minuend: String) throws {
        let minuend: Decimal128 = try #require(Decimal128(minuend))
        let result: Decimal128 = minuend - Decimal128.signalingNaN
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }
}
