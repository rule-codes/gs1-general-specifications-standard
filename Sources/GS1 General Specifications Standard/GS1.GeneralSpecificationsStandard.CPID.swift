extension GS1.GeneralSpecificationsStandard {
    @frozen public struct CPID: Key {
        public let value: String
    }
}

extension GS1.GeneralSpecificationsStandard.CPID {

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        try GS1.GeneralSpecificationsStandard.Characters.set39.verify(text, limit: 30)
        self.value = String(text)
    }
}
