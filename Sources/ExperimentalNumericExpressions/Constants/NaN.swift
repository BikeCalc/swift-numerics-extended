// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols

/// A mathematical expression representing a not-a-number value in the chosen floating-point type.
public struct NaN {
    /// Creates an expression for NaN.
    public init() {}
}

// MARK: - BitwiseCopyable

extension NaN: BitwiseCopyable {}

// MARK: - CustomDebugStringConvertible

extension NaN: CustomDebugStringConvertible {
    /// A textual representation of this constant suitable for debugging.
    public var debugDescription: String {
        return "\(Self.self)()"
    }
}

// MARK: - CustomStringConvertible

extension NaN: CustomStringConvertible {
    public var description: String {
        return "NaN"
    }
}

// MARK: - Decodable

extension NaN: Decodable {}

// MARK: - Encodable

extension NaN: Encodable {}

// MARK: - Identifiable

extension NaN: Identifiable {
    public typealias ID = String

    public var id: Self.ID {
        return "nan"
    }
}

// MARK: - MathematicalConstant

extension NaN: MathematicalConstant {}

// MARK: - MathematicalExpression

extension NaN: MathematicalExpression {
    /// Evaluates NaN in the chosen floating-point type.
    ///
    /// - Parameter type: The floating-point type to use for evaluation.
    /// - Returns: The value of NaN in the specified type.
    public func evaluated<Value>(as type: Value.Type) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return .nan
    }
}
