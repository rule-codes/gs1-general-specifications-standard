extension GS1.GeneralSpecificationsStandard {
    @frozen public struct CheckCharacters: Hashable {
        internal let remainder: UInt16
    }
}

extension GS1.GeneralSpecificationsStandard.CheckCharacters {

    public init(_ body: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        guard (1...23).contains(body.utf8.count) else { throw .length(body.utf8.count) }
        guard GS1.GeneralSpecificationsStandard.Characters.set82.hold(body.utf8) else { throw .character }
        self.init(characters: body.utf8)
    }

    internal init(characters: some Swift.Collection<UInt8>) {
        let weights: InlineArray<23, UInt32> = [
            2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83,
        ]
        var place = characters.count
        var sum: UInt32 = 0
        for character in characters {
            place -= 1
            sum += Self.position(of: character) * weights[place]
        }
        self.remainder = UInt16(sum % 1021)
    }

    private static func position(of character: UInt8) -> UInt32 {
        switch character {
        case UInt8(ascii: "!")...UInt8(ascii: "\""): UInt32(character - UInt8(ascii: "!"))
        case UInt8(ascii: "%")...UInt8(ascii: "?"): UInt32(character - UInt8(ascii: "%")) + 2
        case UInt8(ascii: "A")...UInt8(ascii: "Z"): UInt32(character - UInt8(ascii: "A")) + 29
        case UInt8(ascii: "_"): 55
        case UInt8(ascii: "a")...UInt8(ascii: "z"): UInt32(character - UInt8(ascii: "a")) + 56
        default: 0
        }
    }

    private static func character(_ position: UInt16) -> UInt8 {
        switch position {
        case 0...7: UInt8(ascii: "2") + UInt8(position)
        case 8...15: UInt8(ascii: "A") + UInt8(position - 8)
        case 16...20: UInt8(ascii: "J") + UInt8(position - 16)
        default: UInt8(ascii: "P") + UInt8(position - 21)
        }
    }

    internal func matches(_ pair: some Swift.Collection<UInt8>) -> Bool {
        pair.first == Self.character(remainder / 32) && pair.dropFirst().first == Self.character(remainder % 32)
    }
}

extension GS1.GeneralSpecificationsStandard.CheckCharacters: CustomStringConvertible {
    public var description: String {
        String(decoding: [Self.character(remainder / 32), Self.character(remainder % 32)], as: UTF8.self)
    }
}
