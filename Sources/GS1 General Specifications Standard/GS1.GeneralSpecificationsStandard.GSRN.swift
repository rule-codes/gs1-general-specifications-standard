extension GS1.GeneralSpecificationsStandard {
    @frozen public struct GSRN: Key {
        public let value: String
    }
}

extension GS1.GeneralSpecificationsStandard.GSRN {

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        self.value = try Self.digits(text, count: 18)
    }

    public var prefix: GS1.GeneralSpecificationsStandard.Prefix {
        GS1.GeneralSpecificationsStandard.Prefix(number: value.utf8)
    }
}
