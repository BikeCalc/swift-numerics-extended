// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols

/// A deferred inverse that preserves the original transformation and its parameters.
///
/// Creating the inverse does not evaluate the parameters. The input type determines whether
/// the inverse is defined when applied.
public struct InverseTransformation<Transformation>
where Transformation: InvertibleTransformation {
    /// The key used to encode and decode the original transformation.
    private enum CodingKeys: String, CodingKey {
        /// The original transformation whose inverse is represented.
        case transformation = "tran"
    }

    /// The original transformation.
    private let transformation: Transformation

    /// Creates a deferred inverse of the specified transformation.
    ///
    /// - Parameter transformation: The transformation to invert.
    internal init(_ transformation: Transformation) {
        self.transformation = transformation
    }
}

// MARK: - BitwiseCopyable

extension InverseTransformation: BitwiseCopyable
where Transformation: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension InverseTransformation: CustomDebugStringConvertible {
    /// A textual representation of this inverse suitable for debugging.
    public var debugDescription: String {
        let transformation: String = .init(reflecting: self.transformation)
        return "\(Self.self)(\(transformation))"
    }
}

// MARK: - CustomInverseStringConvertible

extension InverseTransformation: CustomInverseStringConvertible {
    /// A textual representation of the original transformation.
    package var inverseDescription: String {
        return .init(describing: self.transformation)
    }
}

// MARK: - CustomStringConvertible

extension InverseTransformation: CustomStringConvertible {
    /// A textual representation of this inverse in function notation.
    public var description: String {
        if let transformation = self.transformation as? any CustomInverseStringConvertible {
            return transformation.inverseDescription
        }

        return "f⁻¹(x), where \(self.transformation)"
    }
}

// MARK: - Decodable

extension InverseTransformation: Decodable
where Transformation: Decodable {}

// MARK: - Encodable

extension InverseTransformation: Encodable
where Transformation: Encodable {}

// MARK: - Equatable

extension InverseTransformation: Equatable
where Transformation: Equatable {}

// MARK: - Hashable

extension InverseTransformation: Hashable
where Transformation: Hashable {}

// MARK: - InvertibleTransformation

extension InverseTransformation: InvertibleTransformation {
    public typealias Inverse = Transformation

    /// The original transformation, recovered without evaluating its parameters.
    public var inverse: Self.Inverse {
        return self.transformation
    }

    /// Applies the original transformation to the specified input.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The result of applying the original transformation.
    public func inverseApplied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.transformation.applied(at: input)
    }
}

// MARK: - MathematicalTransformation

extension InverseTransformation: MathematicalTransformation {
    public func injectivity<Value>(as type: Value.Type) -> Injectivity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        // An inverse is injective on the original mapping's image whenever it exists.
        return self.transformation.injectivity(as: type) == .injective ? .injective : nil
    }

    public func linearity<Value>(as type: Value.Type) -> Linearity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        guard self.injectivity(as: type) == .injective else {
            return nil
        }

        return self.transformation.linearity(as: type)
    }

    public func monotonicity<Value>(as type: Value.Type) -> Monotonicity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        guard let direction: Monotonicity = self.transformation.monotonicity(as: type),
            direction.isStrict == true
        else {
            return nil
        }

        return direction
    }

    /// Applies the inverse of the original transformation to the specified input.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The transformed value, or `NaN` if the evaluated parameters admit no inverse.
    public func applied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.transformation.inverseApplied(at: input)
    }
}

// MARK: - ResolvableTransformation

extension InverseTransformation: ResolvableTransformation
where Transformation: ResolvableTransformation {
    /// Resolves this inverse transformation in the specified floating-point type.
    ///
    /// - Parameter type: The floating-point type used for application.
    /// - Returns: A transformation that reuses its resolved parameters.
    public func resolved<Value>(as type: Value.Type) -> ResolvedTransformation<Value>
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.transformation.resolved(as: type).inverse
    }
}

// MARK: - Sendable

extension InverseTransformation: Sendable
where Transformation: Sendable {}
