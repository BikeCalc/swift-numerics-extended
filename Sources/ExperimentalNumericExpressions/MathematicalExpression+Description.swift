// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import ExperimentalNumericProtocols

/// The position of an operand relative to its operator.
internal enum OperandPosition {
    /// The operand precedes the operator.
    case left

    /// The operand follows the operator.
    case right
}

extension MathematicalExpression {
    /// Formats this operand relative to the enclosing operator.
    ///
    /// - Parameters:
    ///   - parentPrecedenceGroup: The precedence group of the enclosing operator.
    ///   - position: The position of this operand relative to the enclosing operator.
    /// - Returns: The operand enclosed in parentheses when negative or when needed to preserve grouping.
    internal func operandDescription(
        in parentPrecedenceGroup: PrecedenceGroup,
        position: OperandPosition
    ) -> String {
        let description: String = .init(describing: self)
        let precedenceGroup: PrecedenceGroup = Self.precedenceGroup

        if description.hasPrefix("-") {
            return "(\(description))"
        }

        if precedenceGroup.precedence > parentPrecedenceGroup.precedence {
            return description
        }

        if precedenceGroup == parentPrecedenceGroup {
            switch (precedenceGroup.associativity, position) {
            case (.left, .left), (.right, .right):
                return description
            default:
                break
            }
        }

        return "(\(description))"
    }
}
