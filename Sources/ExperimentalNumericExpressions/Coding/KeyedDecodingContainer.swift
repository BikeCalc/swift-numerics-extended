// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

extension KeyedDecodingContainer {
    /// Decodes a signed or unsigned integer without specifying its concrete type.
    ///
    /// - Parameter key: The key associated with the integer.
    /// - Returns: The integer in a supported signed or unsigned type.
    /// - Throws: A decoding error if the key is missing or the value cannot be decoded as a supported integer.
    internal func decodeInteger(forKey key: Key) throws -> any BinaryInteger & Encodable & Sendable {
        guard self.contains(key) == true else {
            throw DecodingError.keyNotFound(
                key,
                .init(
                    codingPath: self.codingPath,
                    debugDescription: "Expected an integer for key '\(key.stringValue)'."
                )
            )
        }

        let decoder: any Decoder = try self.superDecoder(forKey: key)
        let container: any SingleValueDecodingContainer = try decoder.singleValueContainer()
        return try container.decodeInteger()
    }
}
