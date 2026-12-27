extension GS1.GeneralSpecificationsStandard {
    internal enum Characters {
        case digits
        case minus
        case solidus
        case set39
        case set64
        case set82
    }
}

extension GS1.GeneralSpecificationsStandard.Characters {

    internal func contains(_ byte: UInt8) -> Bool {
        switch (self, byte) {
        case (.minus, _): byte == UInt8(ascii: "-")
        case (.solidus, _): byte == UInt8(ascii: "/")
        case (_, UInt8(ascii: "0")...UInt8(ascii: "9")): true
        case (.digits, _): false
        case (_, UInt8(ascii: "A")...UInt8(ascii: "Z")): true
        case (.set39, UInt8(ascii: "#")), (.set39, UInt8(ascii: "-")), (.set39, UInt8(ascii: "/")): true
        case (.set39, _): false
        case (_, UInt8(ascii: "a")...UInt8(ascii: "z")), (_, UInt8(ascii: "_")): true
        case (.set64, UInt8(ascii: "-")), (.set64, UInt8(ascii: "=")): true
        case (.set64, _): false
        case (.set82, UInt8(ascii: "!")...UInt8(ascii: "\"")), (.set82, UInt8(ascii: "%")...UInt8(ascii: "?")): true
        case (.set82, _): false
        }
    }

    internal var symbol: Character {
        switch self {
        case .digits: "N"
        case .minus: "-"
        case .set39: "Y"
        case .set64: "Z"
        case .set82, .solidus: "X"
        }
    }

    internal func hold(_ text: some Swift.Collection<UInt8>) -> Bool {
        for byte in text where !contains(byte) { return false }
        return true
    }

    internal func verify(_ text: some StringProtocol, limit: Int) throws(GS1.GeneralSpecificationsStandard.Error) {
        guard let first = text.utf8.first, text.utf8.count <= limit else { throw .length(text.utf8.count) }
        guard hold(text.utf8) else { throw .character }
        guard Self.digits.contains(first) else { throw .start }
    }
}
