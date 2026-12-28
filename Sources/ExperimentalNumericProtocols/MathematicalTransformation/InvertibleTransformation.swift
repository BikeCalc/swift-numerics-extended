// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols

/// A mathematical transformation that supports inverse application.
public protocol InvertibleTransformation: MathematicalTransformation {
    /// Applies the inverse of this transformation to the specified input.
    ///
    /// The input type determines whether the evaluated parameters admit an inverse.
    /// Rounding can prevent inverse application from recovering the original value exactly.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The transformed value, or `nil` if the inverse is undefined for the evaluated parameters.
    func inverseApplied<Value>(at input: Value) -> Value?
    where Value: FloatingPoint & Raisable, Value.Power == Value
}
