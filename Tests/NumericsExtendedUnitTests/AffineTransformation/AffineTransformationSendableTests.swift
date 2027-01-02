// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import NumericsExtendedTestSupport
import Testing

@testable import NumericsExtended

@Suite("AffineTransformation Sendable Tests")
internal struct AffineTransformationSendableTests {
    internal init() {}

    @Test(
        "Transferring between tasks preserves the value",
        arguments: [
            .init(coefficient: 1, constant: 2),
            .init(coefficient: -1, constant: 2),
            .init(coefficient: 1, constant: -2),
            .init(coefficient: -1, constant: -2)
        ] as Array<AffineTransformation<Int, Int>>
    )
    internal func transferPreservesValue(value: AffineTransformation<Int, Int>) async {
        let result: AffineTransformation<Int, Int> = await genericTransfer(value)
        #expect(result.coefficient == value.coefficient)
        #expect(result.constant == value.constant)
    }
}
