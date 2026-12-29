// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import ExperimentalNumericExpressions
import ExperimentalNumericProtocols

extension CompositeTransformation {
    /// Removes the redundant identity transformation.
    ///
    /// - Returns: The identity transformation.
    internal func simplified() -> IdentityTransformation
    where Inner == IdentityTransformation, Outer == IdentityTransformation {
        return self.inner
    }

    /// Removes the initial identity transformation.
    ///
    /// - Returns: The outer transformation unchanged.
    internal func simplified() -> Outer
    where Inner == IdentityTransformation {
        return self.outer
    }

    /// Removes the final identity transformation.
    ///
    /// - Returns: The inner transformation unchanged.
    internal func simplified() -> Inner
    where Outer == IdentityTransformation {
        return self.inner
    }

    /// Combines two linear transformations.
    ///
    /// Multiplying the coefficients before scaling the input can change rounding, overflow and underflow.
    ///
    /// - Returns: A linear transformation with the unevaluated product of the coefficients.
    internal func simplified<A, C>() -> LinearTransformation<Product<C, A>>
    where Inner == LinearTransformation<A>, Outer == LinearTransformation<C> {
        return .init(coefficient: Product(self.outer.coefficient, self.inner.coefficient))
    }

    /// Combines a linear transformation followed by an affine transformation.
    ///
    /// Multiplying the coefficients before scaling the input can change rounding, overflow and underflow.
    ///
    /// - Returns: An affine transformation that retains the outer transformation's constant.
    internal func simplified<A, C, D>() -> AffineTransformation<Product<C, A>, D>
    where Inner == LinearTransformation<A>, Outer == AffineTransformation<C, D> {
        return .init(
            coefficient: Product(self.outer.coefficient, self.inner.coefficient),
            constant: self.outer.constant
        )
    }

    /// Combines an affine transformation followed by a linear transformation.
    ///
    /// Evaluating the combined parameters can change rounding, overflow and underflow.
    ///
    /// - Returns: An affine transformation with both parameters scaled by the outer coefficient.
    internal func simplified<A, B, C>() -> AffineTransformation<Product<C, A>, Product<C, B>>
    where Inner == AffineTransformation<A, B>, Outer == LinearTransformation<C> {
        return .init(
            coefficient: Product(self.outer.coefficient, self.inner.coefficient),
            constant: Product(self.outer.coefficient, self.inner.constant)
        )
    }

    /// Combines two affine transformations.
    ///
    /// Evaluating the combined parameters can change rounding, overflow and underflow.
    ///
    /// - Returns: An affine transformation that preserves the parameters as unevaluated expressions.
    internal func simplified<A, B, C, D>() -> AffineTransformation<Product<C, A>, Sum<Product<C, B>, D>>
    where Inner == AffineTransformation<A, B>, Outer == AffineTransformation<C, D> {
        return .init(
            coefficient: Product(self.outer.coefficient, self.inner.coefficient),
            constant: Sum(Product(self.outer.coefficient, self.inner.constant), self.outer.constant)
        )
    }
}
