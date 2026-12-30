// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols
import StandardNumericTypes

/// An affine transformation that multiplies its input by a coefficient and adds a constant.
public struct AffineTransformation<Coefficient, Constant>
where Coefficient: MathematicalExpression, Constant: MathematicalExpression {
    /// The keys used to encode and decode this transformation.
    private enum CodingKeys: String, CodingKey {
        /// The coefficient that multiplies the input.
        case coefficient = "coef"

        /// The constant added to the scaled input.
        case constant = "cons"
    }

    /// The expression that scales the input.
    public let coefficient: Coefficient

    /// The expression added to the scaled input.
    public let constant: Constant

    /// Creates an affine transformation with the specified coefficient and constant.
    ///
    /// - Parameters:
    ///   - coefficient: The expression that scales the input.
    ///   - constant: The expression added to the scaled input.
    public init(
        coefficient: Coefficient,
        constant: Constant
    ) {
        self.coefficient = coefficient
        self.constant = constant
    }

    /// Creates an affine transformation with a coefficient of one and the specified constant.
    ///
    /// - Parameter constant: The expression added to the input.
    public init(constant: Constant)
    where Coefficient == Int {
        self.init(coefficient: 1, constant: constant)
    }
}

// MARK: - BitwiseCopyable

extension AffineTransformation: BitwiseCopyable
where Coefficient: BitwiseCopyable, Constant: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension AffineTransformation: CustomDebugStringConvertible {
    /// A textual representation of this transformation suitable for debugging.
    public var debugDescription: String {
        let coefficient: String = .init(reflecting: self.coefficient)
        let constant: String = .init(reflecting: self.constant)
        return "\(Self.self)(coefficient: \(coefficient), constant: \(constant))"
    }
}

// MARK: - CustomInverseStringConvertible

extension AffineTransformation: CustomInverseStringConvertible {
    /// A textual representation of the inverse in function notation.
    package var inverseDescription: String {
        let coefficient: String = self.coefficient.parameterDescription
        let constant: String = self.constant.parameterDescription
        return "f⁻¹(x) = (x - \(constant)) / \(coefficient)"
    }
}

// MARK: - CustomStringConvertible

extension AffineTransformation: CustomStringConvertible {
    /// A textual representation of this transformation in function notation.
    public var description: String {
        let coefficient: String = self.coefficient.parameterDescription
        let constant: String = self.constant.parameterDescription
        return "f(x) = \(coefficient) * x + \(constant)"
    }
}

// MARK: - Decodable

extension AffineTransformation: Decodable
where Coefficient: Decodable, Constant: Decodable {}

// MARK: - Encodable

extension AffineTransformation: Encodable
where Coefficient: Encodable, Constant: Encodable {}

// MARK: - Equatable

extension AffineTransformation: Equatable
where Coefficient: Equatable, Constant: Equatable {}

// MARK: - Hashable

extension AffineTransformation: Hashable
where Coefficient: Hashable, Constant: Hashable {}

// MARK: - InvertibleTransformation

extension AffineTransformation: InvertibleTransformation {
    public typealias Inverse = InverseTransformation<Self>

    /// The inverse of this transformation without evaluating its parameters.
    public var inverse: Self.Inverse {
        return .init(self)
    }

    /// Applies the inverse affine transformation to the specified input.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The difference between the input and the constant divided by the coefficient, or `NaN` if the
    ///   evaluated coefficient is zero or either evaluated parameter is nonfinite.
    public func inverseApplied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        let coefficient: Value = self.coefficient.evaluated(as: Value.self)
        let constant: Value = self.constant.evaluated(as: Value.self)

        guard coefficient.isFinite, coefficient != 0, constant.isFinite else {
            return .nan
        }

        if constant.isZero == true {
            return input / coefficient
        }

        return (input - constant) / coefficient
    }
}

// MARK: - MathematicalTransformation

extension AffineTransformation: MathematicalTransformation {
    /// Applies the affine transformation to the specified input.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The product of the coefficient and the input plus the constant.
    public func applied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        let coefficient: Value = self.coefficient.evaluated(as: Value.self)
        let constant: Value = self.constant.evaluated(as: Value.self)

        if constant.isZero == true {
            return coefficient * input
        }

        return coefficient * input + constant
    }

    public func linearity<Value>(as type: Value.Type) -> Linearity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        let coefficient: Value = self.coefficient.evaluated(as: type)
        let constant: Value = self.constant.evaluated(as: type)

        guard coefficient.isFinite == true, constant.isFinite == true else {
            return nil
        }

        return constant == 0 ? .linear : .affine
    }

    public func monotonicity<Value>(as type: Value.Type) -> Monotonicity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        let constant: Value = self.constant.evaluated(as: type)

        guard constant.isFinite == true else {
            return nil
        }

        let linear: LinearTransformation<Coefficient> = .init(coefficient: self.coefficient)
        return linear.monotonicity(as: type)
    }
}

// MARK: - Sendable

extension AffineTransformation: Sendable
where Coefficient: Sendable, Constant: Sendable {}
