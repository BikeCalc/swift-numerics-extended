// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import NumericsExtended
import Testing

@Suite("AffineTransformation BitwiseCopyable Tests")
internal struct AffineTransformationBitwiseCopyableTests {
    internal init() {}

    @Test(
        "Bitwise copying preserves values",
        arguments: [
            .init(coefficient: 1, constant: 2),
            .init(coefficient: -1, constant: 2),
            .init(coefficient: 1, constant: -2),
            .init(coefficient: -1, constant: -2)
        ] as Array<AffineTransformation<Int, Int>>
    )
    internal func bitwiseCopyPreservesValue(value: AffineTransformation<Int, Int>) {
        let copy: AffineTransformation<Int, Int> = withUnsafeBytes(of: value) { bytes in
            bytes.loadUnaligned(as: AffineTransformation<Int, Int>.self)
        }
        #expect(copy.coefficient == value.coefficient)
        #expect(copy.constant == value.constant)
    }
}
