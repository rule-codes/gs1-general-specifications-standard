#if Position
    public import Angle
    public import Decimal
    public import GS1_General_Specifications_Standard

    extension GS1.GeneralSpecificationsStandard {
        @frozen public struct Position: Hashable {
            public let latitude: Angle.Degree.Value<Decimal.Format64>
            public let longitude: Angle.Degree.Value<Decimal.Format64>

            public init(
                latitude: Angle.Degree.Value<Decimal.Format64>,
                longitude: Angle.Degree.Value<Decimal.Format64>
            ) throws(GS1.GeneralSpecificationsStandard.Position.Error) {
                guard latitude.underlying.magnitude <= 90 else { throw .latitude }
                guard longitude.underlying.magnitude <= 180 else { throw .longitude }
                guard Self.units(latitude) != nil, Self.units(longitude) != nil else { throw .precision }
                self.latitude = latitude
                self.longitude = longitude
            }
        }
    }

    extension GS1.GeneralSpecificationsStandard.Position {

        public init(
            _ element: GS1.GeneralSpecificationsStandard.ElementString
        ) throws(GS1.GeneralSpecificationsStandard.Position.Error) {
            guard element.identifier.value == "4309" else { throw .identifier }
            let latitude = Self.number(element.value.utf8.prefix(10)) - 900_000_000
            guard latitude <= 900_000_000 else { throw .latitude }
            let longitude = (Self.number(element.value.utf8.dropFirst(10)) + 1_800_000_000) % 3_600_000_000 - 1_800_000_000
            self.latitude = Self.degrees(latitude)
            self.longitude = Self.degrees(longitude)
        }

        public var field: String {
            let north = (Self.units(latitude) ?? 0) + 900_000_000
            let east = ((Self.units(longitude) ?? 0) + 3_600_000_000) % 3_600_000_000
            return Self.padded(north) + Self.padded(east)
        }

        private static func units(_ angle: Angle.Degree.Value<Decimal.Format64>) -> Int64? {
            Int64(exactly: Decimal.Format64(sign: .plus, exponent: 7, significand: angle.underlying))
        }

        private static func degrees(_ units: Int64) -> Angle.Degree.Value<Decimal.Format64> {
            Angle.Degree.Value(Decimal.Format64(sign: .plus, exponent: -7, significand: Decimal.Format64(units)))
        }

        private static func number(_ digits: some Swift.Collection<UInt8>) -> Int64 {
            digits.reduce(0) { $0 * 10 + Int64($1 - UInt8(ascii: "0")) }
        }

        private static func padded(_ units: Int64) -> String {
            let text = String(units)
            return String(repeating: "0", count: 10 - text.utf8.count) + text
        }
    }
#endif
