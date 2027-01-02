// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import NumericsExtended
import Testing

@Suite("LinearTransformation BitwiseCopyable Tests")
internal struct LinearTransformationBitwiseCopyableTests {
    internal init() {}

    @Test(
        "Bitwise copying preserves values",
        arguments: [
            .init(coefficient: 1),
            .init(coefficient: -1),
            .init(coefficient: 2),
            .init(coefficient: -2)
        ] as Array<LinearTransformation<Int>>
    )
    internal func bitwiseCopyPreservesValue(value: LinearTransformation<Int>) {
        let copy: LinearTransformation<Int> = withUnsafeBytes(of: value) { bytes in
            bytes.loadUnaligned(as: LinearTransformation<Int>.self)
        }
        #expect(copy.coefficient == value.coefficient)
    }
}
