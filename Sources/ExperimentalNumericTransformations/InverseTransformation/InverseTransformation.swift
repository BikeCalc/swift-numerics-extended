// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols

/// A deferred inverse that preserves the forward transformation and its parameters.
///
/// Creating the inverse does not evaluate the parameters. The input type determines whether
/// the inverse is defined when applied.
public struct InverseTransformation<Forward>
where Forward: InvertibleTransformation {
    /// The key identifying an inverse transformation.
    internal enum CodingKeys: String, CodingKey {
        /// The parameters of this transformation.
        case inverse = "inv"
    }

    /// The forward transformation used to encode and decode this transformation.
    private enum NestedCodingKeys: String, CodingKey {
        /// The forward transformation whose inverse is represented.
        case forward = "fwd"
    }

    /// The forward transformation.
    private let forward: Forward

    /// Creates a deferred inverse of the specified transformation.
    ///
    /// - Parameter forward: The transformation to invert.
    internal init(_ forward: Forward) {
        self.forward = forward
    }
}

// MARK: - BitwiseCopyable

extension InverseTransformation: BitwiseCopyable
where Forward: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension InverseTransformation: CustomDebugStringConvertible {
    /// A textual representation of this inverse suitable for debugging.
    public var debugDescription: String {
        let forward: String = .init(reflecting: self.forward)
        return "\(Self.self)(\(forward))"
    }
}

// MARK: - CustomInverseStringConvertible

extension InverseTransformation: CustomInverseStringConvertible {
    /// A textual representation of the forward transformation.
    internal var inverseDescription: String {
        return .init(describing: self.forward)
    }
}

// MARK: - CustomStringConvertible

extension InverseTransformation: CustomStringConvertible {
    /// A textual representation of this inverse in function notation.
    public var description: String {
        if let forward = self.forward as? any CustomInverseStringConvertible {
            return forward.inverseDescription
        }

        return "f⁻¹(x), where \(self.forward)"
    }
}

// MARK: - Decodable

extension InverseTransformation: Decodable
where Forward: Decodable {
    /// Decodes an inverse transformation from its tagged representation.
    ///
    /// - Parameter decoder: The decoder containing the transformation.
    /// - Throws: A decoding error if the tag or a required parameter is missing or invalid.
    public init(from decoder: any Decoder) throws {
        let container: KeyedDecodingContainer<Self.CodingKeys> = try decoder.container(
            keyedBy: Self.CodingKeys.self
        )
        let nestedContainer: KeyedDecodingContainer<Self.NestedCodingKeys> = try container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .inverse
        )
        self.forward = try nestedContainer.decode(Forward.self, forKey: .forward)
    }
}

// MARK: - Encodable

extension InverseTransformation: Encodable
where Forward: Encodable {
    /// Encodes the parameters under the inverse transformation tag.
    ///
    /// - Parameter encoder: The encoder receiving the transformation.
    /// - Throws: An encoding error if a parameter cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container: KeyedEncodingContainer<Self.CodingKeys> = encoder.container(
            keyedBy: Self.CodingKeys.self
        )
        var nestedContainer: KeyedEncodingContainer<Self.NestedCodingKeys> = container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .inverse
        )
        try nestedContainer.encode(self.forward, forKey: .forward)
    }
}

// MARK: - Equatable

extension InverseTransformation: Equatable
where Forward: Equatable {}

// MARK: - Hashable

extension InverseTransformation: Hashable
where Forward: Hashable {}

// MARK: - InvertibleTransformation

extension InverseTransformation: InvertibleTransformation {
    public typealias Inverse = Forward

    /// The forward transformation, recovered without evaluating its parameters.
    public var inverse: Self.Inverse {
        return self.forward
    }

    /// Applies the forward transformation to the specified input.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The result of applying the forward transformation.
    public func inverseApplied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.forward.applied(at: input)
    }
}

// MARK: - MathematicalTransformation

extension InverseTransformation: MathematicalTransformation {
    public func injectivity<Value>(as type: Value.Type) -> Injectivity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        // An inverse is injective on the forward transformation's image whenever it exists.
        return self.forward.injectivity(as: type) == .injective ? .injective : nil
    }

    public func linearity<Value>(as type: Value.Type) -> Linearity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        guard self.injectivity(as: type) == .injective else {
            return nil
        }

        return self.forward.linearity(as: type)
    }

    public func monotonicity<Value>(as type: Value.Type) -> Monotonicity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        guard let direction: Monotonicity = self.forward.monotonicity(as: type),
            direction.isStrict == true
        else {
            return nil
        }

        return direction
    }

    /// Applies the inverse of the forward transformation to the specified input.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The transformed value, or `NaN` if the evaluated parameters admit no inverse.
    public func applied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.forward.inverseApplied(at: input)
    }
}

// MARK: - ResolvableTransformation

extension InverseTransformation: ResolvableTransformation
where Forward: ResolvableTransformation {
    /// Resolves this inverse transformation in the specified floating-point type.
    ///
    /// - Parameter type: The floating-point type used for application.
    /// - Returns: A transformation that reuses its resolved parameters.
    public func resolved<Value>(as type: Value.Type) -> ResolvedTransformation<Value>
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.forward.resolved(as: type).inverse
    }
}

// MARK: - Sendable

extension InverseTransformation: Sendable
where Forward: Sendable {}
