// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols

/// A mathematical expression that can be evaluated in a chosen floating-point type.
///
/// You can use `MathematicalExpression` as a generic constraint.
///
/// - Warning: Do not declare new conformances to `MathematicalExpression`. Only conformances provided by Numerics
/// Extended are supported.
public protocol MathematicalExpression {
    /// The precedence and associativity of the expression’s outermost operator.
    static var precedenceGroup: PrecedenceGroup { get }

    /// Evaluates this expression using the specified floating-point type.
    ///
    /// Intermediate operations use the precision and range of the specified type.
    ///
    /// - Parameter type: The floating-point type to use for evaluation.
    /// - Returns: The value of this expression.
    func evaluated<Value>(as type: Value.Type) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value
}

extension MathematicalExpression
where Self: BinaryInteger {
    /// An integer binds more tightly than any operator and has no associativity.
    public static var precedenceGroup: PrecedenceGroup {
        return .init(precedence: .max, associativity: .none)
    }

    /// Converts this integer to the specified floating-point type.
    ///
    /// - Parameter type: The floating-point type to use for evaluation.
    /// - Returns: The floating-point representation of this integer.
    public func evaluated<Value>(as type: Value.Type) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return Value(self)
    }
}
