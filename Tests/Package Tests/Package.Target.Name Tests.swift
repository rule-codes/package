import Package
import Testing

enum `Package.Target.Name Tests` {}

extension `Package.Target.Name Tests` {
    @Suite
    struct `Target names preserve their declared values` {
    }
}

extension `Package.Target.Name Tests`.`Target names preserve their declared values` {
    @Suite struct `Names retain their values` {}

    @Suite struct `Names accept permissive input` {}

    @Suite struct `Names preserve their domain` {}
}

extension `Package.Target.Name Tests`.`Target names preserve their declared values`.`Names retain their values` {
    @Test
    func `names can be constructed from string literals`() {
        let name: Package.Target.Name = "Package"
        #expect(name.underlying == "Package")
    }

    @Test
    func `equal names compare equal`() {
        let a: Package.Target.Name = "Package"
        let b: Package.Target.Name = "Package"
        #expect(a == b)
    }

    @Test
    func `hashed collections distinguish name values`() {
        var set: Swift::Set<Package.Target.Name> = []
        set.insert("Package")
        set.insert("Package Tests")
        #expect(set.count == 2)
    }
}
