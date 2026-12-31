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

extension Int8: Addable {
    public typealias Addend = Self

    public typealias Sum = Self
}

// MARK: - Divisible

extension Int8: Divisible {
    public typealias Divisor = Self

    public typealias Quotient = Self

    public typealias RemainderDivisor = Self

    public typealias Remainder = Self
}

// MARK: - Invertible

extension Int8: Invertible {
    public typealias Reciprocal = Self
}

// MARK: - MathematicalExpression

extension Int8: MathematicalExpression {}

// MARK: - Multipliable

extension Int8: Multipliable {
    public typealias Multiplier = Self

    public typealias Product = Self
}

// MARK: - Negateable

extension Int8: Negateable {}

// MARK: - Raisable

extension Int8: Raisable {
    public typealias Exponent = Self

    public typealias Power = Self
}

// MARK: - ReportableAsOverflow

extension Int8: ReportableAsOverflow {}

// MARK: - RepresentableByZero

extension Int8: RepresentableByZero {}

// MARK: - Subtractable

extension Int8: Subtractable {
    public typealias Subtrahend = Self

    public typealias Difference = Self
}
