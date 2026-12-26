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
        let augend: String = self.augend.operandDescription
        let addend: String = self.addend.operandDescription
        return "\(augend) + \(addend)"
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
