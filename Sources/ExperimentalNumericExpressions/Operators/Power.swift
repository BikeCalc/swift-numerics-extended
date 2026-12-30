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
    /// The key identifying a power.
    internal enum CodingKeys: String, CodingKey {
        /// The operands of this power.
        case power = "pow"
    }

    /// The keys used to encode and decode the operands of a power.
    private enum NestedCodingKeys: String, CodingKey {
        /// The base of this power.
        case base = "base"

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
where Base: Decodable, Exponent: Decodable {
    /// Decodes the operands of a tagged power.
    ///
    /// - Parameter decoder: The decoder containing the expression.
    /// - Throws: A decoding error if the tag or either operand is invalid.
    public init(from decoder: any Decoder) throws {
        let (base, nestedContainer) = try Self.decodeOperands(from: decoder)
        self.base = base
        self.exponent = try nestedContainer.decode(Exponent.self, forKey: .exponent)
    }

    /// Decodes the base and leaves the exponent in its keyed container.
    ///
    /// - Parameter decoder: The decoder containing the tagged power.
    /// - Returns: The decoded base and the container from which to decode the exponent.
    /// - Throws: A decoding error if the power tag, operand container, or base is invalid.
    private static func decodeOperands(
        from decoder: any Decoder
    ) throws -> (base: Base, nestedContainer: KeyedDecodingContainer<Self.NestedCodingKeys>) {
        let container: KeyedDecodingContainer<Self.CodingKeys> = try decoder.container(
            keyedBy: Self.CodingKeys.self
        )
        let nestedContainer: KeyedDecodingContainer<Self.NestedCodingKeys> = try container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .power
        )
        let base: Base = try nestedContainer.decode(Base.self, forKey: .base)
        return (base, nestedContainer)
    }

    /// Decodes a power while preserving exponents outside the range of `Int`.
    ///
    /// - Parameter decoder: The decoder containing the tagged power.
    /// - Returns: A type-erased power with the decoded base and integer exponent.
    /// - Throws: A decoding error if either operand is invalid.
    internal static func decodeExpression(
        from decoder: any Decoder
    ) throws -> AnyMathematicalExpression
    where Base == AnyMathematicalExpression, Exponent == Int {
        let (base, nestedContainer) = try Self.decodeOperands(from: decoder)
        let exponent: any BinaryInteger & Encodable & Sendable = try nestedContainer.decodeInteger(forKey: .exponent)

        func power<Integer>(_ exponent: Integer) -> AnyMathematicalExpression
        where Integer: BinaryInteger & Encodable & Sendable {
            return .init(Power<Base, Integer>(base, exponent))
        }

        return power(exponent)
    }
}

// MARK: - Encodable

extension Power: Encodable
where Base: Encodable, Exponent: Encodable {
    /// Encodes the operands under the power tag.
    ///
    /// - Parameter encoder: The encoder receiving the expression.
    /// - Throws: An encoding error if either operand cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container: KeyedEncodingContainer<Self.CodingKeys> = encoder.container(
            keyedBy: Self.CodingKeys.self
        )
        var nestedContainer: KeyedEncodingContainer<Self.NestedCodingKeys> = container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .power
        )
        try nestedContainer.encode(self.base, forKey: .base)
        try nestedContainer.encode(self.exponent, forKey: .exponent)
    }
}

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

// MARK: - StructurableExpression

extension Power: StructurableExpression
where Base: Hashable {
    internal func structured(
        using operand: (any Hashable) -> StructuredExpression
    ) -> StructuredExpression {
        return .power(operand(self.base), operand(self.exponent))
    }
}
