#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GS1_General_Specifications_Standard
    import GS1_General_Specifications_Standard_JSON
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `JSON coder of a key`() {
            Self.record("GS1.GeneralSpecificationsStandard.Key.coder", expected: 0) {
                Benchmark.consume(GS1.GeneralSpecificationsStandard.GTIN.coder)
            }
        }
    }
#endif
