// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import ExperimentalNumericProtocols

extension MathematicalExpression {
    /// The operand enclosed in parentheses unless it is a nonnegative binary integer.
    internal var operandDescription: String {
        let description: String = .init(describing: self)

        if self is any BinaryInteger, description.hasPrefix("-") == false {
            return description
        }

        return "(\(description))"
    }
}
