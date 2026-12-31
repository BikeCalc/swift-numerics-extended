// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols

/// A mathematical transformation that can be applied to a floating-point value.
///
/// You can use `MathematicalTransformation` as a generic constraint.
///
/// - Warning: Do not declare new conformances to `MathematicalTransformation`. Only conformances provided by Numerics
/// Extended are supported.
public protocol MathematicalTransformation {
    /// Classifies the injectivity of the transformation after evaluating its parameters in the specified type.
    ///
    /// Parameters are evaluated in the specified type. Rounding during application can still produce
    /// equal floating-point results for distinct inputs.
    ///
    /// The default implementation infers injectivity from monotonicity. Nonmonotonic transformations
    /// can provide their own classification.
    ///
    /// - Parameter type: The floating-point type used to evaluate the parameters.
    /// - Returns: The injectivity of the mapping, or `nil` if the mapping is undefined or its injectivity is unknown.
    func injectivity<Value>(as type: Value.Type) -> Injectivity?
    where Value: FloatingPoint & Raisable, Value.Power == Value

    /// Classifies the linearity of the transformation after evaluating its parameters in the specified type.
    ///
    /// - Parameter type: The floating-point type used to evaluate the parameters.
    /// - Returns: The most specific classification, or `nil` if the mapping is undefined or its linearity is unknown.
    func linearity<Value>(as type: Value.Type) -> Linearity?
    where Value: FloatingPoint & Raisable, Value.Power == Value

    /// Classifies the transformation after evaluating its parameters in the specified type.
    ///
    /// The classification describes the mathematical function over its domain. Floating-point rounding during
    /// application can still produce equal results for distinct inputs.
    ///
    /// - Parameter type: The floating-point type used to evaluate the parameters.
    /// - Returns: The most specific classification, or `nil` if the function is undefined or its behavior is unknown.
    func monotonicity<Value>(as type: Value.Type) -> Monotonicity?
    where Value: FloatingPoint & Raisable, Value.Power == Value

    /// Applies this transformation to the specified input.
    ///
    /// Intermediate operations use the precision and range of the input type.
    ///
    /// - Parameter input: The floating-point value to transform.
    /// - Returns: The transformed value.
    func applied<Value>(at input: Value) -> Value
    where Value: FloatingPoint & Raisable, Value.Power == Value
}

extension MathematicalTransformation {
    public func injectivity<Value>(as type: Value.Type) -> Injectivity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return self.monotonicity(as: type)?.inferredInjectivity
    }

    public func linearity<Value>(as type: Value.Type) -> Linearity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return nil
    }

    public func monotonicity<Value>(as type: Value.Type) -> Monotonicity?
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        return nil
    }
}
