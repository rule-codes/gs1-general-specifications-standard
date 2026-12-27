extension GS1.GeneralSpecificationsStandard {
    @frozen public struct ApplicationIdentifier: Hashable {
        public let value: String
        public let format: Format
    }
}

extension GS1.GeneralSpecificationsStandard.ApplicationIdentifier {

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.ElementString.Error) {
        try self.init(leading: text.utf8)
        guard value.utf8.count == text.utf8.count else { throw .identifier }
    }

    internal init(leading bytes: some Swift.Collection<UInt8>) throws(GS1.GeneralSpecificationsStandard.ElementString.Error) {
        guard let pair = Self.pair(bytes) else { throw .identifier }
        let count =
            switch pair {
            case 0...3, 10...13, 15...17, 20...22, 30, 37, 90...99: 2
            case 23...25, 40...42, 71: 3
            case 31...36, 39, 43, 70, 72, 80...82: 4
            default: throw .identifier
            }
        let digits = bytes.prefix(count)
        guard digits.count == count, GS1.GeneralSpecificationsStandard.Characters.digits.hold(digits),
            let format = Format(assigned: digits)
        else { throw .identifier }
        self.format = format
        self.value = String(decoding: digits, as: UTF8.self)
    }

    internal var predefined: Int? {
        guard let pair = Self.pair(value.utf8) else { return nil }
        return switch pair {
        case 0: 18
        case 1...3: 14
        case 11...13, 15...17, 31...36: 6
        case 20: 2
        case 41: 13
        default: nil
        }
    }

    package var decimals: Int? {
        guard value.utf8.count == 4, let pair = Self.pair(value.utf8), let last = value.utf8.last else { return nil }
        return switch pair {
        case 31...36, 39: Int(last - UInt8(ascii: "0"))
        case 43 where value.utf8.dropFirst(2).first == UInt8(ascii: "3"): 2
        default: nil
        }
    }

    private static func pair(_ bytes: some Swift.Collection<UInt8>) -> Int? {
        let pair = bytes.prefix(2)
        guard pair.count == 2, GS1.GeneralSpecificationsStandard.Characters.digits.hold(pair) else { return nil }
        return pair.reduce(0) { $0 * 10 + Int($1 - UInt8(ascii: "0")) }
    }
}

extension GS1.GeneralSpecificationsStandard.ApplicationIdentifier: CustomStringConvertible {
    public var description: String { value }
}
