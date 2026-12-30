// This source file is part of the Numerics Extended open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Numerics Extended project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Numerics Extended project authors

import ExperimentalNumericProtocols
import StandardNumericTypes

extension SingleValueDecodingContainer {
    /// Decodes an integer without passing through a floating-point representation.
    ///
    /// - Returns: The integer in a supported signed or unsigned type.
    /// - Throws: A decoding error if the value cannot be decoded as a supported integer.
    internal func decodeInteger() throws -> any BinaryInteger & MathematicalExpression & Encodable & Sendable {
        do {
            return try self.decode(Int64.self)
        } catch let error {
            if let value = try? self.decode(UInt64.self) {
                return value
            }

            if #available(iOS 18.0, macCatalyst 18.0, macOS 15.0, tvOS 18.0, visionOS 2.0, watchOS 11.0, *) {
                if let value = try? self.decode(Int128.self) {
                    return value
                }

                if let value = try? self.decode(UInt128.self) {
                    return value
                }
            }

            throw error
        }
    }
}
