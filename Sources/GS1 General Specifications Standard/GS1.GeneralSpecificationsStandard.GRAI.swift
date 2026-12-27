extension GS1.GeneralSpecificationsStandard {
    @frozen public struct GRAI: Key {
        public let value: String
    }
}

extension GS1.GeneralSpecificationsStandard.GRAI {

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        self.value = try Self.serialized(text, serial: .set82, limit: 16)
    }

    public var serial: Substring? {
        value.utf8.count > 13 ? value.dropFirst(13) : nil
    }

    public var prefix: GS1.GeneralSpecificationsStandard.Prefix {
        GS1.GeneralSpecificationsStandard.Prefix(number: value.utf8)
    }

    public init(field: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        guard field.utf8.first == UInt8(ascii: "0") else { throw .start }
        try self.init(field.dropFirst())
    }

    public var field: String { "0" + value }
}
