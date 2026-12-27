extension GS1.GeneralSpecificationsStandard {
    @frozen public struct GLN: Key {
        public let value: String
    }
}

extension GS1.GeneralSpecificationsStandard.GLN {

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        self.value = try Self.digits(text, count: 13)
    }

    public var prefix: GS1.GeneralSpecificationsStandard.Prefix {
        GS1.GeneralSpecificationsStandard.Prefix(number: value.utf8)
    }
}
