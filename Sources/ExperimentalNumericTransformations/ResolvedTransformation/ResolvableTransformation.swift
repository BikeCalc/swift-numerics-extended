// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import ExperimentalNumericProtocols

/// An invertible transformation that can be resolved in a specific floating-point type.
///
/// Use `ResolvableTransformation` as a generic constraint when several inputs share the same transformation.
///
/// - Warning: Do not declare new conformances to `ResolvableTransformation`. Only conformances provided by Numerics
/// Extended are supported.
public protocol ResolvableTransformation: InvertibleTransformation {
    /// Evaluates the transformation's parameters in the specified floating-point type.
    ///
    /// - Parameter type: The floating-point type used to evaluate the parameters.
    /// - Returns: A transformation that reuses the evaluated parameters in either direction.
    func resolved<Value>(as type: Value.Type) -> ResolvedTransformation<Value>
    where Value: FloatingPoint & Raisable, Value.Power == Value
}
