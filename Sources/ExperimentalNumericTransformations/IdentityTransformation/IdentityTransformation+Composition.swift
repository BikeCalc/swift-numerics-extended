// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import ExperimentalNumericProtocols

extension IdentityTransformation {
    /// Composes the identity with another transformation, preserving its concrete type.
    ///
    /// - Parameter outer: The transformation to apply after the identity.
    /// - Returns: The supplied transformation unchanged.
    public func composed<Outer>(with outer: Outer) -> Outer
    where Outer: MathematicalTransformation {
        return self.followed(by: outer).simplified()
    }
}
