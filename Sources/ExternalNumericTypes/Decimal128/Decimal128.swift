// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols
import StandardNumericProtocols

// MARK: - Addable

@available(anyAppleOS 26.0, *)
extension Decimal128: Addable {
    public typealias Addend = Self

    public typealias Sum = Self
}

// MARK: - DecimalFloatingPoint

@available(anyAppleOS 26.0, *)
extension Decimal128: DecimalFloatingPoint {
    public static let significandDigitCount: Int = 34
}

// MARK: - Decreasable

@available(anyAppleOS 26.0, *)
extension Decimal128: Decreasable {}

// MARK: - Divisible

@available(anyAppleOS 26.0, *)
extension Decimal128: Divisible {
    public typealias Divisor = Self

    public typealias Quotient = Self

    public typealias RemainderDivisor = Self

    public typealias Remainder = Self

    public static func % (
        _ lhs: Self,
        _ rhs: Self.RemainderDivisor
    ) -> Self.Remainder {
        return lhs.truncatingRemainder(dividingBy: rhs)
    }
}

// MARK: - Increasable

@available(anyAppleOS 26.0, *)
extension Decimal128: Increasable {}

// MARK: - Invertible

@available(anyAppleOS 26.0, *)
extension Decimal128: Invertible {
    public typealias Reciprocal = Self
}

// MARK: - Multipliable

@available(anyAppleOS 26.0, *)
extension Decimal128: Multipliable {
    public typealias Multiplier = Self

    public typealias Product = Self
}

// MARK: - Negateable

@available(anyAppleOS 26.0, *)
extension Decimal128: Negateable {}

// MARK: - Raisable

@available(anyAppleOS 26.0, *)
extension Decimal128: Raisable {
    public typealias Exponent = Int

    public typealias Power = Self
}

// MARK: - RepresentableByInfinity

@available(anyAppleOS 26.0, *)
extension Decimal128: RepresentableByInfinity {}

// MARK: - RepresentableByNaN

@available(anyAppleOS 26.0, *)
extension Decimal128: RepresentableByNaN {}

// MARK: - RepresentableBySignalingNaN

@available(anyAppleOS 26.0, *)
extension Decimal128: RepresentableBySignalingNaN {}

// MARK: - RepresentableByZero

@available(anyAppleOS 26.0, *)
extension Decimal128: RepresentableByZero {}

// MARK: - Roundable

@available(anyAppleOS 26.0, *)
extension Decimal128: Roundable {
    public typealias DecimalPlace = UInt
}

// MARK: - Simplifiable

@available(anyAppleOS 26.0, *)
extension Decimal128: Simplifiable {}

// MARK: - Subtractable

@available(anyAppleOS 26.0, *)
extension Decimal128: Subtractable {
    public typealias Subtrahend = Self

    public typealias Difference = Self
}

// MARK: - Truncatable

@available(anyAppleOS 26.0, *)
extension Decimal128: Truncatable {}
