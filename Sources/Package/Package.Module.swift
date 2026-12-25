extension Package {

    @frozen public struct Module: Swift.Hashable, Swift.Sendable {

        public let name: Swift.String
    }
}

extension Package.Module {

    public init(of target: Swift.String) {
        let name = Swift.String(target.map { $0.isLetter || $0.isNumber || $0 == "_" ? $0 : "_" })
        guard name.first?.isNumber == true else {
            self.init(name: name)
            return
        }
        self.init(name: "_" + name.dropFirst())
    }
}
