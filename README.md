# Version

A Swift package with one type, `Version`, that represents a version number as defined by [Semantic Versioning](https://semver.org).
You can create one from a string or from numbers, compare two of them, and save them with `Codable`.

It works on iOS, iPadOS, macOS, tvOS, visionOS and watchOS, version 26 or later, and needs Swift 6.2 or later. It has no
dependencies.

## Installation

In Xcode, choose **File > Add Package Dependencies…** and enter:

```
https://github.com/hotngui/Version.git
```

Or add it to your own `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/hotngui/Version.git", from: "1.0.0")
],
targets: [
    .target(name: "YourApp", dependencies: [.product(name: "Version", package: "Version")])
]
```

## Does the app need updating?

```swift
import Foundation
import Version

func needsUpdate(to latestString: String) -> Bool {
    guard let currentString = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String,
          let current = Version(currentString),
          let latest = Version(latestString) else { return false }

    return current < latest
}
```

Finding out what the latest version is, and telling people about it, is up to the app.

## Creating a version

```swift
Version("3.1.0-beta.2+exp.5")             // from a string; nil if it isn't a version
Version(3, 1, 0)                          // from numbers; always works
Version(major: 3, minor: 1, patch: 0)     // the same, with names
```

Missing numbers are zero, so `Version("3.1")`, `Version(3, 1)` and `Version(3, 1, 0)` are all `3.1.0`. This is the only place the
package is more relaxed than semver.org, and it's there because many apps use two-part version numbers.

Everything else that semver doesn't allow gives nil:

| String | Why it gives nil |
|---|---|
| `v1.2.3` | No prefixes |
| `" 1.2.3"`, `"1.2.3\n"` | No spaces or line breaks. Trim the string first if it might have them. |
| `1.01` | No leading zeros. The App Store allows such a version number, so avoid them in apps that use this package. |
| `1.2.3.4` | At most three numbers |

The numbers are `UInt`, so a negative number doesn't compile. Convert an `Int` variable first: `Version(UInt(major))`.

## Reading a version

Every part is a string:

```swift
if let version = Version("3.1-beta.2+exp.5") {
    version.major           // "3"
    version.minor           // "1"
    version.patch           // "0"
    version.preRelease      // "beta.2", or nil when there is none
    version.build           // "exp.5", or nil when there is none
    version.description     // "3.1.0-beta.2+exp.5"
}
```

## Comparing

`<`, `>` and `==` follow semver's rules, so `1.9.0` is earlier than `1.10.0`, and `1.0.0-beta` is earlier than `1.0.0`.

Build info is ignored, as semver requires: `1.0.0+1` and `1.0.0+2` are equal. Compare `description` if you need to tell them apart.

## Saving and loading

A version is saved as one string, so a server's `{"version": "3.2.0"}` can be decoded directly. A string that isn't a version throws
`DecodingError.dataCorrupted`.

Versions also work as dictionary keys. `[Version: String]` is saved as an object, such as `{"3.2.0": "Bug fixes"}`. Two things to know:

- If the object has the same version twice, such as `3.2` and `3.2.0`, only one of them is kept.
- Don't use `JSONEncoder`'s `.convertToSnakeCase` with such a dictionary. It rewrites capital letters in the keys, so `1.0.0-RC.1` becomes
  `1.0.0-_rc.1`, which can't be read back.

`PropertyListEncoder` can't save a single string by itself, so it can't save a lone `Version`. It works when the version is inside
another value, such as a struct or an array. `JSONEncoder` can do both.

## Name clash

The package and the type are both called `Version`. If your project has another `Version`, write `Version::Version` for this one. That
needs Swift 6.3 or later.

## License

MIT. See [LICENSE](LICENSE).
