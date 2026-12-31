// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols

/// A mathematical expression representing the ratio of a circle’s circumference to its diameter.
public struct Pi {
    /// Creates an expression for pi.
    public init() {}
}

// MARK: - BitwiseCopyable

extension Pi: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension Pi: CustomDebugStringConvertible {
    /// A textual representation of this constant suitable for debugging.
    public var debugDescription: String {
        return "\(Self.self)()"
    }
}

// MARK: - CustomStringConvertible

extension Pi: CustomStringConvertible {
    public var description: String {
        return "π"
    }
}

// MARK: - Decodable

extension Pi: Decodable {}

// MARK: - Encodable

extension Pi: Encodable {}

// MARK: - Identifiable

extension Pi: Identifiable {
    public typealias ID = String

    public var id: Self.ID {
        return "pi"
    }
}

// MARK: - MathematicalConstant

extension Pi: MathematicalConstant {}

// MARK: - MathematicalExpression

extension Pi: MathematicalExpression {
    /// Evaluates pi in the chosen floating-point type.
    ///
    /// - Parameter type: The floating-point type to use for evaluation.
    /// - Returns: The value of pi in the specified type.
    public func evaluated<Value>(as type: Value.Type) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return .pi
    }
}
