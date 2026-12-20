#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Package
    import Testing

    extension Allocations {
        @Test
        func `A concept from a name`() {
            let package = Package.Name(_unchecked: "swift-json")
            let product = Package.Product.Name(_unchecked: "JSON Coder")
            let target = Package.Target.Name(_unchecked: "JSON Tests")
            Self.record("Package.Concept.init(_: Package.Name)", expected: 0) { Benchmark.consume(Package.Concept(package)) }
            Self.record("Package.Concept.init(_: Package.Product.Name)", expected: 0) { Benchmark.consume(Package.Concept(product)) }
            Self.record("Package.Concept.init(_: Package.Target.Name)", expected: 0) { Benchmark.consume(Package.Concept(target)) }
        }

        @Test
        func `A concept from a type path`() {
            let path = ["JSON", "Coder"]
            Self.record("Package.Concept.init(type:)", expected: 0) { Benchmark.consume(Package.Concept(type: path)) }
        }

        @Test
        func `The description of a concept`() {
            let concept = Package.Concept(Package.Name(_unchecked: "swift-json"))
            Self.record("Package.Concept.description", expected: 0) { Benchmark.consume(concept.description) }
        }
    }
#endif
