extension GS1.GeneralSpecificationsStandard {
    @frozen public struct CheckDigit: Hashable {
        public let value: UInt8
    }
}

extension GS1.GeneralSpecificationsStandard.CheckDigit {

    public init(_ body: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        guard body.utf8.allSatisfy(GS1.GeneralSpecificationsStandard.Characters.digits.contains) else { throw .character }
        switch body.utf8.count {
        case 7, 11, 12, 13, 16, 17: self.init(digits: body.utf8)
        default: throw .length(body.utf8.count)
        }
    }

    internal init(digits: some Swift.Collection<UInt8>) {
        var weight: UInt = digits.count.isMultiple(of: 2) ? 1 : 3
        var sum: UInt = 0
        for digit in digits {
            sum += UInt(digit &- UInt8(ascii: "0")) * weight
            weight = 4 - weight
        }
        self.value = UInt8((10 - sum % 10) % 10)
    }

    internal static func verify(_ text: some Swift.Collection<UInt8>) throws(GS1.GeneralSpecificationsStandard.Error) {
        let count = text.count
        let expected = Self(digits: text.prefix(count - 1))
        guard text.dropFirst(count - 1).elementsEqual(CollectionOfOne(expected.value + UInt8(ascii: "0"))) else {
            throw .checkDigit(expected: expected)
        }
    }
}

extension GS1.GeneralSpecificationsStandard.CheckDigit: CustomStringConvertible {
    public var description: String { String(value) }
}
