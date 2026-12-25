// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import CoreNumericProtocols
import DecimalCore
import Numerics

// MARK: - ApproximatelyEquatable

@available(anyAppleOS 26.0, *)
extension Decimal128: ApproximatelyEquatable {
    public typealias AbsoluteTolerance = Self

    public typealias RelativeTolerance = Self
}
