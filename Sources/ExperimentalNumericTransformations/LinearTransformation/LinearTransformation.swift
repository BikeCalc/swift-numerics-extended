// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols

/// A linear transformation that multiplies its input by a coefficient.
public struct LinearTransformation<Coefficient>
where Coefficient: MathematicalExpression {
    /// The keys used to encode and decode this transformation.
    private enum CodingKeys: String, CodingKey {
        /// The coefficient that multiplies the input.
        case coefficient = "coef"
    }

    /// The expression that scales the input.
    public let coefficient: Coefficient

    /// Creates a linear transformation with the specified coefficient.
    ///
    /// - Parameter coefficient: The expression that scales the input.
    public init(coefficient: Coefficient) {
        self.coefficient = coefficient
    }
}

// MARK: - BitwiseCopyable

extension LinearTransformation: BitwiseCopyable
where Coefficient: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension LinearTransformation: CustomDebugStringConvertible {
    /// A textual representation of this transformation suitable for debugging.
    public var debugDescription: String {
        let coefficient: String = .init(reflecting: self.coefficient)
        return "\(Self.self)(coefficient: \(coefficient))"
    }
}

// MARK: - CustomInverseStringConvertible

extension LinearTransformation: CustomInverseStringConvertible {
    /// A textual representation of the inverse in function notation.
    package var inverseDescription: String {
        return "f⁻¹(x) = x / \(self.coefficient.parameterDescription)"
    }
}

// MARK: - CustomStringConvertible

extension LinearTransformation: CustomStringConvertible {
    /// A textual representation of this transformation in function notation.
    public var description: String {
        let coefficient: String = self.coefficient.parameterDescription
        return "f(x) = \(coefficient) * x"
    }
}

// MARK: - Decodable

extension LinearTransformation: Decodable
where Coefficient: Decodable {}

// MARK: - Encodable

extension LinearTransformation: Encodable
where Coefficient: Encodable {}

// MARK: - Equatable

extension LinearTransformation: Equatable
where Coefficient: Equatable {}

// MARK: - Hashable

extension LinearTransformation: Hashable
where Coefficient: Hashable {}

// MARK: - InvertibleTransformation

extension LinearTransformation: InvertibleTransformation {
    public typealias Inverse = InverseTransformation<Self>

    /// The inverse of this transformation without evaluating its parameters.
    public var inverse: Self.Inverse {
        return .init(self)
    }

    /// Applies the inverse linear transformation to the specified input.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The input divided by the coefficient, or `NaN` if the evaluated coefficient is zero or nonfinite.
    public func inverseApplied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.resolved(as: Value.self).inverseApplied(at: input)
    }
}

// MARK: - MathematicalTransformation

extension LinearTransformation: MathematicalTransformation {
    public func linearity<Value>(as type: Value.Type) -> Linearity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.resolved(as: type).linearity
    }

    public func monotonicity<Value>(as type: Value.Type) -> Monotonicity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.resolved(as: type).monotonicity
    }

    /// Applies the linear transformation to the specified input.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The product of the coefficient and the input.
    public func applied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.resolved(as: Value.self).applied(at: input)
    }
}

// MARK: - ResolvableTransformation

extension LinearTransformation: ResolvableTransformation {
    /// Resolves this linear transformation in the specified floating-point type.
    ///
    /// - Parameter type: The floating-point type used for application.
    /// - Returns: A transformation that reuses its resolved parameters.
    @inlinable
    public func resolved<Value>(as type: Value.Type) -> ResolvedTransformation<Value>
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return .init(.linear(coefficient: self.coefficient.evaluated(as: type)))
    }
}

// MARK: - Sendable

extension LinearTransformation: Sendable
where Coefficient: Sendable {}
