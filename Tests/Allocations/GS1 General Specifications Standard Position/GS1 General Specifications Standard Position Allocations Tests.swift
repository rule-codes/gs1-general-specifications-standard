#if (os(macOS) || os(Linux)) && !DEBUG
    import Angle
    import Benchmark
    import Decimal
    import GS1_General_Specifications_Standard
    import GS1_General_Specifications_Standard_Position
    import Testing

    extension Allocations {
        @Test
        func `position from its degrees`() {
            let latitude = Angle.Degree.Value(Decimal.Format64(52))
            let longitude = Angle.Degree.Value(Decimal.Format64(5))
            Self.record("GS1.GeneralSpecificationsStandard.Position.init(latitude:longitude:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Position.Error) {
                    Benchmark.consume(try GS1.GeneralSpecificationsStandard.Position(latitude: latitude, longitude: longitude))
                } catch {}
            }
        }

        @Test
        func `position of an element string`() throws {
            let element = try GS1.GeneralSpecificationsStandard.ElementString(
                GS1.GeneralSpecificationsStandard.ApplicationIdentifier("4309"),
                "02790858483015297971"
            )
            Self.record("GS1.GeneralSpecificationsStandard.Position.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Position.Error) {
                    Benchmark.consume(try GS1.GeneralSpecificationsStandard.Position(element))
                } catch {}
            }
        }

        @Test
        func `position field`() throws {
            let position = try GS1.GeneralSpecificationsStandard.Position(
                latitude: Angle.Degree.Value(Decimal.Format64(52)),
                longitude: Angle.Degree.Value(Decimal.Format64(5))
            )
            Self.record("GS1.GeneralSpecificationsStandard.Position.field", expected: 1) {
                Benchmark.consume(position.field)
            }
        }
    }
#endif
