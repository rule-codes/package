extension Package {

    @frozen public enum Product: Swift.Sendable {}
}

extension Package.Product {

    public typealias Name = Tagged<Package.Product, Swift.String>
}
