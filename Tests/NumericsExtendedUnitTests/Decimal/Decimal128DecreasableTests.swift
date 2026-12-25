// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Decreasable Tests")
internal struct Decimal128DecreasableTests {
    internal init() {}

    private static let decreaseArguments: Array<(String, String, String)> = [
        ("10", "2", "9.8"),
        ("20", "3", "19.4"),
        ("-10", "2", "-9.8"),
        ("-20", "3", "-19.4"),
        ("0.5", "2", "0.49"),
        ("1.5", "3", "1.455"),
        ("-0.5", "2", "-0.49"),
        ("-1.5", "3", "-1.455")
    ]

    @Test(
        "Decreasing by succeeds",
        arguments: Self.decreaseArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func decreasingBySucceeds(
        value: String,
        percentage: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.decreasing(by: percentage)
        #expect(result == expected)
    }

    @Test(
        "Decrease by succeeds",
        arguments: Self.decreaseArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func decreaseBySucceeds(
        value: String,
        percentage: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let expected: Decimal128 = try #require(Decimal128(expected))
        var result: Decimal128 = value
        result.decrease(by: percentage)
        #expect(result == expected)
    }
}

extension Decimal128DecreasableTests {
    @Test(
        "Decreasing positive value by negative percentage increases value",
        arguments: [
            ("10", "-2", "10.2"),
            ("20", "-3", "20.6")
        ] as Array<(String, String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func decreasingPositiveValueByNegativePercentageIncreasesValue(
        value: String,
        percentage: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.decreasing(by: percentage)
        #expect(result == expected)
        #expect(result > value)
    }

    @Test(
        "Decreasing negative value by negative percentage decreases value",
        arguments: [
            ("-10", "-2", "-10.2"),
            ("-20", "-3", "-20.6")
        ] as Array<(String, String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func decreasingNegativeValueByNegativePercentageDecreasesValue(
        value: String,
        percentage: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.decreasing(by: percentage)
        #expect(result == expected)
        #expect(result < value)
    }
}

// MARK: - NaN

extension Decimal128DecreasableTests {
    @Test(
        "Decreasing by NaN returns NaN",
        arguments: [
            "10",
            "-10"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func decreasingByNaNReturnsNaN(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.decreasing(by: Decimal128.nan)
        #expect(result.isNaN == true)
    }

    @Test(
        "Decreasing NaN returns NaN",
        arguments: [
            "2",
            "-2"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func decreasingNaNReturnsNaN(percentage: String) throws {
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let result: Decimal128 = Decimal128.nan.decreasing(by: percentage)
        #expect(result.isNaN == true)
    }
}

// MARK: - Negative Zero

extension Decimal128DecreasableTests {
    @Test(
        "Decreasing by negative zero preserves value",
        arguments: [
            "10",
            "20",
            "-10",
            "-20",
            "0.5",
            "1.5",
            "-0.5",
            "-1.5"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func decreasingByNegativeZeroPreservesValue(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.decreasing(by: Decimal128.negativeZero)
        #expect(result == value)
    }

    @Test(
        "Decreasing negative zero follows floating-point rules",
        arguments: [
            ("2", .plus),
            ("3", .plus),
            ("-2", .minus),
            ("-3", .minus)
        ] as Array<(String, FloatingPointSign)>
    )
    @available(anyAppleOS 26.0, *)
    internal func decreasingNegativeZeroFollowsFloatingPointRules(
        percentage: String,
        sign: FloatingPointSign
    ) throws {
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let result: Decimal128 = Decimal128.negativeZero.decreasing(by: percentage)
        #expect(result == Decimal128.zero)
        #expect(result.sign == sign)
    }
}

// MARK: - Positive Zero

extension Decimal128DecreasableTests {
    @Test(
        "Decreasing by positive zero preserves value",
        arguments: [
            "10",
            "20",
            "-10",
            "-20",
            "0.5",
            "1.5",
            "-0.5",
            "-1.5"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func decreasingByPositiveZeroPreservesValue(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.decreasing(by: Decimal128.zero)
        #expect(result == value)
    }

    @Test(
        "Decreasing positive zero returns positive zero",
        arguments: [
            "2",
            "3",
            "-2",
            "-3"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func decreasingPositiveZeroReturnsPositiveZero(percentage: String) throws {
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let result: Decimal128 = Decimal128.zero.decreasing(by: percentage)
        #expect(result == Decimal128.zero)
        #expect(result.sign == .plus)
    }
}

// MARK: - Signaling NaN

extension Decimal128DecreasableTests {
    @Test(
        "Decreasing by signaling NaN returns NaN",
        arguments: [
            "10",
            "-10"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func decreasingBySignalingNaNReturnsNaN(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.decreasing(by: Decimal128.signalingNaN)
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }

    @Test(
        "Decreasing signaling NaN returns NaN",
        arguments: [
            "2",
            "-2"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func decreasingSignalingNaNReturnsNaN(percentage: String) throws {
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let result: Decimal128 = Decimal128.signalingNaN.decreasing(by: percentage)
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }
}
