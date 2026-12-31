// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

/// The most specific description of a transformation's relationship to pure scaling.
@frozen
public enum Linearity {
    /// The mapping has the form `f(x) = ax`, including the zero mapping.
    case linear

    /// The mapping has the form `f(x) = ax + b` with a nonzero constant.
    case affine

    /// The mapping cannot be expressed in the form `f(x) = ax + b`.
    case nonlinear
}

// MARK: - Hashable

extension Linearity: Hashable {}

// MARK: - Sendable

extension Linearity: Sendable {}
