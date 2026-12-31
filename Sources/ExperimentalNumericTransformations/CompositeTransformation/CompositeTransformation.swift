// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols

/// A transformation that applies two transformations in sequence.
///
/// The inner transformation is applied first, followed by the outer transformation.
/// When both transformations are invertible, inverse application reverses their order.
///
/// For example:
///
/// ```swift
/// let shift = AffineTransformation(constant: 3)
/// let scale = LinearTransformation(coefficient: 2)
/// print(shift.followed(by: scale).applied(at: 4.0))
/// // Prints "14.0"
/// ```
internal struct CompositeTransformation<Inner, Outer>
where Inner: MathematicalTransformation, Outer: MathematicalTransformation {
    /// The key identifying a composite transformation.
    internal enum CodingKeys: String, CodingKey {
        /// The parameters of this transformation.
        case composite = "comp"
    }

    /// The inner and outer transformations used to encode and decode this transformation.
    private enum NestedCodingKeys: String, CodingKey {
        /// The transformation applied to the original input.
        case inner = "inn"

        /// The transformation applied to the result of the inner transformation.
        case outer = "out"
    }

    /// The transformation applied to the original input.
    internal let inner: Inner

    /// The transformation applied to the intermediate result.
    internal let outer: Outer

    /// Creates a composition without evaluating either transformation.
    ///
    /// - Parameters:
    ///   - inner: The transformation to apply first.
    ///   - outer: The transformation to apply second.
    internal init(
        inner: Inner,
        outer: Outer
    ) {
        self.inner = inner
        self.outer = outer
    }
}

// MARK: - BitwiseCopyable

extension CompositeTransformation: BitwiseCopyable
where Inner: BitwiseCopyable, Outer: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension CompositeTransformation: CustomDebugStringConvertible {
    /// A textual representation of the composition suitable for debugging.
    internal var debugDescription: String {
        let inner: String = .init(reflecting: self.inner)
        let outer: String = .init(reflecting: self.outer)
        return "\(Self.self)(inner: \(inner), outer: \(outer))"
    }
}

// MARK: - CustomInverseStringConvertible

extension CompositeTransformation: CustomInverseStringConvertible
where Inner: InvertibleTransformation, Outer: InvertibleTransformation {
    /// The inverse transformations in application order.
    internal var inverseDescription: String {
        return "\(self.outer.inverse) → \(self.inner.inverse)"
    }
}

// MARK: - CustomStringConvertible

extension CompositeTransformation: CustomStringConvertible {
    /// The transformations in application order.
    internal var description: String {
        return "\(self.inner) → \(self.outer)"
    }
}

// MARK: - Decodable

extension CompositeTransformation: Decodable
where Inner: Decodable, Outer: Decodable {
    /// Decodes a composite transformation from its tagged representation.
    ///
    /// - Parameter decoder: The decoder containing the transformation.
    /// - Throws: A decoding error if the tag or a required parameter is missing or invalid.
    internal init(from decoder: any Decoder) throws {
        let container: KeyedDecodingContainer<Self.CodingKeys> = try decoder.container(
            keyedBy: Self.CodingKeys.self
        )
        let nestedContainer: KeyedDecodingContainer<Self.NestedCodingKeys> = try container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .composite
        )
        self.inner = try nestedContainer.decode(Inner.self, forKey: .inner)
        self.outer = try nestedContainer.decode(Outer.self, forKey: .outer)
    }
}

// MARK: - Encodable

extension CompositeTransformation: Encodable
where Inner: Encodable, Outer: Encodable {
    /// Encodes the parameters under the composite transformation tag.
    ///
    /// - Parameter encoder: The encoder receiving the transformation.
    /// - Throws: An encoding error if a parameter cannot be encoded.
    internal func encode(to encoder: any Encoder) throws {
        var container: KeyedEncodingContainer<Self.CodingKeys> = encoder.container(
            keyedBy: Self.CodingKeys.self
        )
        var nestedContainer: KeyedEncodingContainer<Self.NestedCodingKeys> = container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .composite
        )
        try nestedContainer.encode(self.inner, forKey: .inner)
        try nestedContainer.encode(self.outer, forKey: .outer)
    }
}

// MARK: - Equatable

extension CompositeTransformation: Equatable
where Inner: Equatable, Outer: Equatable {}

