extension GS1.GeneralSpecificationsStandard {
    @frozen public struct HIDRI: Key {
        public let value: String
    }
}

extension GS1.GeneralSpecificationsStandard.HIDRI {

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        let value = try Self.checked(text)
        guard !value.utf8.dropLast(2).allSatisfy(GS1.GeneralSpecificationsStandard.Characters.digits.contains) else { throw .reference }
        self.value = value
    }
}
