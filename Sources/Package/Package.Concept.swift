extension Package {

    @frozen public struct Concept: Swift.Sendable, Swift.Hashable {

        public let text: Swift.String
    }
}

extension Package.Concept {

    public init(_ name: Package.Name) {
        let spelling = name.underlying
        self.init(spelling: spelling.hasPrefix("swift-") ? spelling.dropFirst("swift-".count) : spelling[...])
    }

    public init(_ name: Package.Product.Name) {
        self.init(spelling: name.underlying)
    }

    public init(_ name: Package.Target.Name) {
        self.init(spelling: name.underlying)
    }

    @inlinable
    public init(type path: some Swift.Sequence<some Swift.StringProtocol>) {
        var text = ""
        for spelling in path {
            for character in spelling.lowercased() where character.isLetter || character.isNumber {
                text.append(character)
            }
        }
        self.text = text
    }

    private init(spelling: some Swift.StringProtocol) {
        self.init(text: Swift.String(spelling.lowercased().filter { $0.isLetter || $0.isNumber }))
    }
}

extension Package.Concept: Swift.CustomStringConvertible {

    public var description: Swift.String { text }
}
