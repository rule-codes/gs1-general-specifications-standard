extension GS1.GeneralSpecificationsStandard {
    @frozen public struct ITIP: Key {
        public let value: String
        public let gtin: GTIN
    }
}

extension GS1.GeneralSpecificationsStandard.ITIP {

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        guard text.utf8.allSatisfy(GS1.GeneralSpecificationsStandard.Characters.digits.contains) else { throw .character }
        guard text.utf8.count == 18 else { throw .length(text.utf8.count) }
        self.gtin = try GS1.GeneralSpecificationsStandard.GTIN(text.prefix(14))
        self.value = String(text)
    }

    public var piece: Substring { value.dropFirst(14).prefix(2) }

    public var total: Substring { value.dropFirst(16) }
}
