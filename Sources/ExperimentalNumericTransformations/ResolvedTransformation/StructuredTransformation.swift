// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import ExperimentalNumericProtocols

/// The structure of a transformation after evaluating its parameters.
///
/// Only inverses and compositions need indirect storage. A composition retains both steps to preserve
/// intermediate floating-point rounding.
@usableFromInline
internal enum StructuredTransformation<Value>
where Value: FloatingPoint {
    /// A mapping that preserves the input.
    case identity

    /// A mapping that scales the input.
    ///
    /// - Parameter coefficient: The factor by which the input is multiplied.
    case linear(coefficient: Value)

    /// A mapping that scales the input and adds an offset.
    ///
    /// - Parameters:
    ///   - coefficient: The factor by which the input is multiplied.
    ///   - constant: The offset added to the scaled input.
    case affine(coefficient: Value, constant: Value)

    /// A mapping applied in reverse.
    ///
    /// - Parameter forward: The transformation whose inverse is applied.
    indirect case inverse(Self)

    /// Two mappings applied in sequence.
    ///
    /// - Parameters:
    ///   - inner: The transformation applied to the input.
    ///   - outer: The transformation applied to the result of the inner transformation.
    indirect case composite(inner: Self, outer: Self)

    /// The injectivity implied by the operations and their parameters, if known.
    @inlinable
    internal var injectivity: Injectivity? {
        switch self {
        case .identity, .linear, .affine:
            return self.monotonicity?.inferredInjectivity
        case .inverse(let forward):
            return forward.injectivity == .injective ? .injective : nil
        case .composite(let first, let second):
            if case .identity = first {
                return second.injectivity
            }

            if case .identity = second {
                return first.injectivity
            }

            guard let inner: Injectivity = first.injectivity else {
                return nil
            }

            if inner == .noninjective {
                return .noninjective
            }

            // A noninjective outer mapping can still be injective on the image of the inner mapping.
            if second.injectivity == .injective {
                return .injective
            }

            return second.monotonicity == .constant ? .noninjective : nil
        }
    }

    /// The linearity implied by the operations and their parameters, if known.
    @inlinable
    internal var linearity: Linearity? {
        switch self {
        case .identity:
            return .linear
        case .linear(let coefficient):
            return coefficient.isFinite ? .linear : nil
        case .affine(let coefficient, let constant):
            guard coefficient.isFinite == true, constant.isFinite == true else {
                return nil
            }

            return constant.isZero ? .linear : .affine
        case .inverse(let forward):
            return forward.injectivity == .injective ? forward.linearity : nil
        case .composite(let first, let second):
            if case .identity = first {
                return second.linearity
            }

            if case .identity = second {
                return first.linearity
            }

            switch (first.linearity, second.linearity) {
            case (.linear, .linear):
                return .linear
            case (.linear, .affine):
                return .affine
            case (.affine, .linear):
                switch second.monotonicity {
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
    }

    /// The monotonicity implied by the operations and their parameters, if known.
    @inlinable
    internal var monotonicity: Monotonicity? {
        switch self {
        case .identity:
            return .strictlyIncreasing
        case .linear(let coefficient), .affine(let coefficient, _):
            if case .affine(_, let constant) = self, constant.isFinite == false {
                return nil
            }

            guard coefficient.isFinite == true else {
                return nil
            }

            if coefficient.isZero == true {
                return .constant
            }

            return coefficient > 0 ? .strictlyIncreasing : .strictlyDecreasing
        case .inverse(let forward):
            guard let direction: Monotonicity = forward.monotonicity, direction.isStrict == true else {
                return nil
            }

            return direction
        case .composite(let first, let second):
            if case .identity = first {
                return second.monotonicity
            }

            if case .identity = second {
                return first.monotonicity
            }

            guard let inner: Monotonicity = first.monotonicity,
                let outer: Monotonicity = second.monotonicity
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
    }

    /// Applies each operation in order.
    ///
    /// - Parameter input: The value to transform.
    /// - Returns: The transformed value.
    @inlinable
    internal func applied(at input: Value) -> Value {
        switch self {
        case .identity:
            return input
        case .linear(let coefficient):
            return coefficient * input
        case .affine(let coefficient, let constant):
            // Adding zero can change the sign of a negative zero.
            return constant.isZero ? coefficient * input : coefficient * input + constant
        case .inverse(let forward):
            return forward.inverseApplied(at: input)
        case .composite(let inner, let outer):
            return outer.applied(at: inner.applied(at: input))
        }
    }

    /// Applies the inverse operations in reverse order.
    ///
    /// - Parameter input: The value to transform.
    /// - Returns: The transformed value, or `NaN` if the inverse is undefined.
    @inlinable
    internal func inverseApplied(at input: Value) -> Value {
        switch self {
        case .identity:
            return input
        case .linear(let coefficient):
            guard coefficient.isFinite == true, coefficient.isZero == false else {
                return .nan
            }

            return input / coefficient
        case .affine(let coefficient, let constant):
            guard coefficient.isFinite == true, coefficient.isZero == false, constant.isFinite == true else {
                return .nan
            }

            return constant.isZero ? input / coefficient : (input - constant) / coefficient
        case .inverse(let forward):
            return forward.applied(at: input)
        case .composite(let inner, let outer):
            return inner.inverseApplied(at: outer.inverseApplied(at: input))
        }
    }
}

// MARK: - CustomDebugStringConvertible

extension StructuredTransformation: CustomDebugStringConvertible {
    /// A textual representation of the operations and evaluated parameters suitable for debugging.
    @usableFromInline
    internal var debugDescription: String {
        switch self {
        case .identity:
            return ".identity"
        case .linear(let coefficient):
            return ".linear(coefficient: \(String(reflecting: coefficient)))"
        case .affine(let coefficient, let constant):
            let coefficient: String = .init(reflecting: coefficient)
            let constant: String = .init(reflecting: constant)
            return ".affine(coefficient: \(coefficient), constant: \(constant))"
        case .inverse(let forward):
            return ".inverse(\(forward.debugDescription))"
        case .composite(let inner, let outer):
            return ".composite(inner: \(inner.debugDescription), outer: \(outer.debugDescription))"
        }
    }
}

// MARK: - CustomInverseStringConvertible

extension StructuredTransformation: CustomInverseStringConvertible {
    /// A textual representation of the inverse in function notation.
    internal var inverseDescription: String {
        switch self {
        case .identity:
            return "f⁻¹(x) = x"
        case .linear(let coefficient):
            let coefficient: String = Self.parameterDescription(coefficient)
            return "f⁻¹(x) = x / \(coefficient)"
        case .affine(let coefficient, let constant):
            let coefficient: String = Self.parameterDescription(coefficient)
            let constant: String = Self.parameterDescription(constant)
            return "f⁻¹(x) = (x - \(constant)) / \(coefficient)"
        case .inverse(let forward):
            return forward.description
        case .composite(let inner, let outer):
            return "\(outer.inverseDescription) → \(inner.inverseDescription)"
        }
    }
}

// MARK: - CustomStringConvertible

extension StructuredTransformation: CustomStringConvertible {
    /// A textual representation of the evaluated operations in application order.
    @usableFromInline
    internal var description: String {
        switch self {
        case .identity:
            return "f(x) = x"
        case .linear(let coefficient):
            return "f(x) = \(Self.parameterDescription(coefficient)) * x"
        case .affine(let coefficient, let constant):
            let coefficient: String = Self.parameterDescription(coefficient)
            let constant: String = Self.parameterDescription(constant)
            return "f(x) = \(coefficient) * x + \(constant)"
        case .inverse(let forward):
            return forward.inverseDescription
        case .composite(let inner, let outer):
            return "\(inner) → \(outer)"
        }
    }

    /// Formats an evaluated parameter for use in a transformation formula.
    ///
    /// - Parameter value: The evaluated coefficient or constant.
    /// - Returns: The parameter's description, enclosed in parentheses if it has a leading minus sign.
    private static func parameterDescription(_ value: Value) -> String {
        let description: String = .init(describing: value)
        return description.hasPrefix("-") ? "(\(description))" : description
    }
}

// MARK: - Equatable

extension StructuredTransformation: Equatable {
    /// Returns a Boolean value indicating whether the operations and their parameters match.
    @inlinable
    internal static func == (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case (.identity, .identity):
            return true
        case (.linear(let left), .linear(let right)):
            return left == right
        case (.affine(let leftCoefficient, let leftConstant), .affine(let rightCoefficient, let rightConstant)):
            return leftCoefficient == rightCoefficient && leftConstant == rightConstant
        case (.inverse(let left), .inverse(let right)):
            return left == right
        case (.composite(let leftInner, let leftOuter), .composite(let rightInner, let rightOuter)):
            return leftInner == rightInner && leftOuter == rightOuter
        default:
            return false
        }
    }
}

// MARK: - Sendable

extension StructuredTransformation: Sendable
where Value: Sendable {}
