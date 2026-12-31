// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

/// A classification of how a transformation maps distinct inputs to outputs.
@frozen
public enum Injectivity {
    /// Distinct inputs always produce distinct outputs.
    case injective

    /// At least two distinct inputs produce the same output.
    case noninjective
}

// MARK: - Hashable

extension Injectivity: Hashable {}

// MARK: - Sendable

extension Injectivity: Sendable {}
