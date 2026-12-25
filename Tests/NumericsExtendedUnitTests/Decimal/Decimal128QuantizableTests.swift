// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import NumericsExtendedTestSupport
import Testing

@testable import NumericsExtended

@Suite("Decimal128 Quantizable Tests")
internal struct Decimal128QuantizableTests {
    internal init() {}

    private static let quantizationArguments: Array<(String, String, String)> = [
        ("1.25", "0.1", "1.2"),
        ("-1.25", "0.1", "-1.2"),
        ("1.35", "0.1", "1.4"),
        ("-1.35", "0.1", "-1.4"),
        ("1.2", "1.20", "1.20"),
        ("-1.2", "1.20", "-1.20"),
        ("1250", "1E2", "12E2"),
        ("-1250", "1E2", "-12E2")
    ]

    private static let roundingArguments: Array<(String, String, FloatingPointRoundingRule, String)> = [
        ("1.25", "0.1", .toNearestOrAwayFromZero, "1.3"),
        ("-1.25", "0.1", .toNearestOrAwayFromZero, "-1.3"),
        ("1.25", "0.1", .toNearestOrEven, "1.2"),
        ("-1.29", "0.1", .towardZero, "-1.2"),
        ("1.21", "0.1", .awayFromZero, "1.3"),
        ("1.21", "0.1", .down, "1.2"),
        ("-1.21", "0.1", .down, "-1.3"),
        ("-1.21", "0.1", .up, "-1.2"),
        ("1.21", "0.1", .up, "1.3")
    ]

    @Test(
        "Quantum",
        arguments: [
            ("1.2", "0.1"),
            ("1.20", "0.01"),
            ("-1.20", "0.01"),
            ("1200", "1"),
            ("12E2", "1E2")
        ] as Array<(String, String)>
    )
    @available(anyAppleOS 26.0, *)
    internal func quantum(
        value: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.quantum
        #expect(result == expected)
    }

