// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

/// A type that can represent signaling NaN values.
///
/// Under default IEEE 754 behavior, using a signaling NaN in arithmetic such as addition raises the invalid-operation
/// flag and produces a NaN that no longer signals. The flag can be inspected separately from the result.
public protocol RepresentableBySignalingNaN: RepresentableByNaN {
    /// A boolean value indicating whether this instance is a signaling not-a-number value.
    var isSignalingNaN: Bool { get }

    /// The value representing a signaling NaN (not a number).
    static var signalingNaN: Self { get }
}
