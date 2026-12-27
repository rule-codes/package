# package

Use this package when code passes Swift package, product or target names around and must not confuse one kind of name for another.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/package", branch: "main")`
- `.product(name: "Package", package: "package")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Package` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Package

- `Package` (enum)
- `Package.Concept` (struct)
- `Package.Module` (struct)
- `Package.Name` (typealias)
- `Package.Product` (enum)
- `Package.Product.Name` (typealias)
- `Package.Target` (enum)
- `Package.Target.Name` (typealias)
