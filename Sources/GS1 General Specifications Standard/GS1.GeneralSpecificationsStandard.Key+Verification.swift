extension GS1.GeneralSpecificationsStandard.Key {

    internal static func digits(_ text: some StringProtocol, count: Int) throws(GS1.GeneralSpecificationsStandard.Error) -> String {
        guard text.utf8.allSatisfy(GS1.GeneralSpecificationsStandard.Characters.digits.contains) else { throw .character }
        guard text.utf8.count == count else { throw .length(text.utf8.count) }
        try GS1.GeneralSpecificationsStandard.CheckDigit.verify(text.utf8)
        return String(text)
    }

    internal static func serialized(
        _ text: some StringProtocol,
        serial: GS1.GeneralSpecificationsStandard.Characters,
        limit: Int
    ) throws(GS1.GeneralSpecificationsStandard.Error) -> String {
        let count = text.utf8.count
        guard count >= 13 else { throw .length(count) }
        let number = text.utf8.prefix(13)
        guard number.allSatisfy(GS1.GeneralSpecificationsStandard.Characters.digits.contains) else { throw .character }
        try GS1.GeneralSpecificationsStandard.CheckDigit.verify(number)
        guard count <= 13 + limit, text.utf8.dropFirst(13).allSatisfy(serial.contains) else { throw .serial }
        return String(text)
    }

    internal static func checked(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) -> String {
        guard text.utf8.count >= 3 else { throw .length(text.utf8.count) }
        try GS1.GeneralSpecificationsStandard.Characters.set82.verify(text, limit: 25)
        let expected = GS1.GeneralSpecificationsStandard.CheckCharacters(characters: text.utf8.dropLast(2))
        guard expected.matches(text.utf8.suffix(2)) else { throw .checkCharacters(expected: expected) }
        return String(text)
    }
}
