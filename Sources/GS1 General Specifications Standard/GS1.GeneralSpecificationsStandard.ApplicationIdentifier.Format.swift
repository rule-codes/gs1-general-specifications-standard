extension GS1.GeneralSpecificationsStandard.ApplicationIdentifier {
    public struct Format: Hashable, Sendable {
        internal let head: Component
        internal let body: Component?
        internal let tail: Component?

        internal init(_ head: Component, _ body: Component? = nil, _ tail: Component? = nil) {
            self.head = head
            self.body = body
            self.tail = tail
        }
    }
}

extension GS1.GeneralSpecificationsStandard.ApplicationIdentifier.Format {

    internal func verify(
        _ text: some StringProtocol,
        of identifier: GS1.GeneralSpecificationsStandard.ApplicationIdentifier
    ) throws(GS1.GeneralSpecificationsStandard.ElementString.Error) {
        var rest = text.utf8[...]
        try head.read(&rest, of: identifier)
        try body?.read(&rest, of: identifier)
        try tail?.read(&rest, of: identifier)
        guard rest.isEmpty else { throw .length(identifier) }
    }
}

extension GS1.GeneralSpecificationsStandard.ApplicationIdentifier.Format: CustomStringConvertible {
    public var description: String {
        var text = head.description
        if let body { text += "+\(body)" }
        if let tail { text += "+\(tail)" }
        return text
    }
}
