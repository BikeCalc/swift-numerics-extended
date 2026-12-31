// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

/// A mathematical expression representing a predefined named value.
///
/// The string identifier is stable across instances and independent of the display symbol and numeric representation.
///
/// You can use `MathematicalConstant` as a generic constraint.
///
/// - Warning: Do not declare new conformances to `MathematicalConstant`. Only conformances provided by Numerics
/// Extended are supported.
public protocol MathematicalConstant: MathematicalExpression, Hashable, Identifiable, Sendable
where ID == String {
    /// Creates the constant without evaluating it.
    init()
}

extension MathematicalConstant {
    /// A mathematical constant binds more tightly than any operator.
    public static var precedenceGroup: PrecedenceGroup {
        return .init(precedence: .max, associativity: .none)
    }
}

extension MathematicalConstant
where Self: CustomStringConvertible {
    /// The constant's identifier, used when the constant supplies no mathematical symbol.
    public var description: String {
        return self.id
    }
}

extension MathematicalConstant
where Self: Decodable {
    /// Decodes the expression by its identifier.
    ///
    /// - Parameter decoder: The decoder containing the expression.
    /// - Throws: A decoding error if the constant identifier is missing or incorrect.
    public init(from decoder: any Decoder) throws {
        let container: any SingleValueDecodingContainer = try decoder.singleValueContainer()
        let identifier: Self.ID = try container.decode(Self.ID.self)
        self.init()

        guard identifier == self.id else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Expected the mathematical constant with identifier \(self.id)."
            )
        }
    }
}

extension MathematicalConstant
where Self: Encodable {
    /// Encodes the expression's identifier without evaluating it.
    ///
    /// - Parameter encoder: The encoder receiving the expression.
    /// - Throws: An encoding error if the identifier cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container: any SingleValueEncodingContainer = encoder.singleValueContainer()
        try container.encode(self.id)
    }
}
