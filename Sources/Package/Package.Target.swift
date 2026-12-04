extension Package {

    public enum Target: Swift.Sendable {}
}

extension Package.Target {

    public typealias Name = Tagged<Package.Target, Swift.String>
}

@available(*, deprecated, renamed: "Package.Target")
public typealias Target = Package.Target
