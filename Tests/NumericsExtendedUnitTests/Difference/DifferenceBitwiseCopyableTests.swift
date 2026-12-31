// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import NumericsExtended
import Testing

@Suite("Difference BitwiseCopyable Tests")
internal struct DifferenceBitwiseCopyableTests {
    internal init() {}

    @Test(
        "Bitwise copying preserves values",
        arguments: [
            .init(1, 2),
            .init(-1, 2),
            .init(1, -2),
            .init(-1, -2)
        ] as Array<Difference<Int, Int>>
    )
    internal func bitwiseCopyPreservesValue(value: Difference<Int, Int>) {
        let copy: Difference<Int, Int> = withUnsafeBytes(of: value) { bytes in
            bytes.loadUnaligned(as: Difference<Int, Int>.self)
        }
        #expect(copy.minuend == value.minuend)
        #expect(copy.subtrahend == value.subtrahend)
    }
}
