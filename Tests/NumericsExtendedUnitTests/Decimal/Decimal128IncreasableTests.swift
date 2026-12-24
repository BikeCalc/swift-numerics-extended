// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import Testing

@testable import NumericsExtended

@Suite("Decimal128 Increasable Tests")
internal struct Decimal128IncreasableTests {
    internal init() {}

    private static let increaseArguments: Array<(String, String, String)> = [
        ("10", "2", "10.2"),
        ("20", "3", "20.6"),
        ("-10", "2", "-10.2"),
        ("-20", "3", "-20.6"),
        ("0.5", "2", "0.51"),
        ("1.5", "3", "1.545"),
        ("-0.5", "2", "-0.51"),
        ("-1.5", "3", "-1.545")
    ]

    @Test(
        "Increasing by succeeds",
        arguments: Self.increaseArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func increasingBySucceeds(
        value: String,
        percentage: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.increasing(by: percentage)
        #expect(result == expected)
    }

    @Test(
        "Increase by succeeds",
        arguments: Self.increaseArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func increaseBySucceeds(
        value: String,
        percentage: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let expected: Decimal128 = try #require(Decimal128(expected))
        var result: Decimal128 = value
        result.increase(by: percentage)
        #expect(result == expected)
    }
}

extension Decimal128IncreasableTests {
    @Test(
        "Increasing positive value by negative percentage decreases value",
        arguments: [
            ("10", "-2", "9.8"),
            ("20", "-3", "19.4")
        ] as Array<(String, String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func increasingPositiveValueByNegativePercentageDecreasesValue(
        value: String,
        percentage: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.increasing(by: percentage)
        #expect(result == expected)
        #expect(result < value)
    }

    @Test(
        "Increasing negative value by negative percentage increases value",
        arguments: [
            ("-10", "-2", "-9.8"),
            ("-20", "-3", "-19.4")
        ] as Array<(String, String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func increasingNegativeValueByNegativePercentageIncreasesValue(
        value: String,
        percentage: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.increasing(by: percentage)
        #expect(result == expected)
        #expect(result > value)
    }
}

// MARK: - NaN

extension Decimal128IncreasableTests {
    @Test(
        "Increasing by NaN returns NaN",
        arguments: [
            "10",
            "-10"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func increasingByNaNReturnsNaN(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.increasing(by: Decimal128.nan)
        #expect(result.isNaN == true)
    }

    @Test(
        "Increasing NaN returns NaN",
        arguments: [
            "2",
            "-2"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func increasingNaNReturnsNaN(percentage: String) throws {
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let result: Decimal128 = Decimal128.nan.increasing(by: percentage)
        #expect(result.isNaN == true)
    }
}

// MARK: - Negative Zero

extension Decimal128IncreasableTests {
    @Test(
        "Increasing by negative zero preserves value",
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
    internal func increasingByNegativeZeroPreservesValue(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.increasing(by: Decimal128.negativeZero)
        #expect(result == value)
    }

    @Test(
        "Increasing negative zero follows floating-point rules",
        arguments: [
            ("2", .minus),
            ("3", .minus),
            ("-2", .plus),
            ("-3", .plus)
        ] as Array<(String, FloatingPointSign)>
    )
    @available(anyAppleOS 26.0, *)
    internal func increasingNegativeZeroFollowsFloatingPointRules(
        percentage: String,
        sign: FloatingPointSign
    ) throws {
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let result: Decimal128 = Decimal128.negativeZero.increasing(by: percentage)
        #expect(result == Decimal128.zero)
        #expect(result.sign == sign)
    }
}

// MARK: - Positive Zero

extension Decimal128IncreasableTests {
    @Test(
        "Increasing by positive zero preserves value",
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
    internal func increasingByPositiveZeroPreservesValue(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.increasing(by: Decimal128.zero)
        #expect(result == value)
    }

    @Test(
        "Increasing positive zero returns positive zero",
        arguments: [
            "2",
            "3",
            "-2",
            "-3"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func increasingPositiveZeroReturnsPositiveZero(percentage: String) throws {
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let result: Decimal128 = Decimal128.zero.increasing(by: percentage)
        #expect(result == Decimal128.zero)
        #expect(result.sign == .plus)
    }
}

// MARK: - Signaling NaN

extension Decimal128IncreasableTests {
    @Test(
        "Increasing by signaling NaN returns NaN",
        arguments: [
            "10",
            "-10"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func increasingBySignalingNaNReturnsNaN(value: String) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let result: Decimal128 = value.increasing(by: Decimal128.signalingNaN)
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }

    @Test(
        "Increasing signaling NaN returns NaN",
        arguments: [
            "2",
            "-2"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func increasingSignalingNaNReturnsNaN(percentage: String) throws {
        let percentage: Decimal128 = try #require(Decimal128(percentage))
        let result: Decimal128 = Decimal128.signalingNaN.increasing(by: percentage)
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }
}
