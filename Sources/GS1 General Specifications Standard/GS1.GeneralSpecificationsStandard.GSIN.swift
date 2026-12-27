extension GS1.GeneralSpecificationsStandard {
    @frozen public struct GSIN: Key {
        public let value: String
    }
}

extension GS1.GeneralSpecificationsStandard.GSIN {

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        self.value = try Self.digits(text, count: 17)
    }

    public var prefix: GS1.GeneralSpecificationsStandard.Prefix {
        GS1.GeneralSpecificationsStandard.Prefix(number: value.utf8)
    }
}
