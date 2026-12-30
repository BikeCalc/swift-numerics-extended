// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols

/// A sum of two mathematical expressions stored without adding them.
public struct Sum<Augend, Addend>
where Augend: MathematicalExpression, Addend: MathematicalExpression {
    /// The key identifying a sum.
    internal enum CodingKeys: String, CodingKey {
        /// The operands of this sum.
        case sum = "sum"
    }

    /// The keys used to encode and decode the operands of a sum.
    private enum NestedCodingKeys: String, CodingKey {
        /// The value to which the addend is added.
        case augend = "aug"

        /// The value added to the augend.
        case addend = "add"
    }

    /// The value to which the addend is added.
    public let augend: Augend

    /// The value added to the augend.
    public let addend: Addend

    /// Creates a sum with the specified operands.
    ///
    /// - Parameters:
    ///   - augend: The augend.
    ///   - addend: The addend.
    public init(
        _ augend: Augend,
        _ addend: Addend
    ) {
        self.augend = augend
        self.addend = addend
    }
}

// MARK: - BitwiseCopyable

extension Sum: BitwiseCopyable
where Augend: BitwiseCopyable, Addend: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension Sum: CustomDebugStringConvertible {
    /// A textual representation of this sum suitable for debugging.
    public var debugDescription: String {
        let augend: String = .init(reflecting: self.augend)
        let addend: String = .init(reflecting: self.addend)
        return "\(Self.self)(\(augend), \(addend))"
    }
}

// MARK: - CustomStringConvertible

extension Sum: CustomStringConvertible {
    /// A textual representation of this sum without evaluating it.
    public var description: String {
        let precedenceGroup: PrecedenceGroup = Self.precedenceGroup
        let augend: String = self.augend.operandDescription(in: precedenceGroup, position: .left)
        let addend: String = self.addend.operandDescription(in: precedenceGroup, position: .right)
        return "\(augend) + \(addend)"
    }
}

// MARK: - Decodable

extension Sum: Decodable
where Augend: Decodable, Addend: Decodable {
    /// Decodes the operands of a tagged sum.
    ///
    /// - Parameter decoder: The decoder containing the expression.
    /// - Throws: A decoding error if the tag or either operand is invalid.
    public init(from decoder: any Decoder) throws {
        let container: KeyedDecodingContainer<Self.CodingKeys> = try decoder.container(
            keyedBy: Self.CodingKeys.self
        )
        let nestedContainer: KeyedDecodingContainer<Self.NestedCodingKeys> = try container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .sum
        )
        self.augend = try nestedContainer.decode(Augend.self, forKey: .augend)
        self.addend = try nestedContainer.decode(Addend.self, forKey: .addend)
    }
}

// MARK: - Encodable

extension Sum: Encodable
where Augend: Encodable, Addend: Encodable {
    /// Encodes the operands under the sum tag.
    ///
    /// - Parameter encoder: The encoder receiving the expression.
    /// - Throws: An encoding error if either operand cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container: KeyedEncodingContainer<Self.CodingKeys> = encoder.container(
            keyedBy: Self.CodingKeys.self
        )
        var nestedContainer: KeyedEncodingContainer<Self.NestedCodingKeys> = container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .sum
        )
        try nestedContainer.encode(self.augend, forKey: .augend)
        try nestedContainer.encode(self.addend, forKey: .addend)
    }
}

// MARK: - Equatable

extension Sum: Equatable
where Augend: Equatable, Addend: Equatable {}

// MARK: - Hashable

extension Sum: Hashable
where Augend: Hashable, Addend: Hashable {}

// MARK: - MathematicalExpression

extension Sum: MathematicalExpression {
    /// The precedence and associativity of addition.
    public static var precedenceGroup: PrecedenceGroup {
        return .init(precedence: 10, associativity: .left)
    }

    /// Evaluates each operand independently and adds the results.
    ///
    /// - Parameter type: The floating-point type to use for both operands and their sum.
    /// - Returns: The evaluated sum.
    public func evaluated<Value>(as type: Value.Type) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.augend.evaluated(as: type) + self.addend.evaluated(as: type)
    }
}

// MARK: - Sendable

extension Sum: Sendable
where Augend: Sendable, Addend: Sendable {}

// MARK: - StructurableExpression

extension Sum: StructurableExpression
where Augend: Hashable, Addend: Hashable {
    internal func structured(
        using operand: (any Hashable) -> StructuredExpression
    ) -> StructuredExpression {
        return .sum(operand(self.augend), operand(self.addend))
    }
}
