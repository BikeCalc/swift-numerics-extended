// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import NumericsExtended
import Testing

@Suite("Quotient BitwiseCopyable Tests")
internal struct QuotientBitwiseCopyableTests {
    internal init() {}

    @Test(
        "Bitwise copying preserves values",
        arguments: [
            .init(1, 2),
            .init(-1, 2),
            .init(1, -2),
            .init(-1, -2)
        ] as Array<Quotient<Int, Int>>
    )
    internal func bitwiseCopyPreservesValue(value: Quotient<Int, Int>) {
        let copy: Quotient<Int, Int> = withUnsafeBytes(of: value) { bytes in
            bytes.loadUnaligned(as: Quotient<Int, Int>.self)
        }
        #expect(copy.dividend == value.dividend)
        #expect(copy.divisor == value.divisor)
    }
}
