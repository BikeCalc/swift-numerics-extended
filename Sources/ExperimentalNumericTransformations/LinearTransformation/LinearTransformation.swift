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
    /// The key identifying a linear transformation.
    internal enum CodingKeys: String, CodingKey {
        /// The parameters of this transformation.
        case linear = "lin"
    }

    /// The coefficient used to encode and decode this transformation.
    private enum NestedCodingKeys: String, CodingKey {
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
    internal var inverseDescription: String {
        let coefficient: String = self.coefficient.parameterDescription
        return "f⁻¹(x) = x / \(coefficient)"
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
where Coefficient: Decodable {
    /// Decodes a linear transformation from its tagged representation.
    ///
    /// - Parameter decoder: The decoder containing the transformation.
    /// - Throws: A decoding error if the tag or a required parameter is missing or invalid.
    public init(from decoder: any Decoder) throws {
        let container: KeyedDecodingContainer<Self.CodingKeys> = try decoder.container(
            keyedBy: Self.CodingKeys.self
        )
        let nestedContainer: KeyedDecodingContainer<Self.NestedCodingKeys> = try container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .linear
        )
        self.coefficient = try nestedContainer.decode(Coefficient.self, forKey: .coefficient)
    }
}

// MARK: - Encodable

extension LinearTransformation: Encodable
where Coefficient: Encodable {
    /// Encodes the parameters under the linear transformation tag.
    ///
    /// - Parameter encoder: The encoder receiving the transformation.
    /// - Throws: An encoding error if a parameter cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container: KeyedEncodingContainer<Self.CodingKeys> = encoder.container(
            keyedBy: Self.CodingKeys.self
        )
        var nestedContainer: KeyedEncodingContainer<Self.NestedCodingKeys> = container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .linear
        )
        try nestedContainer.encode(self.coefficient, forKey: .coefficient)
    }
}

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
