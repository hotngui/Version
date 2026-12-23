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

import Foundation
import Testing
import Version

struct VersionCodableTests {
    @Test func savesAsFullVersionString() throws {
        let version = try #require(Version("3.1"))
        let json = try JSONEncoder().encode(version)

        #expect(String(bytes: json, encoding: .utf8) == #""3.1.0""#)
    }

    // Compares descriptions, because `==` wouldn't notice lost build info.
    @Test(arguments: ["3.1.0", "3.1.4-beta.2+exp.5", "99999999999999999999999.0.0"])
    func survivesJSON(input: String) throws {
        let version = try #require(Version(input))
        let json = try JSONEncoder().encode(version)
        let loaded = try JSONDecoder().decode(Version.self, from: json)

        #expect(loaded.description == input)
    }

    @Test func survivesPropertyListInsideAnotherValue() throws {
        let version = try #require(Version("3.1.4-beta.2+exp.5"))
        let propertyList = try PropertyListEncoder().encode([Version(3, 1), version])
        let loaded = try PropertyListDecoder().decode([Version].self, from: propertyList)

        #expect(loaded.map(\.description) == ["3.1.0", "3.1.4-beta.2+exp.5"])
    }

    @Test(arguments: [("3.2", "3.2.0"), ("3.2.0", "3.2.0")])
    func readsServerResponse(input: String, expected: String) throws {
        let json = Data(#"{"version": "\#(input)"}"#.utf8)
        let response = try JSONDecoder().decode([String: Version].self, from: json)

        #expect(response["version"]?.description == expected)
    }

    @Test(arguments: ["", "abc", "1.2.3.4", "v1.2.3"])
    func rejectsInvalidString(input: String) throws {
        let json = Data(#"{"version": "\#(input)"}"#.utf8)
        let error = #expect(throws: DecodingError.self) {
            try JSONDecoder().decode([String: Version].self, from: json)
        }

        guard case .dataCorrupted = error else {
            Issue.record("Expected dataCorrupted, got \(String(describing: error))")
            return
        }
    }

    @Test func rejectsJSONNumber() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode([String: Version].self, from: Data(#"{"version": 3.10}"#.utf8))
        }
    }

    @Test func savesDictionaryKeysAsJSONObject() throws {
        let json = try JSONEncoder().encode([Version(3, 1): "notes"])

        #expect(String(bytes: json, encoding: .utf8) == #"{"3.1.0":"notes"}"#)
    }

    @Test func readsDictionaryKeysFromServer() throws {
        let json = Data(#"{"3.2": "newer", "3.1.4-beta.2+exp.5": "older"}"#.utf8)
        let notes = try JSONDecoder().decode([Version: String].self, from: json)

        #expect(notes[Version(3, 2)] == "newer")
        #expect(notes.keys.sorted().map(\.description) == ["3.1.4-beta.2+exp.5", "3.2.0"])
    }

    @Test func rejectsInvalidDictionaryKey() {
        let error = #expect(throws: DecodingError.self) {
            try JSONDecoder().decode([Version: String].self, from: Data(#"{"v1.2.3": "notes"}"#.utf8))
        }

        guard case .dataCorrupted = error else {
            Issue.record("Expected dataCorrupted, got \(String(describing: error))")
            return
        }
    }
}
