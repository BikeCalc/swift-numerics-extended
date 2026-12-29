// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericOperators
import CoreNumericProtocols
import ExperimentalNumericProtocols

/// A mathematical expression raised to an integer exponent, stored without evaluating the power.
public struct Power<Base, Exponent>
where Base: MathematicalExpression, Exponent: BinaryInteger {
    /// The keys used to encode and decode a power.
    private enum CodingKeys: String, CodingKey {
        /// The base of this power.
        case base = "bas"

        /// The exponent of this power.
        case exponent = "exp"
    }

    /// The base of this power.
    public let base: Base

    /// The exponent of this power.
    public let exponent: Exponent

    /// Creates a power with the specified base and exponent.
    ///
    /// - Parameters:
    ///   - base: The expression to raise to the specified exponent.
    ///   - exponent: The exponent, which can be negative.
    public init(
        _ base: Base,
        _ exponent: Exponent
    ) {
        self.base = base
        self.exponent = exponent
    }
}

// MARK: - BitwiseCopyable

extension Power: BitwiseCopyable
where Base: BitwiseCopyable, Exponent: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension Power: CustomDebugStringConvertible {
    /// A textual representation of this power suitable for debugging.
    public var debugDescription: String {
        let base: String = .init(reflecting: self.base)
        let exponent: String = .init(reflecting: self.exponent)
        return "\(Self.self)(\(base), \(exponent))"
    }
}

// MARK: - CustomStringConvertible

extension Power: CustomStringConvertible {
    /// A textual representation of this power without evaluating it.
    public var description: String {
        let base: String = self.base.operandDescription(in: Self.precedenceGroup, position: .left)
        let exponent: String = self.exponent < 0 ? "(\(self.exponent.description))" : self.exponent.description
        return "\(base)^\(exponent)"
    }
}

// MARK: - Decodable

extension Power: Decodable
where Base: Decodable, Exponent: Decodable {}

// MARK: - Encodable

extension Power: Encodable
where Base: Encodable, Exponent: Encodable {}

// MARK: - Equatable

extension Power: Equatable
where Base: Equatable {}

// MARK: - Hashable

extension Power: Hashable
where Base: Hashable {}

// MARK: - MathematicalExpression

extension Power: MathematicalExpression {
    /// The precedence and associativity of exponentiation.
    public static var precedenceGroup: PrecedenceGroup {
        return .init(precedence: 30, associativity: .right)
    }

    /// Evaluates the base in the specified floating-point type and raises it to the stored exponent.
    ///
    /// - Parameter type: The floating-point type to use for exponentiation.
    /// - Returns: The evaluated power.
    public func evaluated<Value>(as type: Value.Type) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        let base: Value = self.base.evaluated(as: type)

        if let exponent: Value.Exponent = .init(exactly: self.exponent) {
            return base ** exponent
        }

        // A wider exponent may not fit the operator's exponent type. Square the factor for each
        // successive bit, keeping the full magnitude even for the minimum signed exponent.
        var factor: Value = self.exponent < 0 ? 1 / base : base
        var magnitude: Exponent.Magnitude = self.exponent.magnitude
        var result: Value = 1

        while magnitude > 0 {
            if magnitude.isMultiple(of: 2) == false {
                result *= factor
            }

            magnitude >>= 1
            if magnitude > 0 {
                factor *= factor
            }
        }

        return result
    }
}

// MARK: - Sendable

extension Power: Sendable
where Base: Sendable, Exponent: Sendable {}
