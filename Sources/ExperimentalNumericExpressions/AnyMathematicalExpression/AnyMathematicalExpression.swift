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

/// A mathematical expression that hides its concrete type and defers evaluation.
///
/// Encoding preserves the wrapped expression's representation. Decoding supports integers, sums, differences,
/// products, quotients, powers, pi, phi, and nan. Integer values retain their magnitude and sign, but their original
/// Swift integer types are not stored.
///
/// Equality and hashing preserve operators, grouping, and operand order without evaluating the expression.
/// Integers compare by value across integer types. Opaque operands use their concrete type and value.
public struct AnyMathematicalExpression {
    /// An expression that supports textual representation, encoding, hashing, and safe transfer across concurrency
    /// domains.
    public typealias Expression = any MathematicalExpression & CustomStringConvertible & Encodable & Hashable & Sendable

    /// The keys identifying supported mathematical expressions.
    private struct CodingKeys: CodingKey {
        /// The expression tag in the encoded representation.
        internal let stringValue: String

        /// The integer representation of this coding key.
        ///
        /// - Note: This property always returns `nil` because expression tags are strings.
        internal var intValue: Int? {
            return nil
        }

        /// Creates a coding key from an expression tag, or returns `nil` if the tag is unrecognized.
        ///
        /// - Parameter stringValue: The expression tag to interpret as a coding key.
        internal init?(stringValue: String) {
            switch stringValue {
            case Sum<AnyMathematicalExpression, AnyMathematicalExpression>.CodingKeys.sum.rawValue,
                Difference<AnyMathematicalExpression, AnyMathematicalExpression>.CodingKeys.difference.rawValue,
                Product<AnyMathematicalExpression, AnyMathematicalExpression>.CodingKeys.product.rawValue,
                Quotient<AnyMathematicalExpression, AnyMathematicalExpression>.CodingKeys.quotient.rawValue,
                Power<AnyMathematicalExpression, Int>.CodingKeys.power.rawValue:
                self.stringValue = stringValue
            default:
                return nil
            }
        }

        /// Creates a coding key from an integer value.
        ///
        /// - Note: This initializer always returns `nil` because expression tags are strings.
        /// - Parameter intValue: The integer to interpret as a coding key.
        internal init?(intValue: Int) {
            return nil
        }
    }

    /// The original expression, retained without evaluation.
    package let expression: Self.Expression

    /// The structure captured at initialization and reused for equality and hashing.
    internal let structuredExpression: StructuredExpression

    /// Creates an expression that forwards evaluation and encoding to the supplied expression.
    ///
    /// Wrapping an existing `AnyMathematicalExpression` reuses its expression and stored structure.
    ///
    /// - Parameter expression: The expression to wrap.
    public init(_ expression: Self.Expression) {
        if let erasedExpression = expression as? Self {
            self = erasedExpression
            return
        }

        self.expression = expression
        self.structuredExpression = .init(expression)
    }
}

// MARK: - CustomDebugStringConvertible

extension AnyMathematicalExpression: CustomDebugStringConvertible {
    /// A debugging representation that includes the wrapper and the underlying expression.
    public var debugDescription: String {
        let expression: String = .init(reflecting: self.expression)
        return "\(Self.self)(\(expression))"
    }
}

// MARK: - CustomStringConvertible

extension AnyMathematicalExpression: CustomStringConvertible {
    public var description: String {
        return self.expression.description
    }
}

// MARK: - Decodable

extension AnyMathematicalExpression: Decodable {
    /// Decodes an integer, a named constant, or a tagged operator, preserving the order and grouping of its operands.
    ///
    /// - Parameter decoder: The decoder containing the expression.
    /// - Throws: A decoding error if the expression is malformed or unsupported.
    public init(from decoder: any Decoder) throws {
        let value: any SingleValueDecodingContainer = try decoder.singleValueContainer()
        if let integer = try? value.decodeInteger() {
            self.init(integer)
            return
        }

        if let identifier = try? value.decode(String.self) {
            switch identifier {
            case Pi().id:
                self.init(Pi())
            case Phi().id:
                self.init(Phi())
            case NaN().id:
                self.init(NaN())
            default:
                throw DecodingError.dataCorruptedError(
                    in: value,
                    debugDescription: "Unknown mathematical constant."
                )
            }
            return
        }

        let container: KeyedDecodingContainer<Self.CodingKeys> = try decoder.container(keyedBy: Self.CodingKeys.self)
        let keys: Array<Self.CodingKeys> = container.allKeys
        guard keys.count == 1, let key = keys.first else {
            throw DecodingError.dataCorrupted(
                .init(codingPath: decoder.codingPath, debugDescription: "Expected a single expression tag.")
            )
        }

        switch key.stringValue {
        case Sum<Self, Self>.CodingKeys.sum.rawValue:
            try self.init(Sum<Self, Self>(from: decoder))
        case Difference<Self, Self>.CodingKeys.difference.rawValue:
            try self.init(Difference<Self, Self>(from: decoder))
        case Product<Self, Self>.CodingKeys.product.rawValue:
            try self.init(Product<Self, Self>(from: decoder))
        case Quotient<Self, Self>.CodingKeys.quotient.rawValue:
            try self.init(Quotient<Self, Self>(from: decoder))
        case Power<Self, Int>.CodingKeys.power.rawValue:
            self = try Power.decodeExpression(from: decoder)
        default:
            throw DecodingError.dataCorrupted(
                .init(
                    codingPath: decoder.codingPath,
                    debugDescription: "Unknown expression."
                )
            )
        }
    }
}

// MARK: - Encodable

extension AnyMathematicalExpression: Encodable {
    /// Encodes the original expression without an additional wrapper.
    ///
    /// - Parameter encoder: The encoder receiving the expression.
    /// - Throws: An encoding error if the wrapped expression cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        try self.expression.encode(to: encoder)
    }
}

// MARK: - Equatable

extension AnyMathematicalExpression: Equatable {
    public static func == (
        _ lhs: Self,
        _ rhs: Self
    ) -> Bool {
        return lhs.structuredExpression == rhs.structuredExpression
    }
}

// MARK: - Hashable

extension AnyMathematicalExpression: Hashable {
    public func hash(into hasher: inout Hasher) {
        hasher.combine(self.structuredExpression)
    }
}

// MARK: - MathematicalExpression

extension AnyMathematicalExpression: MathematicalExpression {
    public static var precedenceGroup: PrecedenceGroup {
        return Int.precedenceGroup
    }

    public func evaluated<Value>(as type: Value.Type) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.expression.evaluated(as: type)
    }
}

// MARK: - Sendable

extension AnyMathematicalExpression: Sendable {}
