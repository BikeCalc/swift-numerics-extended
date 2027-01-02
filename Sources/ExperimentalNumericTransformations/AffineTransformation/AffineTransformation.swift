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
    /// The key identifying an affine transformation.
    internal enum CodingKeys: String, CodingKey {
        /// The parameters of this transformation.
        case affine = "aff"
    }

    /// The coefficient and constant used to encode and decode this transformation.
    private enum NestedCodingKeys: String, CodingKey {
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
    internal var inverseDescription: String {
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
where Coefficient: Decodable, Constant: Decodable {
    /// Decodes an affine transformation from its tagged representation.
    ///
    /// - Parameter decoder: The decoder containing the transformation.
    /// - Throws: A decoding error if the tag or a required parameter is missing or invalid.
    public init(from decoder: any Decoder) throws {
        let container: KeyedDecodingContainer<Self.CodingKeys> = try decoder.container(
            keyedBy: Self.CodingKeys.self
        )
        let nestedContainer: KeyedDecodingContainer<Self.NestedCodingKeys> = try container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .affine
        )
        self.coefficient = try nestedContainer.decode(Coefficient.self, forKey: .coefficient)
        self.constant = try nestedContainer.decode(Constant.self, forKey: .constant)
    }
}

// MARK: - Encodable

extension AffineTransformation: Encodable
where Coefficient: Encodable, Constant: Encodable {
    /// Encodes the parameters under the affine transformation tag.
    ///
    /// - Parameter encoder: The encoder receiving the transformation.
    /// - Throws: An encoding error if a parameter cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container: KeyedEncodingContainer<Self.CodingKeys> = encoder.container(
            keyedBy: Self.CodingKeys.self
        )
        var nestedContainer: KeyedEncodingContainer<Self.NestedCodingKeys> = container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .affine
        )
        try nestedContainer.encode(self.coefficient, forKey: .coefficient)
        try nestedContainer.encode(self.constant, forKey: .constant)
    }
}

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
        return self.resolved(as: Value.self).inverseApplied(at: input)
    }
}

// MARK: - MathematicalTransformation

extension AffineTransformation: MathematicalTransformation {
    public func linearity<Value>(as type: Value.Type) -> Linearity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.resolved(as: type).linearity
    }

    public func monotonicity<Value>(as type: Value.Type) -> Monotonicity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.resolved(as: type).monotonicity
    }

    /// Applies the affine transformation to the specified input.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The product of the coefficient and the input plus the constant.
    public func applied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.resolved(as: Value.self).applied(at: input)
    }
}

// MARK: - ResolvableTransformation

extension AffineTransformation: ResolvableTransformation {
    /// Evaluates both parameters once in the specified floating-point type.
    ///
    /// - Parameter type: The floating-point type used to evaluate the coefficient and constant.
    /// - Returns: An affine transformation that reuses the evaluated parameters.
    @inlinable
    public func resolved<Value>(as type: Value.Type) -> ResolvedTransformation<Value>
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return .init(
            .affine(
                coefficient: self.coefficient.evaluated(as: type),
                constant: self.constant.evaluated(as: type)
            )
        )
    }
}

// MARK: - Sendable

extension AffineTransformation: Sendable
where Coefficient: Sendable, Constant: Sendable {}
