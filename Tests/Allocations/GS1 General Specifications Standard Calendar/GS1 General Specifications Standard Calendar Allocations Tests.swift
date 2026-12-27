#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Calendar_Gregorian
    import GS1_General_Specifications_Standard
    import GS1_General_Specifications_Standard_Calendar
    import Testing

    extension Allocations {
        @Test
        func `date of an element string`() throws {
            let element = try GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier("11"), "160200")
            let year = Calendar.Gregorian.Year(rawValue: 2026)
            Self.record("GS1.GeneralSpecificationsStandard.ElementString.Date.init(_:in:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.ElementString.Date.Error) {
                    Benchmark.consume(try GS1.GeneralSpecificationsStandard.ElementString.Date(element, in: year))
                } catch {}
            }
        }
    }
#endif
