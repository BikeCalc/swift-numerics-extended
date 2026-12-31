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

extension UInt64: Addable {
    public typealias Addend = Self

    public typealias Sum = Self
}

// MARK: - Divisible

extension UInt64: Divisible {
    public typealias Divisor = Self

    public typealias Quotient = Self

    public typealias RemainderDivisor = Self

    public typealias Remainder = Self
}

// MARK: - Invertible

extension UInt64: Invertible {
    public typealias Reciprocal = Self
}

// MARK: - MathematicalExpression

extension UInt64: MathematicalExpression {}

// MARK: - Multipliable

extension UInt64: Multipliable {
    public typealias Multiplier = Self

    public typealias Product = Self
}

// MARK: - Raisable

extension UInt64: Raisable {
    public typealias Exponent = Self

    public typealias Power = Self
}

// MARK: - ReportableAsOverflow

extension UInt64: ReportableAsOverflow {}

// MARK: - RepresentableByZero

extension UInt64: RepresentableByZero {}

// MARK: - Subtractable

extension UInt64: Subtractable {
    public typealias Subtrahend = Self

    public typealias Difference = Self
}
