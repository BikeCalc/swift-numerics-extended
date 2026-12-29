// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols

/// A quotient of two mathematical expressions stored without performing division.
public struct Quotient<Dividend, Divisor>
where Dividend: MathematicalExpression, Divisor: MathematicalExpression {
    /// The keys used to encode and decode a quotient.
    private enum CodingKeys: String, CodingKey {
        /// The value being divided.
        case dividend = "divd"

        /// The value by which the dividend is divided.
        case divisor = "divr"
    }

    /// The value being divided.
    public let dividend: Dividend

    /// The value by which the dividend is divided.
    public let divisor: Divisor

    /// Creates a quotient with the specified operands.
    ///
    /// - Parameters:
    ///   - dividend: The dividend.
    ///   - divisor: The divisor.
    public init(
        _ dividend: Dividend,
        _ divisor: Divisor
    ) {
        self.dividend = dividend
        self.divisor = divisor
    }
}

// MARK: - BitwiseCopyable

extension Quotient: BitwiseCopyable
where Dividend: BitwiseCopyable, Divisor: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension Quotient: CustomDebugStringConvertible {
    /// A textual representation of this quotient suitable for debugging.
    public var debugDescription: String {
        let dividend: String = .init(reflecting: self.dividend)
        let divisor: String = .init(reflecting: self.divisor)
        return "\(Self.self)(\(dividend), \(divisor))"
    }
}

// MARK: - CustomStringConvertible

extension Quotient: CustomStringConvertible {
    /// A textual representation of this quotient without evaluating it.
    public var description: String {
        let precedenceGroup: PrecedenceGroup = Self.precedenceGroup
        let dividend: String = self.dividend.operandDescription(in: precedenceGroup, position: .left)
        let divisor: String = self.divisor.operandDescription(in: precedenceGroup, position: .right)
        return "\(dividend) / \(divisor)"
    }
}

// MARK: - Decodable

extension Quotient: Decodable
where Dividend: Decodable, Divisor: Decodable {}

// MARK: - Encodable

extension Quotient: Encodable
where Dividend: Encodable, Divisor: Encodable {}

// MARK: - Equatable

extension Quotient: Equatable
where Dividend: Equatable, Divisor: Equatable {}

// MARK: - Hashable

extension Quotient: Hashable
where Dividend: Hashable, Divisor: Hashable {}

// MARK: - MathematicalExpression

extension Quotient: MathematicalExpression {
    /// The precedence and associativity of division.
    public static var precedenceGroup: PrecedenceGroup {
        return .init(precedence: 20, associativity: .left)
    }

    /// Evaluates each operand independently and divides the dividend by the divisor.
    ///
    /// - Parameter type: The floating-point type to use for both operands and their quotient.
    /// - Returns: The evaluated quotient.
    public func evaluated<Value>(as type: Value.Type) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.dividend.evaluated(as: type) / self.divisor.evaluated(as: type)
    }
}

// MARK: - Sendable

extension Quotient: Sendable
where Dividend: Sendable, Divisor: Sendable {}
