// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import ExperimentalNumericProtocols

/// A transformation whose parameters have been evaluated in a specific floating-point type.
///
/// Use `resolved(as:)` to evaluate the parameters once and reuse them across multiple inputs.
/// Equality compares the transformation's structure and evaluated parameters.
public struct ResolvedTransformation<Value>
where Value: FloatingPoint {
    /// The operations and evaluated parameters in application order.
    @usableFromInline
    internal let structuredTransformation: StructuredTransformation<Value>

    /// Creates a transformation from its evaluated structure.
    ///
    /// - Parameter structuredTransformation: The operations and evaluated parameters.
    @inlinable
    internal init(_ structuredTransformation: StructuredTransformation<Value>) {
        self.structuredTransformation = structuredTransformation
    }

    /// The transformation that applies the inverse mapping.
    ///
    /// Inverting an inverse restores the forward transformation.
    public var inverse: Self {
        switch self.structuredTransformation {
        case .identity:
            return self
        case .inverse(let forward):
            return .init(forward)
        default:
            return .init(.inverse(self.structuredTransformation))
        }
    }

    /// The injectivity of the transformation, if known.
    @inlinable
    public var injectivity: Injectivity? {
        return self.structuredTransformation.injectivity
    }

    /// The linearity of the transformation, if known.
    @inlinable
    public var linearity: Linearity? {
        return self.structuredTransformation.linearity
    }

    /// The monotonicity of the transformation, if known.
    @inlinable
    public var monotonicity: Monotonicity? {
        return self.structuredTransformation.monotonicity
    }

    /// Applies the transformation using the evaluated parameters.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The transformed value.
    @inlinable
    public func applied(at input: Value) -> Value {
        return self.structuredTransformation.applied(at: input)
    }

    /// Applies the inverse using the evaluated parameters.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The transformed value, or `NaN` if the inverse is undefined.
    @inlinable
    public func inverseApplied(at input: Value) -> Value {
        return self.structuredTransformation.inverseApplied(at: input)
    }
}

// MARK: - CustomDebugStringConvertible

extension ResolvedTransformation: CustomDebugStringConvertible {
    /// A textual representation of the transformation suitable for debugging.
    public var debugDescription: String {
        let transformation: String = .init(reflecting: self.structuredTransformation)
        return "\(Self.self)(\(transformation))"
    }
}

// MARK: - CustomStringConvertible

extension ResolvedTransformation: CustomStringConvertible {
    /// A textual representation of the transformation using its evaluated parameters.
    public var description: String {
        return self.structuredTransformation.description
    }
}

// MARK: - Equatable

extension ResolvedTransformation: Equatable {
    /// Returns a Boolean value indicating whether the structures and evaluated parameters are equal.
    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        return lhs.structuredTransformation == rhs.structuredTransformation
    }
}

// MARK: - Sendable

extension ResolvedTransformation: Sendable
where Value: Sendable {}
