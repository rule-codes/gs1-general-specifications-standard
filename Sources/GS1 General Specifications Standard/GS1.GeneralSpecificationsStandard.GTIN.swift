extension GS1.GeneralSpecificationsStandard {
    @frozen public struct GTIN: Key {
        public let value: String
        public let length: Length
    }
}

extension GS1.GeneralSpecificationsStandard.GTIN {

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        guard text.utf8.allSatisfy(GS1.GeneralSpecificationsStandard.Characters.digits.contains) else { throw .character }
        guard let length = Length(digits: text.utf8.count) else { throw .length(text.utf8.count) }
        try GS1.GeneralSpecificationsStandard.CheckDigit.verify(text.utf8)
        self.value = String(text)
        self.length = length
    }

    public var padded: Self {
        let zeros =
            switch length {
            case .eight: "000000"
            case .twelve: "00"
            case .thirteen: "0"
            case .fourteen: ""
            }
        return Self(value: zeros + value, length: .fourteen)
    }

    public var indicator: Indicator? {
        guard length == .fourteen, let first = value.utf8.first, first != UInt8(ascii: "0") else { return nil }
        return first == UInt8(ascii: "9") ? .variableMeasure : .grouping(first - UInt8(ascii: "0"))
    }

    public var prefix: GS1.GeneralSpecificationsStandard.Prefix {
        switch length {
        case .eight:
            GS1.GeneralSpecificationsStandard.Prefix(eight: value.utf8)

        case .twelve:
            GS1.GeneralSpecificationsStandard.Prefix(number: value.utf8, count: 6)

        case .thirteen:
            GS1.GeneralSpecificationsStandard.Prefix(number: value.utf8)

        case .fourteen where value.utf8.dropFirst().prefix(5).allSatisfy { $0 == UInt8(ascii: "0") }:
            GS1.GeneralSpecificationsStandard.Prefix(eight: value.utf8.dropFirst(6))

        case .fourteen:
            GS1.GeneralSpecificationsStandard.Prefix(number: value.utf8.dropFirst())
        }
    }
}
