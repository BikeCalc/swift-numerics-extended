// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols

/// An identity transformation that returns its input unchanged.
public struct IdentityTransformation {
    /// The identifier used to encode and decode the identity transformation.
    private enum Name: String, Codable {
        /// The identity mapping.
        case identity = "id"
    }

    /// Creates an identity transformation.
    public init() {}
}

// MARK: - BitwiseCopyable

extension IdentityTransformation: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension IdentityTransformation: CustomDebugStringConvertible {
    /// A textual representation of this transformation suitable for debugging.
    public var debugDescription: String {
        return "\(Self.self)()"
    }
}

// MARK: - CustomInverseStringConvertible

extension IdentityTransformation: CustomInverseStringConvertible {
    /// A textual representation of the inverse in function notation.
    internal var inverseDescription: String {
        return "f⁻¹(x) = x"
    }
}

// MARK: - CustomStringConvertible

extension IdentityTransformation: CustomStringConvertible {
    /// A textual representation of this transformation in function notation.
    public var description: String {
        return "f(x) = x"
    }
}

// MARK: - Decodable

extension IdentityTransformation: Decodable {
    /// Decodes an identity transformation from its identifier.
    ///
    /// - Parameter decoder: The decoder containing the identifier.
    /// - Throws: A decoding error if the value is not the string `"id"`.
    public init(from decoder: any Decoder) throws {
        let container: any SingleValueDecodingContainer = try decoder.singleValueContainer()
        _ = try container.decode(Self.Name.self)
    }
}

// MARK: - Encodable

extension IdentityTransformation: Encodable {
    /// Encodes the identity transformation as the string `"id"`.
    ///
    /// - Parameter encoder: The encoder receiving the identifier.
    /// - Throws: An encoding error if the identifier cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container: any SingleValueEncodingContainer = encoder.singleValueContainer()
        try container.encode(Self.Name.identity)
    }
}

// MARK: - Equatable

extension IdentityTransformation: Equatable {}

// MARK: - Hashable

extension IdentityTransformation: Hashable {}

// MARK: - InvertibleTransformation

extension IdentityTransformation: InvertibleTransformation {
    public typealias Inverse = Self

    /// The identity transformation is its own inverse.
    public var inverse: Self.Inverse {
        return self
    }

    /// Applies the inverse identity transformation to the specified input.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The input unchanged.
    public func inverseApplied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return input
    }
}

// MARK: - MathematicalTransformation

extension IdentityTransformation: MathematicalTransformation {
    public func linearity<Value>(as type: Value.Type) -> Linearity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return .linear
    }

    public func monotonicity<Value>(as type: Value.Type) -> Monotonicity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return .strictlyIncreasing
    }

    /// Applies the identity transformation to the specified input.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The input unchanged.
    public func applied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return input
    }
}

// MARK: - ResolvableTransformation

extension IdentityTransformation: ResolvableTransformation {
    /// Resolves this identity transformation in the specified floating-point type.
    ///
    /// - Parameter type: The floating-point type used for application.
    /// - Returns: A transformation that reuses its resolved parameters.
    @inlinable
    public func resolved<Value>(as type: Value.Type) -> ResolvedTransformation<Value>
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return .init(.identity)
    }
}

// MARK: - Sendable

extension IdentityTransformation: Sendable {}
