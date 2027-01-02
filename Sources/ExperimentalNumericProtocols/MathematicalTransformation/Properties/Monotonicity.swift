// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

/// The most specific description of how a function varies over its domain.
@frozen
public enum Monotonicity {
    /// Larger inputs always produce larger outputs.
    case strictlyIncreasing

    /// Outputs never decrease, with both equal and increasing pairs of outputs.
    case nondecreasing

    /// Every input produces the same output.
    case constant

    /// Outputs never increase, with both equal and decreasing pairs of outputs.
    case nonincreasing

    /// Larger inputs always produce smaller outputs.
    case strictlyDecreasing

    /// Some increases in input raise the output and others lower it.
    case nonmonotonic

    /// The injectivity implied by this classification, or `nil` when monotonicity alone is inconclusive.
    @inlinable
    package var inferredInjectivity: Injectivity? {
        switch self {
        case .strictlyIncreasing, .strictlyDecreasing:
            return .injective
        case .nondecreasing, .constant, .nonincreasing:
            return .noninjective
        case .nonmonotonic:
            return nil
        }
    }

    /// A Boolean value indicating whether the function is strictly increasing or strictly decreasing.
    public var isStrict: Bool {
        switch self {
        case .strictlyIncreasing, .strictlyDecreasing:
            return true
        case .nondecreasing, .nonincreasing, .constant, .nonmonotonic:
            return false
        }
    }
}

// MARK: - Hashable

extension Monotonicity: Hashable {}

// MARK: - Sendable

extension Monotonicity: Sendable {}
