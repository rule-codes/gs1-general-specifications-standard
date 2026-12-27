extension GS1.GeneralSpecificationsStandard {
    @frozen public struct GMN: Key {
        public let value: String
    }
}

extension GS1.GeneralSpecificationsStandard.GMN {

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        self.value = try Self.checked(text)
    }
}
