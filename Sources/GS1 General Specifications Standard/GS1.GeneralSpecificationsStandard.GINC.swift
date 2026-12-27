extension GS1.GeneralSpecificationsStandard {
    @frozen public struct GINC: Key {
        public let value: String
    }
}

extension GS1.GeneralSpecificationsStandard.GINC {

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        try GS1.GeneralSpecificationsStandard.Characters.set82.verify(text, limit: 30)
        self.value = String(text)
    }
}
