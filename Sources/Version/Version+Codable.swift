// -----------------------------------------------------------------------------
// Created by Joey Jarosz on 12/23/26.
// Copyright (c) 2026 hot-n-GUI, LLC. All rights reserved.
//
// LinkedIn: https://www.linkedin.com/in/joeyjarosz/
// Website: https://www.hotngui.com
// Github: https://github.com/hotngui
// YouTube 1: https://www.youtube.com/@GeorgeKnowsCode
// YouTube 2: https://www.youtube.com/@GamblingGeorgeRose
// -----------------------------------------------------------------------------

/// A version is saved as one string, its `description`, so it reads directly from a server's `"version": "3.2.0"`.
extension Version: Codable {
    /// Follows the same rules as `init(_:)`, and throws `DecodingError.dataCorrupted` for a string that isn't a version.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        let string = try container.decode(String.self)

        guard let version = Version(string) else {
            throw DecodingError.dataCorruptedError(in: container, debugDescription: "\"\(string)\" is not a semantic version.")
        }

        self = version
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(description)
    }
}

/// Saves a dictionary with versions as its keys as an object, such as `{"3.2.0": "notes"}`. Without this, Swift would save it as a
/// list of alternating keys and values.
extension Version: CodingKeyRepresentable {
    public var codingKey: any CodingKey {
        VersionCodingKey(stringValue: description)
    }

    public init?<Key: CodingKey>(codingKey: Key) {
        self.init(codingKey.stringValue)
    }
}
