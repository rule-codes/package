import Package
import Testing

enum `Package.Concept Tests` {}

extension `Package.Concept Tests` {
    @Suite
    struct `Names that claim one concept compare equal` {
    }
}

extension `Package.Concept Tests`.`Names that claim one concept compare equal` {
    @Suite struct `Each kind of name states its concept` {}

    @Suite struct `Only letters and numbers count` {}

    @Suite struct `Only a package name loses a prefix` {}

    @Suite struct `Concepts are values` {}
}

extension `Package.Concept Tests`.`Names that claim one concept compare equal`.`Each kind of name states its concept` {
    @Test
    func `a package name claims its words without the swift prefix`() {
        let name: Package.Name = "swift-file-system"
        #expect(Package.Concept(name).text == "filesystem")
    }

    @Test
    func `a product name claims its words`() {
        let name: Package.Product.Name = "File System"
        #expect(Package.Concept(name).text == "filesystem")
    }

    @Test
    func `a target name claims its words`() {
        let name: Package.Target.Name = "File System"
        #expect(Package.Concept(name).text == "filesystem")
    }

    @Test
    func `a type claims the components of its path`() {
        #expect(Package.Concept(type: ["File", "System"]).text == "filesystem")
        #expect(Package.Concept(type: ["File"]).text == "file")
        #expect(Package.Concept(type: "File.System".split(separator: ".")).text == "filesystem")
    }

    @Test
    func `a package, its product, its target and its type claim the same concept`() {
        let package: Package.Name = "swift-file-system"
        let product: Package.Product.Name = "File System"
        let target: Package.Target.Name = "File System"
        let type = Package.Concept(type: ["File", "System"])
        #expect(Package.Concept(package) == type)
        #expect(Package.Concept(product) == type)
        #expect(Package.Concept(target) == type)
    }

    @Test
    func `different words claim different concepts`() {
        let package: Package.Name = "swift-file-system"
        let product: Package.Product.Name = "File"
        #expect(Package.Concept(package) != Package.Concept(product))
        #expect(Package.Concept(package) != Package.Concept(type: ["File", "Path"]))
    }
}

extension `Package.Concept Tests`.`Names that claim one concept compare equal`.`Only letters and numbers count` {
    @Test
    func `letter case never matters`() {
        let upper: Package.Product.Name = "HTML Rendering"
        let lower: Package.Product.Name = "html rendering"
        #expect(Package.Concept(upper) == Package.Concept(lower))
        #expect(Package.Concept(type: ["HTML", "Rendering"]).text == "htmlrendering")
    }

    @Test
    func `numbers are kept in every kind of name`() {
        let package: Package.Name = "swift-rfc-9110"
        let product: Package.Product.Name = "RFC 9110"
        #expect(Package.Concept(package).text == "rfc9110")
        #expect(Package.Concept(product).text == "rfc9110")
        #expect(Package.Concept(type: ["RFC", "9110"]).text == "rfc9110")
    }

    @Test
    func `backticks in a type path are dropped`() {
        let package: Package.Name = "swift-rfc-9110"
        #expect(Package.Concept(type: ["RFC", "`9110`"]) == Package.Concept(package))
        #expect(Package.Concept(type: ["`RFC`", "`9110`"]) == Package.Concept(type: ["RFC", "9110"]))
    }

    @Test
    func `underscores are dropped in every kind of name`() {
        let package: Package.Name = "swift-file_system"
        let target: Package.Target.Name = "File_System"
        #expect(Package.Concept(package).text == "filesystem")
        #expect(Package.Concept(target).text == "filesystem")
        #expect(Package.Concept(type: ["File_System"]).text == "filesystem")
        #expect(Package.Concept(type: ["_File", "System"]).text == "filesystem")
    }

