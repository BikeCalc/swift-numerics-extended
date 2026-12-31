// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

/// The structure used to compare and hash expressions without evaluating them.
///
/// Each operator retains its operands in their original order and grouping. For example, `Product(2, 3)`
/// and `Product(3, 2)` have different structures, even though both evaluate to six.
///
/// Equal integers have the same identity across integer types. The enclosing expression reuses the stored
/// structure of any operand that has already been type-erased.
internal enum StructuredExpression: Equatable, Hashable, Sendable {
    /// A sum, with the augend followed by the addend.
    ///
    /// - Parameters:
    ///   - augend: The expression to which the addend is added.
    ///   - addend: The expression added to the augend.
    indirect case sum(Self, Self)

    /// A difference, with the minuend followed by the subtrahend.
    ///
    /// - Parameters:
    ///   - minuend: The expression from which the subtrahend is subtracted.
    ///   - subtrahend: The expression subtracted from the minuend.
    indirect case difference(Self, Self)

    /// A product, with the multiplicand followed by the multiplier.
    ///
    /// - Parameters:
    ///   - multiplicand: The expression multiplied by the multiplier.
    ///   - multiplier: The expression by which the multiplicand is multiplied.
    indirect case product(Self, Self)

    /// A quotient, with the dividend followed by the divisor.
    ///
    /// - Parameters:
    ///   - dividend: The expression divided by the divisor.
    ///   - divisor: The expression by which the dividend is divided.
    indirect case quotient(Self, Self)

    /// A power, with the base followed by the exponent.
    ///
    /// - Parameters:
    ///   - base: The expression raised to the specified power.
    ///   - exponent: The integer exponent applied to the base.
    indirect case power(Self, Self)

    /// An integer that fits exactly in `Int64`, stored inline.
    ///
    /// - Parameter value: The exact signed integer value.
    case integer(Int64)

    /// An integer outside the range of `Int64`, stored as a sign and magnitude in least-significant-word order.
    ///
    /// - Parameters:
    ///   - negative: A Boolean value indicating whether the integer is negative.
    ///   - magnitude: The words of the absolute value, starting with the least significant word.
    indirect case wideInteger(negative: Bool, magnitude: Array<UInt>)

    /// The constant representing pi.
    case pi

    /// The constant representing the golden ratio.
    case phi

    /// The symbol for a not-a-number value. Two occurrences of this symbol are structurally equal.
    case nan

    /// An operand whose internal structure is unknown.
    ///
    /// - Parameter operand: The operand identified by its concrete type and value.
    indirect case opaque(Self.Opaque)

    /// An opaque operand identified by its concrete type and value.
    ///
    /// The wrapped expression must be `Sendable`, and each built-in operator requires its operands to be
    /// `Sendable` to satisfy that constraint. The traversal preserves this guarantee even though `AnyHashable`
    /// erases it. This is why `Opaque` can safely declare `@unchecked Sendable`.
    internal struct Opaque: Hashable, @unchecked Sendable {
        /// The operand's concrete type identifier, which distinguishes values that compare equal across types.
        private let typeIdentifier: ObjectIdentifier

        /// The operand's value, preserving its own equality and hashing behavior.
        private let value: AnyHashable

        /// Captures the identity of an operand without inspecting its internal structure.
        ///
        /// - Parameter operand: The operand whose concrete type and value determine its identity.
        fileprivate init(_ operand: any Hashable) {
            self.typeIdentifier = ObjectIdentifier(type(of: operand))
            self.value = AnyHashable(operand)
        }
    }

    /// Captures the structure of a sendable expression without evaluating it.
    ///
    /// - Parameter expression: The expression to represent for equality and hashing.
    internal init(_ expression: AnyMathematicalExpression.Expression) {
        self.init(operand: expression)
    }

    /// Captures an operand without evaluating it.
    ///
    /// If the operand is already type-erased, this initializer reuses its stored structure.
    ///
    /// - Parameter operand: The expression itself or one of its operands, including an integer exponent.
    private init(operand: any Hashable) {
        switch operand {
        // Handle integer literals and decoded integers before checking protocol conformance.
        case let integer as Int:
            self = .integer(Int64(integer))
        case let integer as Int64:
            self = .integer(integer)
        case let erasedExpression as AnyMathematicalExpression:
            self = erasedExpression.structuredExpression
        case let structuredExpression as any StructurableExpression:
            self = structuredExpression.structured(using: Self.init(operand:))
        case let binaryInteger as any BinaryInteger:
            self.init(binaryInteger: binaryInteger)
        case is Pi:
            self = .pi
        case is Phi:
            self = .phi
        case is NaN:
            self = .nan
        default:
            self = .opaque(.init(operand))
        }
    }

    /// Creates a structure that preserves an integer's value independently of its type and bit width.
    ///
    /// Values that fit in `Int64` are stored inline. For larger magnitudes, removing high zero words
    /// ensures that equal values have the same representation across integer widths.
    ///
    /// - Parameter binaryInteger: The binary integer to represent exactly.
    private init<Value>(binaryInteger: Value)
    where Value: BinaryInteger {
        if let integer = Int64(exactly: binaryInteger) {
            self = .integer(integer)
            return
        }

        var words: Array<UInt> = .init(binaryInteger.magnitude.words)
        while words.last == 0 {
            words.removeLast()
        }
        self = .wideInteger(negative: binaryInteger < 0, magnitude: words)
    }
}
