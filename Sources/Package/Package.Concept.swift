extension Package {

    /// The concept a name claims: what a package `swift-file-system`, a product `File System`, a target `File System`
    /// and a type `File.System` have in common, so that two names can be asked whether they claim the same one.
    ///
    /// The concept is the name in lower case with only its letters and numbers kept. Hyphens, spaces, underscores,
    /// backticks, dots and every other character are dropped, so how a name separates its words never matters, and
    /// neither does its letter case. Nothing else is folded: a plural and its singular are two concepts.
    ///
    /// A name without any letter or number claims the empty concept, and all such names claim the same one.
    public struct Concept: Swift.Sendable, Swift.Hashable {

        /// The concept as text: lower case, letters and numbers only. Two concepts are equal when their texts are.
        public let text: Swift.String
    }
}

extension Package.Concept {

    /// The concept a package's name claims. One leading `swift-`, spelled exactly so, is not part of it:
    /// `swift-file-system` claims `filesystem`, and `swift` alone claims `swift`.
    public init(_ name: Package.Name) {
        let spelling = name.underlying
        self.init(spelling: spelling.hasPrefix("swift-") ? spelling.dropFirst("swift-".count) : spelling[...])
    }

    /// The concept a product's name claims: `File System` claims `filesystem`. No prefix is taken off.
    public init(_ name: Package.Product.Name) {
        self.init(spelling: name.underlying)
    }

    /// The concept a target's name claims: `File System` claims `filesystem`. No prefix is taken off.
    public init(_ name: Package.Target.Name) {
        self.init(spelling: name.underlying)
    }

    /// The concept a type claims by its dotted path, given one component at a time: `["File", "System"]`, for
    /// `File.System`, claims `filesystem`. Components are joined as they are, backticks included or not, and an empty
    /// path claims the empty concept.
    public init(type path: some Swift.Sequence<some Swift.StringProtocol>) {
        self.init(text: path.reduce(into: "") { $0 += Self(spelling: $1).text })
    }

    private init(spelling: some Swift.StringProtocol) {
        self.init(text: Swift.String(spelling.lowercased().filter { $0.isLetter || $0.isNumber }))
    }
}

extension Package.Concept: Swift.CustomStringConvertible {

    public var description: Swift.String { text }
}