    @Test
    func `dots, spaces and other separators are dropped in every kind of name`() {
        let package: Package.Name = "swift-file.system"
        let spaced: Package.Name = "swift-file system"
        let product: Package.Product.Name = "File-System"
        #expect(Package.Concept(package).text == "filesystem")
        #expect(Package.Concept(spaced).text == "filesystem")
        #expect(Package.Concept(product).text == "filesystem")
        #expect(Package.Concept(type: ["File.System"]).text == "filesystem")
    }

    @Test
    func `letters outside ASCII are letters`() {
        let product: Package.Product.Name = "Café Été"
        #expect(Package.Concept(product).text == "caféété")
    }

    @Test
    func `a plural and its singular are two concepts`() {
        let plural: Package.Name = "swift-buffers"
        #expect(Package.Concept(plural) != Package.Concept(type: ["Buffer"]))
        #expect(Package.Concept(plural).text == "buffers")
    }
}

extension `Package.Concept Tests`.`Names that claim one concept compare equal`.`Only a package name loses a prefix` {
    @Test
    func `a product or a target keeps a leading swift`() {
        let product: Package.Product.Name = "swift-format"
        let target: Package.Target.Name = "swift-format"
        let package: Package.Name = "swift-format"
        #expect(Package.Concept(product).text == "swiftformat")
        #expect(Package.Concept(target).text == "swiftformat")
        #expect(Package.Concept(package).text == "format")
    }

    @Test
    func `a type path keeps a leading swift`() {
        #expect(Package.Concept(type: ["Swift", "Format"]).text == "swiftformat")
        #expect(Package.Concept(type: ["swift-format"]).text == "swiftformat")
    }

    @Test
    func `the prefix is taken off once`() {
        let name: Package.Name = "swift-swift-syntax"
        #expect(Package.Concept(name).text == "swiftsyntax")
    }

    @Test
    func `the prefix is spelled in lower case with its hyphen`() {
        let capitalised: Package.Name = "Swift-Syntax"
        let bare: Package.Name = "swift"
        let joined: Package.Name = "swiftsyntax"
        let spaced: Package.Name = "swift syntax"
        #expect(Package.Concept(capitalised).text == "swiftsyntax")
        #expect(Package.Concept(bare).text == "swift")
        #expect(Package.Concept(joined).text == "swiftsyntax")
        #expect(Package.Concept(spaced).text == "swiftsyntax")
    }

    @Test
    func `a package name without the prefix claims all its words`() {
        let name: Package.Name = "File-System"
        #expect(Package.Concept(name).text == "filesystem")
    }
}

extension `Package.Concept Tests`.`Names that claim one concept compare equal`.`Concepts are values` {
    @Test
    func `names without a letter or a number claim the empty concept`() {
        let empty: Package.Name = ""
        let prefix: Package.Name = "swift-"
        let hyphens: Package.Product.Name = "- -"
        let noComponents: [Swift::String] = []
        #expect(Package.Concept(empty).text.isEmpty)
        #expect(Package.Concept(prefix) == Package.Concept(empty))
        #expect(Package.Concept(hyphens) == Package.Concept(empty))
        #expect(Package.Concept(type: noComponents) == Package.Concept(empty))
        #expect(Package.Concept(type: ["`", "_"]) == Package.Concept(empty))
    }

    @Test
    func `a concept is its own concept`() {
        let name: Package.Name = "swift-file-system"
        let concept = Package.Concept(name)
        #expect(Package.Concept(type: [concept.text]) == concept)
    }

    @Test
    func `hashed collections key on the concept`() {
        let package: Package.Name = "swift-file-system"
        let product: Package.Product.Name = "File System"
        let other: Package.Target.Name = "File Path"
        var set: Swift::Set<Package.Concept> = []
        set.insert(Package.Concept(package))
        set.insert(Package.Concept(product))
        set.insert(Package.Concept(type: ["File", "System"]))
        set.insert(Package.Concept(other))
        #expect(set.count == 2)
    }

    @Test
    func `a concept describes itself as its text`() {
        let name: Package.Name = "swift-file-system"
        #expect("\(Package.Concept(name))" == "filesystem")
    }
}
