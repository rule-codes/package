#if os(macOS)
    import Diagnostic_Test_Support
    import Foundation
    import Testing

    enum `Compiler Tests` {}

    extension `Compiler Tests` {
        @Suite(.serialized) struct `The compiler preserves package name domains` {
            enum Domain: String, CaseIterable, Sendable {
                case package = "PACKAGE"
                case product = "PRODUCT"
                case target = "TARGET"
            }

            @Test(arguments: Domain.allCases, Domain.allCases)
            func `names can be assigned only within their declared domain`(
                source: Domain,
                destination: Domain
            ) throws {
                let products = try Compiler.Products(holding: "Package", above: Bundle.module)
                let fixture = try #require(Bundle.module.resourceURL)
                    .appendingPathComponent("Name domains.swift")
                let run = try Compiler.run(
                    [
                        "-typecheck", "-swift-version", "6",
                        "-enable-experimental-feature", "Lifetimes",
                        "-module-name", "PackageDomainClient",
                    ] + products.search + [
                        "-D", "SOURCE_\(source.rawValue)",
                        "-D", "DESTINATION_\(destination.rawValue)", fixture.path,
                    ],
                    timeout: .seconds(60)
                )
                #expect(run.succeeded == (source == destination) && !run.signalled, "\(run.output)")
                if source != destination {
                    #expect(run.output.contains("cannot assign value of type"), "\(run.output)")
                    #expect(run.output.contains("arguments to generic parameter 'Tag'"), "\(run.output)")
                }
                #expect(run.resolved, "\(run.output)")
            }
        }
    }
#endif
