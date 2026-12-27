extension GS1.GeneralSpecificationsStandard {
    public protocol Key: Hashable, CustomStringConvertible {

        var value: String { get }

        init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error)
    }
}

extension GS1.GeneralSpecificationsStandard.Key {
    public var description: String { value }
}
