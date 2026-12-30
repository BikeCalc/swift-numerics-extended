// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols

/// A product of two mathematical expressions stored without evaluating either factor.
public struct Product<Multiplicand, Multiplier>
where Multiplicand: MathematicalExpression, Multiplier: MathematicalExpression {
    /// The key identifying a product.
    internal enum CodingKeys: String, CodingKey {
        /// The operands of this product.
        case product = "prod"
    }

    /// The keys used to encode and decode the operands of a product.
    private enum NestedCodingKeys: String, CodingKey {
        /// The value being multiplied.
        case multiplicand = "muld"

        /// The value by which the multiplicand is multiplied.
        case multiplier = "mulr"
    }

    /// The value being multiplied.
    public let multiplicand: Multiplicand

    /// The value by which the multiplicand is multiplied.
    public let multiplier: Multiplier

    /// Creates a product with the specified factors.
    ///
    /// - Parameters:
    ///   - multiplicand: The multiplicand.
    ///   - multiplier: The multiplier.
    public init(
        _ multiplicand: Multiplicand,
        _ multiplier: Multiplier
    ) {
        self.multiplicand = multiplicand
        self.multiplier = multiplier
    }
}

// MARK: - BitwiseCopyable

extension Product: BitwiseCopyable
where Multiplicand: BitwiseCopyable, Multiplier: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension Product: CustomDebugStringConvertible {
    /// A textual representation of this product suitable for debugging.
    public var debugDescription: String {
        let multiplicand: String = .init(reflecting: self.multiplicand)
        let multiplier: String = .init(reflecting: self.multiplier)
        return "\(Self.self)(\(multiplicand), \(multiplier))"
    }
}

// MARK: - CustomStringConvertible

extension Product: CustomStringConvertible {
    /// A textual representation of this product without evaluating it.
    public var description: String {
        let precedenceGroup: PrecedenceGroup = Self.precedenceGroup
        let multiplicand: String = self.multiplicand.operandDescription(in: precedenceGroup, position: .left)
        let multiplier: String = self.multiplier.operandDescription(in: precedenceGroup, position: .right)
        return "\(multiplicand) * \(multiplier)"
    }
}

// MARK: - Decodable

extension Product: Decodable
where Multiplicand: Decodable, Multiplier: Decodable {
    /// Decodes the operands of a tagged product.
    ///
    /// - Parameter decoder: The decoder containing the expression.
    /// - Throws: A decoding error if the tag or either operand is invalid.
    public init(from decoder: any Decoder) throws {
        let container: KeyedDecodingContainer<Self.CodingKeys> = try decoder.container(
            keyedBy: Self.CodingKeys.self
        )
        let nestedContainer: KeyedDecodingContainer<Self.NestedCodingKeys> = try container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .product
        )
        self.multiplicand = try nestedContainer.decode(Multiplicand.self, forKey: .multiplicand)
        self.multiplier = try nestedContainer.decode(Multiplier.self, forKey: .multiplier)
    }
}

// MARK: - Encodable

extension Product: Encodable
where Multiplicand: Encodable, Multiplier: Encodable {
    /// Encodes the operands under the product tag.
    ///
    /// - Parameter encoder: The encoder receiving the expression.
    /// - Throws: An encoding error if either operand cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container: KeyedEncodingContainer<Self.CodingKeys> = encoder.container(
            keyedBy: Self.CodingKeys.self
        )
        var nestedContainer: KeyedEncodingContainer<Self.NestedCodingKeys> = container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .product
        )
        try nestedContainer.encode(self.multiplicand, forKey: .multiplicand)
        try nestedContainer.encode(self.multiplier, forKey: .multiplier)
    }
}

// MARK: - Equatable

extension Product: Equatable
where Multiplicand: Equatable, Multiplier: Equatable {}

// MARK: - Hashable

extension Product: Hashable
where Multiplicand: Hashable, Multiplier: Hashable {}

// MARK: - MathematicalExpression

extension Product: MathematicalExpression {
    /// The precedence and associativity of multiplication.
    public static var precedenceGroup: PrecedenceGroup {
        return .init(precedence: 20, associativity: .left)
    }

    /// Evaluates each factor independently and multiplies the results.
    ///
    /// - Parameter type: The floating-point type to use for both factors and their product.
    /// - Returns: The evaluated product.
    public func evaluated<Value>(as type: Value.Type) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.multiplicand.evaluated(as: type) * self.multiplier.evaluated(as: type)
    }
}

// MARK: - Sendable

extension Product: Sendable
where Multiplicand: Sendable, Multiplier: Sendable {}

// MARK: - StructurableExpression

extension Product: StructurableExpression
where Multiplicand: Hashable, Multiplier: Hashable {
    internal func structured(
        using operand: (any Hashable) -> StructuredExpression
    ) -> StructuredExpression {
        return .product(operand(self.multiplicand), operand(self.multiplier))
    }
}
