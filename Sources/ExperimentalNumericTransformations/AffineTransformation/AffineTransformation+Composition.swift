// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import ExperimentalNumericExpressions
import ExperimentalNumericProtocols

extension AffineTransformation {
    /// Combines this affine transformation with a subsequent linear transformation.
    ///
    /// Evaluating the combined parameters can change rounding, overflow and underflow.
    ///
    /// - Parameter outer: The linear transformation to apply second.
    /// - Returns: An affine transformation with both parameters scaled by the outer coefficient.
    public func composed<OuterCoefficient>(
        with outer: LinearTransformation<OuterCoefficient>
    ) -> AffineTransformation<Product<OuterCoefficient, Coefficient>, Product<OuterCoefficient, Constant>> {
        return self.followed(by: outer).simplified()
    }

    /// Combines this affine transformation with a subsequent affine transformation.
    ///
    /// Evaluating the combined parameters can change rounding, overflow and underflow.
    ///
    /// - Parameter outer: The affine transformation to apply second.
    /// - Returns: An affine transformation that preserves the parameters as unevaluated expressions.
    public func composed<OuterCoefficient, OuterConstant>(
        with outer: AffineTransformation<OuterCoefficient, OuterConstant>
    ) -> AffineTransformation<
        Product<OuterCoefficient, Coefficient>,
        Sum<Product<OuterCoefficient, Constant>, OuterConstant>
    > {
        return self.followed(by: outer).simplified()
    }
}
