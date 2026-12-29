# iso-9899

An independent implementation of ISO 9899. Not affiliated with, endorsed by or certified by ISO.

Use this package when you need the C standard library from Swift without Foundation: the math functions, errno, the string and memory functions, and in the hosted library character classes, number parsing and allocation.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/iso-9899", branch: "main")`
- `.product(name: "ISO 9899", package: "iso-9899")`
- `.product(name: "ISO 9899 String", package: "iso-9899")`, which needs `traits: ["String"]` on the `.package` line

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `ISO 9899` (library)
- `ISO 9899 String` (library)

## Traits

- `String`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ISO_9899

- `Double.C` (struct)
- `Float.C` (struct)
- `ISO.9899` (enum)
- `ISO.9899.Ctype` (enum)
- `ISO.9899.Errno` (enum)
- `ISO.9899.Errno.Code` (struct)
- `ISO.9899.Errno.Require` (enum)
- `ISO.9899.Errno.Require.Error` (enum)
- `ISO.9899.Math` (enum)
- `ISO.9899.Math.Constants` (enum)
- `ISO.9899.Math.FloatingPointClass` (enum)
- `ISO.9899.Stdio` (enum)
- `ISO.9899.Stdio.Stream` (enum)
- `ISO.9899.Stdlib` (enum)
- `ISO.9899.Stdlib.Conversion` (enum)
- `ISO.9899.Stdlib.Environment` (enum)
- `ISO.9899.Stdlib.Memory` (enum)
- `ISO.9899.Stdlib.Random` (enum)
- `ISO.9899.String` (struct)
- `ISO.9899.String.Borrowed` (typealias)
- `ISO.9899.String.Char` (typealias)
- `ISO.9899.String.Comparison` (enum)
- `ISO.9899.String.Concatenation` (enum)
- `ISO.9899.String.Copy` (enum)
- `ISO.9899.String.Length` (enum)
- `ISO.9899.String.Memory` (enum)
- `ISO.9899.String.Order` (enum)
- `ISO.9899.String.Search` (enum)
