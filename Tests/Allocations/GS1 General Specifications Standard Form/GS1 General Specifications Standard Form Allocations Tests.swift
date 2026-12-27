#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Form
    import GS1_General_Specifications_Standard
    import GS1_General_Specifications_Standard_Form
    import Testing

    extension Allocations {
        @Test
        func `form coder of a key`() {
            Self.record("GS1.GeneralSpecificationsStandard.Key.fields", expected: 0) {
                Benchmark.consume(GS1.GeneralSpecificationsStandard.GTIN.fields)
            }
        }
    }
#endif
