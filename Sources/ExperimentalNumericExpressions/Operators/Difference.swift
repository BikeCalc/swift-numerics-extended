// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols

/// A difference of two mathematical expressions stored without subtracting them.
public struct Difference<Minuend, Subtrahend>
where Minuend: MathematicalExpression, Subtrahend: MathematicalExpression {
    /// The key identifying a difference.
    internal enum CodingKeys: String, CodingKey {
        /// The operands of this difference.
        case difference = "diff"
    }

    /// The keys used to encode and decode the operands of a difference.
    private enum NestedCodingKeys: String, CodingKey {
        /// The value from which the subtrahend is subtracted.
        case minuend = "min"

        /// The value subtracted from the minuend.
        case subtrahend = "sub"
    }

    /// The value from which the subtrahend is subtracted.
    public let minuend: Minuend

    /// The value subtracted from the minuend.
    public let subtrahend: Subtrahend

    /// Creates a difference with the specified operands.
    ///
    /// - Parameters:
    ///   - minuend: The minuend.
    ///   - subtrahend: The subtrahend.
    public init(
        _ minuend: Minuend,
        _ subtrahend: Subtrahend
    ) {
        self.minuend = minuend
        self.subtrahend = subtrahend
    }
}

// MARK: - BitwiseCopyable

extension Difference: BitwiseCopyable
where Minuend: BitwiseCopyable, Subtrahend: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension Difference: CustomDebugStringConvertible {
    /// A textual representation of this difference suitable for debugging.
    public var debugDescription: String {
        let minuend: String = .init(reflecting: self.minuend)
        let subtrahend: String = .init(reflecting: self.subtrahend)
        return "\(Self.self)(\(minuend), \(subtrahend))"
    }
}

// MARK: - CustomStringConvertible

extension Difference: CustomStringConvertible {
    /// A textual representation of this difference without evaluating it.
    public var description: String {
        let precedenceGroup: PrecedenceGroup = Self.precedenceGroup
        let minuend: String = self.minuend.operandDescription(in: precedenceGroup, position: .left)
        let subtrahend: String = self.subtrahend.operandDescription(in: precedenceGroup, position: .right)
        return "\(minuend) - \(subtrahend)"
    }
}

// MARK: - Decodable

extension Difference: Decodable
where Minuend: Decodable, Subtrahend: Decodable {
    /// Decodes the operands of a tagged difference.
    ///
    /// - Parameter decoder: The decoder containing the expression.
    /// - Throws: A decoding error if the tag or either operand is invalid.
    public init(from decoder: any Decoder) throws {
        let container: KeyedDecodingContainer<Self.CodingKeys> = try decoder.container(
            keyedBy: Self.CodingKeys.self
        )
        let nestedContainer: KeyedDecodingContainer<Self.NestedCodingKeys> = try container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .difference
        )
        self.minuend = try nestedContainer.decode(Minuend.self, forKey: .minuend)
        self.subtrahend = try nestedContainer.decode(Subtrahend.self, forKey: .subtrahend)
    }
}

// MARK: - Encodable

extension Difference: Encodable
where Minuend: Encodable, Subtrahend: Encodable {
    /// Encodes the operands under the difference tag.
    ///
    /// - Parameter encoder: The encoder receiving the expression.
    /// - Throws: An encoding error if either operand cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container: KeyedEncodingContainer<Self.CodingKeys> = encoder.container(
            keyedBy: Self.CodingKeys.self
        )
        var nestedContainer: KeyedEncodingContainer<Self.NestedCodingKeys> = container.nestedContainer(
            keyedBy: Self.NestedCodingKeys.self,
            forKey: .difference
        )
        try nestedContainer.encode(self.minuend, forKey: .minuend)
        try nestedContainer.encode(self.subtrahend, forKey: .subtrahend)
    }
}

// MARK: - Equatable

extension Difference: Equatable
where Minuend: Equatable, Subtrahend: Equatable {}

// MARK: - Hashable

extension Difference: Hashable
where Minuend: Hashable, Subtrahend: Hashable {}

// MARK: - MathematicalExpression

extension Difference: MathematicalExpression {
    /// The precedence and associativity of subtraction.
    public static var precedenceGroup: PrecedenceGroup {
        return .init(precedence: 10, associativity: .left)
    }

    /// Evaluates each operand independently and subtracts the subtrahend from the minuend.
    ///
    /// - Parameter type: The floating-point type to use for both operands and their difference.
    /// - Returns: The evaluated difference.
    public func evaluated<Value>(as type: Value.Type) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.minuend.evaluated(as: type) - self.subtrahend.evaluated(as: type)
    }
}

// MARK: - Sendable

extension Difference: Sendable
where Minuend: Sendable, Subtrahend: Sendable {}

// MARK: - StructurableExpression

extension Difference: StructurableExpression
where Minuend: Hashable, Subtrahend: Hashable {
    internal func structured(
        using operand: (any Hashable) -> StructuredExpression
    ) -> StructuredExpression {
        return .difference(operand(self.minuend), operand(self.subtrahend))
    }
}
