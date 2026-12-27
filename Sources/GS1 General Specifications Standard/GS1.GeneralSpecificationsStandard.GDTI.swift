extension GS1.GeneralSpecificationsStandard {
    @frozen public struct GDTI: Key {
        public let value: String
    }
}

extension GS1.GeneralSpecificationsStandard.GDTI {

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
        self.value = try Self.serialized(text, serial: .set82, limit: 17)
    }

    public var serial: Substring? {
        value.utf8.count > 13 ? value.dropFirst(13) : nil
    }

    public var prefix: GS1.GeneralSpecificationsStandard.Prefix {
        GS1.GeneralSpecificationsStandard.Prefix(number: value.utf8)
    }
}
