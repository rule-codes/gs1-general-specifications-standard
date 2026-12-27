#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Decimal
    import GS1_General_Specifications_Standard
    import GS1_General_Specifications_Standard_Decimal
    import Testing

    extension Allocations {
        @Test
        func `decimal of an element string`() throws {
            let element = try GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier("3929"), "300123456789")
            Self.record("GS1.GeneralSpecificationsStandard.ElementString.decimal", expected: 0) {
                Benchmark.consume(element.decimal)
            }
        }
    }
#endif
