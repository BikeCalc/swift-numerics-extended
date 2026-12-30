// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

/// Describes a built-in operator in terms of the structures of its ordered operands.
internal protocol StructurableExpression {
    /// Builds the operator's structure without evaluating its operands.
    ///
    /// - Parameter operand: The function that captures the structure of each operand.
    /// - Returns: The operator and its ordered operand structures.
    func structured(using operand: (any Hashable) -> StructuredExpression) -> StructuredExpression
}