// MARK: - Hashable

extension CompositeTransformation: Hashable
where Inner: Hashable, Outer: Hashable {}

// MARK: - InvertibleTransformation

extension CompositeTransformation: InvertibleTransformation
where Inner: InvertibleTransformation, Outer: InvertibleTransformation {
    internal typealias Inverse = InverseTransformation<Self>

    /// The deferred inverse of this composition.
    internal var inverse: Self.Inverse {
        return .init(self)
    }

    /// Applies the two inverses in reverse order.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The result of applying the outer inverse followed by the inner inverse.
    internal func inverseApplied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.inner.inverseApplied(at: self.outer.inverseApplied(at: input))
    }
}

// MARK: - MathematicalTransformation

extension CompositeTransformation: MathematicalTransformation {
    internal func injectivity<Value>(as type: Value.Type) -> Injectivity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        if self.inner is IdentityTransformation {
            return self.outer.injectivity(as: type)
        }

        if self.outer is IdentityTransformation {
            return self.inner.injectivity(as: type)
        }

        guard let inner: Injectivity = self.inner.injectivity(as: type) else {
            return nil
        }

        if inner == .noninjective {
            return .noninjective
        }

        // A noninjective outer mapping can still be injective on the image of the inner mapping.
        if self.outer.injectivity(as: type) == .injective {
            return .injective
        }

        return self.outer.monotonicity(as: type) == .constant ? .noninjective : nil
    }

    internal func linearity<Value>(as type: Value.Type) -> Linearity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        if self.inner is IdentityTransformation {
            return self.outer.linearity(as: type)
        }

        if self.outer is IdentityTransformation {
            return self.inner.linearity(as: type)
        }

        switch (self.inner.linearity(as: type), self.outer.linearity(as: type)) {
        case (.linear, .linear):
            return .linear
        case (.linear, .affine):
            return .affine
        case (.affine, .linear):
            switch self.outer.monotonicity(as: type) {
            case .constant:
                return .linear
            case .strictlyIncreasing, .strictlyDecreasing:
                return .affine
            default:
                return nil
            }
        default:
            // Two offsets can cancel. The classifications alone cannot determine the result.
            return nil
        }
    }

    internal func monotonicity<Value>(as type: Value.Type) -> Monotonicity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        if self.inner is IdentityTransformation {
            return self.outer.monotonicity(as: type)
        }

        if self.outer is IdentityTransformation {
            return self.inner.monotonicity(as: type)
        }

        guard let inner: Monotonicity = self.inner.monotonicity(as: type),
            let outer: Monotonicity = self.outer.monotonicity(as: type)
        else {
            return nil
        }

        switch (inner, outer) {
        case (.constant, _), (_, .constant):
            return .constant
        case (_, .strictlyIncreasing):
            return inner
        case (.strictlyIncreasing, .strictlyDecreasing):
            return .strictlyDecreasing
        case (.strictlyDecreasing, .strictlyDecreasing):
            return .strictlyIncreasing
        case (.nondecreasing, .strictlyDecreasing):
            return .nonincreasing
        case (.nonincreasing, .strictlyDecreasing):
            return .nondecreasing
        case (.nonmonotonic, .strictlyDecreasing):
            return .nonmonotonic
        default:
            return nil
        }
    }

    /// Applies the two transformations in order using the input type throughout.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The result of applying the outer transformation to the result of the inner transformation.
    internal func applied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.outer.applied(at: self.inner.applied(at: input))
    }
}

// MARK: - ResolvableTransformation

extension CompositeTransformation: ResolvableTransformation
where Inner: ResolvableTransformation, Outer: ResolvableTransformation {
    /// Resolves this composite transformation in the specified floating-point type.
    ///
    /// - Parameter type: The floating-point type used for application.
    /// - Returns: A transformation that reuses its resolved parameters.
    internal func resolved<Value>(as type: Value.Type) -> ResolvedTransformation<Value>
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return .init(
            .composite(
                inner: self.inner.resolved(as: type).structuredTransformation,
                outer: self.outer.resolved(as: type).structuredTransformation
            )
        )
    }
}

// MARK: - Sendable

extension CompositeTransformation: Sendable
where Inner: Sendable, Outer: Sendable {}
