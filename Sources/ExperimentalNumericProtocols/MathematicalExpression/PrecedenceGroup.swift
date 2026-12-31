// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

/// The precedence and associativity used to group mathematical expressions.
public struct PrecedenceGroup {
    /// The order in which operators of equal precedence group their operands.
    @frozen
    public enum Associativity: Equatable, Sendable {
        /// Operators group from left to right.
        case left

        /// Operators group from right to left.
        case right

        /// Operators require explicit grouping.
        case none
    }

    /// The precedence of the operator, with higher values binding more tightly.
    public let precedence: UInt8

    /// The grouping rule for operators of equal precedence.
    public let associativity: Associativity

    /// Creates the grouping rules for an operator.
    ///
    /// - Parameters:
    ///   - precedence: The binding strength of the operator.
    ///   - associativity: The grouping rule for operators of equal precedence.
    public init(
        precedence: UInt8,
        associativity: Associativity
    ) {
        self.precedence = precedence
        self.associativity = associativity
    }
}

// MARK: - Equatable

extension PrecedenceGroup: Equatable {}

// MARK: - Sendable

extension PrecedenceGroup: Sendable {}