    @Test(
        "Has same quantum",
        arguments: [
            ("1.2", "1.20", false),
            ("1.2", "-3.4", true),
            ("1200", "12E2", false),
            ("12E2", "1E2", true)
        ] as Array<(String, String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func hasSameQuantum(
        value: String,
        other: String,
        expected: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let other: Decimal128 = try #require(Decimal128(other))
        let result: Bool = value.hasSameQuantum(as: other)
        #expect(result == expected)
    }

    @Test(
        "Quantized by succeeds",
        arguments: Self.quantizationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func quantizedBySucceeds(
        value: String,
        other: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let other: Decimal128 = try #require(Decimal128(other))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = genericQuantized(value, by: other)
        #expect(result == expected)
        #expect(result.hasSameQuantum(as: other) == true)
    }

    @Test(
        "Quantize by succeeds",
        arguments: Self.quantizationArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func quantizeBySucceeds(
        value: String,
        other: String,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let other: Decimal128 = try #require(Decimal128(other))
        let expected: Decimal128 = try #require(Decimal128(expected))
        var result: Decimal128 = value
        genericQuantize(&result, by: other)
        #expect(result == expected)
        #expect(result.hasSameQuantum(as: other) == true)
    }

    @Test(
        "Quantized by rounding succeeds",
        arguments: Self.roundingArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func quantizedByRoundingSucceeds(
        value: String,
        other: String,
        rule: FloatingPointRoundingRule,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let other: Decimal128 = try #require(Decimal128(other))
        let expected: Decimal128 = try #require(Decimal128(expected))
        let result: Decimal128 = value.quantized(by: other, rounding: rule)
        #expect(result == expected)
        #expect(result.hasSameQuantum(as: other) == true)
    }

    @Test(
        "Quantize by rounding succeeds",
        arguments: Self.roundingArguments
    )
    @available(anyAppleOS 26.0, *)
    internal func quantizeByRoundingSucceeds(
        value: String,
        other: String,
        rule: FloatingPointRoundingRule,
        expected: String
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let other: Decimal128 = try #require(Decimal128(other))
        let expected: Decimal128 = try #require(Decimal128(expected))
        var result: Decimal128 = value
        genericQuantize(&result, by: other, rounding: rule)
        #expect(result == expected)
        #expect(result.hasSameQuantum(as: other) == true)
    }
}

// MARK: - NaN

extension Decimal128QuantizableTests {
    @Test("NaN has a NaN quantum")
    @available(anyAppleOS 26.0, *)
    internal func nanHasNaNQuantum() {
        let result: Decimal128 = Decimal128.nan.quantum
        #expect(result.isNaN == true)
    }

    @Test(
        "Quantization with NaN returns NaN",
        arguments: [
            ("nan", "1", false),
            ("1", "nan", false),
            ("nan", "nan", true)
        ] as Array<(String, String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func quantizationWithNaNReturnsNaN(
        value: String,
        other: String,
        sameQuantum: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let other: Decimal128 = try #require(Decimal128(other))
        #expect(value.hasSameQuantum(as: other) == sameQuantum)
        let result: Decimal128 = genericQuantized(value, by: other)
        #expect(result.isNaN == true)
    }
}

// MARK: - Negative Infinity

extension Decimal128QuantizableTests {
    @Test("Negative infinity has an infinite quantum")
    @available(anyAppleOS 26.0, *)
    internal func negativeInfinityHasAnInfiniteQuantum() {
        let result: Decimal128 = Decimal128.negativeInfinity.quantum
        #expect(result == .infinity)
    }

    @Test(
        "Quantizing negative infinity by infinity preserves its sign",
        arguments: [
            .negativeInfinity,
            .infinity
        ] as Array<Decimal128>
    )
    @available(anyAppleOS 26.0, *)
    internal func quantizingNegativeInfinityByInfinityPreservesItsSign(other: Decimal128) {
        let result: Decimal128 = genericQuantized(.negativeInfinity, by: other)
        #expect(result == .negativeInfinity)
    }

    @Test(
        "Quantization with negative infinity and a finite value returns NaN",
        arguments: [
            (.negativeInfinity, 1),
            (1, .negativeInfinity)
        ] as Array<(Decimal128, Decimal128)>
    )
    @available(anyAppleOS 26.0, *)
    internal func quantizationWithNegativeInfinityAndAFiniteValueReturnsNaN(
        value: Decimal128,
        other: Decimal128
    ) {
        let result: Decimal128 = genericQuantized(value, by: other)
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }
}

// MARK: - Negative Zero

extension Decimal128QuantizableTests {
    @Test(
        "Quantizing negative zero preserves its sign",
        arguments: [
            "0.01",
            "1",
            "1E2"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func quantizingNegativeZeroPreservesItsSign(other: String) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let result: Decimal128 = genericQuantized(.negativeZero, by: other)
        #expect(result.isZero == true)
        #expect(result.sign == .minus)
        #expect(result.hasSameQuantum(as: other) == true)
    }
}

// MARK: - Positive Infinity

extension Decimal128QuantizableTests {
    @Test("Positive infinity has an infinite quantum")
    @available(anyAppleOS 26.0, *)
    internal func positiveInfinityHasAnInfiniteQuantum() {
        let result: Decimal128 = Decimal128.infinity.quantum
        #expect(result == .infinity)
    }

    @Test(
        "Quantizing positive infinity by infinity preserves its sign",
        arguments: [
            .negativeInfinity,
            .infinity
        ] as Array<Decimal128>
    )
    @available(anyAppleOS 26.0, *)
    internal func quantizingPositiveInfinityByInfinityPreservesItsSign(other: Decimal128) {
        let result: Decimal128 = genericQuantized(.infinity, by: other)
        #expect(result == .infinity)
    }

    @Test(
        "Quantization with positive infinity and a finite value returns NaN",
        arguments: [
            (.infinity, 1),
            (1, .infinity)
        ] as Array<(Decimal128, Decimal128)>
    )
    @available(anyAppleOS 26.0, *)
    internal func quantizationWithPositiveInfinityAndAFiniteValueReturnsNaN(
        value: Decimal128,
        other: Decimal128
    ) {
        let result: Decimal128 = genericQuantized(value, by: other)
        #expect(result.isNaN == true)
    }
}

// MARK: - Positive Zero

extension Decimal128QuantizableTests {
    @Test(
        "Quantizing positive zero preserves its sign",
        arguments: [
            "0.01",
            "1",
            "1E2"
        ] as Array<String>
    )
    @available(anyAppleOS 26.0, *)
    internal func quantizingPositiveZeroPreservesItsSign(other: String) throws {
        let other: Decimal128 = try #require(Decimal128(other))
        let result: Decimal128 = genericQuantized(.zero, by: other)
        #expect(result.isZero == true)
        #expect(result.sign == .plus)
        #expect(result.hasSameQuantum(as: other) == true)
    }
}

// MARK: - Signaling NaN

extension Decimal128QuantizableTests {
    @Test("Signaling NaN has a NaN quantum")
    @available(anyAppleOS 26.0, *)
    internal func signalingNaNHasNaNQuantum() {
        let result: Decimal128 = Decimal128.signalingNaN.quantum
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }

    @Test(
        "Quantization with signaling NaN returns NaN",
        arguments: [
            ("snan", "1", false),
            ("1", "snan", false),
            ("snan", "snan", true)
        ] as Array<(String, String, Bool)>
    )
    @available(anyAppleOS 26.0, *)
    internal func quantizationWithSignalingNaNReturnsNaN(
        value: String,
        other: String,
        sameQuantum: Bool
    ) throws {
        let value: Decimal128 = try #require(Decimal128(value))
        let other: Decimal128 = try #require(Decimal128(other))
        #expect(value.hasSameQuantum(as: other) == sameQuantum)
        let result: Decimal128 = genericQuantized(value, by: other)
        #expect(result.isNaN == true)
        #expect(result.isSignalingNaN == false)
    }
}
