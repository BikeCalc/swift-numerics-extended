// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import ExperimentalNumericProtocols

extension MathematicalTransformation {
    /// Composes this transformation with another in application order.
    ///
    /// Each application passes the result of this transformation directly to the next one,
    /// preserving intermediate rounding and overflow.
    ///
    /// - Parameter next: The transformation to apply second.
    /// - Returns: A composition that stores both transformations without evaluating them.
    internal func followed<Next>(by next: Next) -> CompositeTransformation<Self, Next>
    where Next: MathematicalTransformation {
        return .init(inner: self, outer: next)
    }

    /// Composes this transformation with the identity, preserving its concrete type.
    ///
    /// - Parameter outer: The identity transformation to apply last.
    /// - Returns: This transformation unchanged.
    public func composed(with outer: IdentityTransformation) -> Self {
        return self.followed(by: outer).simplified()
    }
}
