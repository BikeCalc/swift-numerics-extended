// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

/// A mathematical expression representing a predefined named value.
///
/// The name identifies the expression independently of its display symbol and numeric representation.
///
/// You can use `MathematicalConstant` as a generic constraint.
///
/// - Warning: Do not declare new conformances to `MathematicalConstant`. Only conformances provided by Numerics
/// Extended are supported.
public protocol MathematicalConstant: MathematicalExpression, Hashable, Sendable {
    /// Creates the constant without evaluating it.
    init()

    /// The stable name that identifies this constant.
    static var name: String { get }
}

extension MathematicalConstant {
    /// A mathematical constant binds more tightly than any operator.
    public static var precedenceGroup: PrecedenceGroup {
        return .init(precedence: .max, associativity: .none)
    }
}

extension MathematicalConstant
where Self: Decodable {
    /// Decodes the expression by its name.
    ///
    /// - Parameter decoder: The decoder containing the expression.
    /// - Throws: A decoding error if the constant name is missing or incorrect.
    public init(from decoder: any Decoder) throws {
        let container: any SingleValueDecodingContainer = try decoder.singleValueContainer()
        guard try container.decode(String.self) == Self.name else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Expected the expression named \(Self.name)."
            )
        }

        self.init()
    }
}

extension MathematicalConstant
where Self: Encodable {
    /// Encodes the expression's name without evaluating it.
    ///
    /// - Parameter encoder: The encoder receiving the expression.
    /// - Throws: An encoding error if the name cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container: any SingleValueEncodingContainer = encoder.singleValueContainer()
        try container.encode(Self.name)
    }
}
