// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import ExperimentalNumericExpressions
import ExperimentalNumericProtocols

extension LinearTransformation {
    /// Combines this linear transformation with a subsequent linear transformation.
    ///
    /// The coefficients are multiplied before scaling the input. Rounding, overflow and underflow
    /// can differ from applying the transformations separately.
    ///
    /// - Parameter outer: The linear transformation to apply second.
    /// - Returns: A linear transformation with the unevaluated product of the coefficients.
    public func composed<OuterCoefficient>(
        with outer: LinearTransformation<OuterCoefficient>
    ) -> LinearTransformation<Product<OuterCoefficient, Coefficient>> {
        return self.followed(by: outer).simplified()
    }

    /// Combines this linear transformation with a subsequent affine transformation.
    ///
    /// The coefficients are multiplied before scaling the input. Rounding, overflow and underflow
    /// can differ from applying the transformations separately.
    ///
    /// - Parameter outer: The affine transformation to apply second.
    /// - Returns: An affine transformation with the combined coefficient and the outer constant.
    public func composed<OuterCoefficient, OuterConstant>(
        with outer: AffineTransformation<OuterCoefficient, OuterConstant>
    ) -> AffineTransformation<Product<OuterCoefficient, Coefficient>, OuterConstant> {
        return self.followed(by: outer).simplified()
    }
}
