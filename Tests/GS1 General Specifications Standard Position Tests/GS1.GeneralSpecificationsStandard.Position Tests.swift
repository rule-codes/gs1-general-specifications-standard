#if Position
    import Angle
    import Decimal
    import GS1_General_Specifications_Standard
    import GS1_General_Specifications_Standard_Position
    import Testing

    @Suite
    struct `GS1.GeneralSpecificationsStandard.Position Tests` {

        private func degrees(_ digits: Int64, _ exponent: Int = -7) -> Angle.Degree.Value<Decimal.Format64> {
            Angle.Degree.Value(Decimal.Format64(sign: .plus, exponent: exponent, significand: Decimal.Format64(digits)))
        }

        private func read(_ identifier: String, _ value: String) throws -> GS1.GeneralSpecificationsStandard.Position {
            try GS1.GeneralSpecificationsStandard.Position(
                GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier(identifier), value)
            )
        }

        @Test(arguments: [
            (-620_914_152, -584_702_029, "02790858483015297971"), (0, 0, "09000000000000000000"), (900_000_000, -1_800_000_000, "18000000001800000000"),
            (-900_000_000, 1_799_999_999, "00000000001799999999"), (523_702_157, 48_951_679, "14237021570048951679"),
        ])
        func `a position is written in twenty digits and read again`(latitude: Int64, longitude: Int64, field: String) throws {
            let position = try GS1.GeneralSpecificationsStandard.Position(latitude: degrees(latitude), longitude: degrees(longitude))
            #expect(position.field == field)
            #expect(try read("4309", field) == position)
        }

        @Test
        func `180 degrees east is read as 180 degrees west`() throws {
            let east = try GS1.GeneralSpecificationsStandard.Position(latitude: degrees(0), longitude: degrees(180, 0))
            #expect(try read("4309", east.field).longitude == degrees(-180, 0))
        }

        @Test
        func `a position off the globe or finer than seven decimals is refused`() {
            #expect(throws: GS1.GeneralSpecificationsStandard.Position.Error.latitude) {
                try GS1.GeneralSpecificationsStandard.Position(latitude: degrees(900_000_001), longitude: degrees(0))
            }
            #expect(throws: GS1.GeneralSpecificationsStandard.Position.Error.latitude) {
                try GS1.GeneralSpecificationsStandard.Position(latitude: Angle.Degree.Value(Decimal.Format64.nan), longitude: degrees(0))
            }
            #expect(throws: GS1.GeneralSpecificationsStandard.Position.Error.longitude) {
                try GS1.GeneralSpecificationsStandard.Position(latitude: degrees(0), longitude: degrees(-1_800_000_001))
            }
            #expect(throws: GS1.GeneralSpecificationsStandard.Position.Error.precision) {
                try GS1.GeneralSpecificationsStandard.Position(latitude: degrees(1, -8), longitude: degrees(0))
            }
            #expect(throws: GS1.GeneralSpecificationsStandard.Position.Error.latitude) { try read("4309", "18000000010000000000") }
            #expect(throws: GS1.GeneralSpecificationsStandard.Position.Error.identifier) { try read("10", "02790858483015297971") }
        }
    }
#endif
