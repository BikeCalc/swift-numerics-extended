// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols

/// A mathematical transformation that can be applied to a floating-point value.
public protocol MathematicalTransformation {
    /// Applies this transformation to the specified input.
    ///
    /// Intermediate operations use the precision and range of the input type.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The transformed value.
    func applied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value
}
