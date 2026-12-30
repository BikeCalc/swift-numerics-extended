// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

/// A mathematical expression representing a predefined named value.
///
/// The name identifies the expression independently of its display symbol and numeric representation.
public protocol MathematicalConstant: MathematicalExpression, Hashable, Sendable {
    /// Creates the constant without evaluating it.
    init()

    /// The stable name that identifies this constant.
    static var name: String { get }
}

extension MathematicalConstant {
    /// A mathematical constant binds more tightly than any operator.
    public static var precedenceGroup: PrecedenceGroup {
        return .init(precedence: .max, associativity: .none)
    }
}
