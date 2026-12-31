// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols

/// A mathematical expression representing the golden ratio.
public struct Phi {
    /// Creates an expression for the golden ratio.
    public init() {}
}

// MARK: - BitwiseCopyable

extension Phi: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension Phi: CustomDebugStringConvertible {
    /// A textual representation of this constant suitable for debugging.
    public var debugDescription: String {
        return "\(Self.self)()"
    }
}

// MARK: - CustomStringConvertible

extension Phi: CustomStringConvertible {
    public var description: String {
        return "φ"
    }
}

// MARK: - Decodable

extension Phi: Decodable {}

// MARK: - Encodable

extension Phi: Encodable {}

// MARK: - Identifiable

extension Phi: Identifiable {
    public typealias ID = String

    public var id: Self.ID {
        return "phi"
    }
}

// MARK: - MathematicalConstant

extension Phi: MathematicalConstant {}

// MARK: - MathematicalExpression

extension Phi: MathematicalExpression {
    /// Calculates `(1 + √5) / 2` using the precision of the chosen floating-point type.
    ///
    /// - Parameter type: The floating-point type to use for evaluation.
    /// - Returns: The value of the golden ratio in the specified type.
    public func evaluated<Value>(as type: Value.Type) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return (1 + Value(5).squareRoot()) / 2
    }
}
