// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

/// The position of an operand relative to its operator.
internal enum OperandPosition {
    /// The operand precedes the operator.
    case left

    /// The operand follows the operator.
    case right
}
