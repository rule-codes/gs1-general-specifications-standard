extension GS1.GeneralSpecificationsStandard.GTIN {
    @frozen public struct ZeroSuppressed: GS1.GeneralSpecificationsStandard.Key {
        public let value: String
        public let gtin: GS1.GeneralSpecificationsStandard.GTIN
    }
}

extension GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed {

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        guard text.utf8.allSatisfy(GS1.GeneralSpecificationsStandard.Characters.digits.contains) else { throw .character }
        guard text.utf8.count == 6 else { throw .length(text.utf8.count) }
        let value = String(text)
        let body =
            switch value.utf8.last {
            case UInt8(ascii: "0"), UInt8(ascii: "1"), UInt8(ascii: "2"):
                "0" + value.prefix(2) + value.suffix(1) + "0000" + value.dropFirst(2).prefix(3)

            case UInt8(ascii: "3"): "0" + value.prefix(3) + "00000" + value.dropFirst(3).prefix(2)
            case UInt8(ascii: "4"): "0" + value.prefix(4) + "00000" + value.dropFirst(4).prefix(1)
            default: "0" + value.prefix(5) + "0000" + value.suffix(1)
            }
        try self.init(GS1.GeneralSpecificationsStandard.GTIN(body + GS1.GeneralSpecificationsStandard.CheckDigit(digits: body.utf8).description))
        guard self.value == value else { throw .reference }
    }

    public init(_ gtin: GS1.GeneralSpecificationsStandard.GTIN) throws(GS1.GeneralSpecificationsStandard.Error) {
        guard gtin.length == .twelve else { throw .length(gtin.value.utf8.count) }
        guard gtin.value.utf8.first == UInt8(ascii: "0") else { throw .start }
        let digits = gtin.value.dropFirst().dropLast()
        let last = digits.suffix(1)
        if last >= "5", digits.dropFirst(5).prefix(4) == "0000", digits.dropFirst(4).prefix(1) != "0" {
            self.value = String(digits.prefix(5) + last)
        } else if digits.dropFirst(4).prefix(5) == "00000", digits.dropFirst(3).prefix(1) != "0" {
            self.value = String(digits.prefix(4) + last + "4")
        } else if digits.dropFirst(2).prefix(1) <= "2", digits.dropFirst(3).prefix(4) == "0000" {
            self.value = String(digits.prefix(2) + digits.suffix(3) + digits.dropFirst(2).prefix(1))
        } else if digits.dropFirst(2).prefix(1) >= "3", digits.dropFirst(3).prefix(5) == "00000" {
            self.value = String(digits.prefix(3) + digits.suffix(2) + "3")
        } else {
            throw .reference
        }
        self.gtin = gtin
    }
}
