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

@Suite("Decimal128 DecimalFloatingPoint Tests")
internal struct Decimal128DecimalFloatingPointTests {
    internal init() {}

    @Test("Decimal128 has 34 significant digits in base ten")
    @available(anyAppleOS 26.0, *)
    internal func decimalFormat() {
        let result: (radix: Int, significandDigitCount: Int) = genericDecimalFormat(Decimal128.self)
        #expect(result.radix == 10)
        #expect(result.significandDigitCount == 34)
    }
}
