extension GS1.GeneralSpecificationsStandard.ElementString {
    @frozen public struct Concatenation: Hashable {
        public let elements: [GS1.GeneralSpecificationsStandard.ElementString]

        public init(_ elements: [GS1.GeneralSpecificationsStandard.ElementString]) {
            self.elements = elements
        }
    }
}

extension GS1.GeneralSpecificationsStandard.ElementString.Concatenation {

    private static var separator: UInt8 { 0x1D }

    public init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.ElementString.Error) {
        var rest = text.utf8[...]
        var elements: [GS1.GeneralSpecificationsStandard.ElementString] = []
        while !rest.isEmpty {
            guard rest.first != Self.separator else { throw .separator }
            let identifier = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier(leading: rest)
            rest = rest.dropFirst(identifier.value.utf8.count)
            let field = identifier.predefined.map { rest.prefix($0) } ?? rest.prefix { $0 != Self.separator }
            rest = rest[field.endIndex...]
            elements.append(try GS1.GeneralSpecificationsStandard.ElementString(identifier, String(decoding: field, as: UTF8.self)))
            if rest.first == Self.separator { rest = rest.dropFirst() }
        }
        self.elements = elements
    }

    public var interpretation: String {
        elements.reduce(into: "") { $0 += $1.interpretation }
    }
}

extension GS1.GeneralSpecificationsStandard.ElementString.Concatenation: CustomStringConvertible {
    public var description: String {
        var text = ""
        var separated = true
        for element in elements {
            if !separated { text.unicodeScalars.append(Unicode.Scalar(Self.separator)) }
            text += element.identifier.value
            text += element.value
            separated = element.identifier.predefined != nil
        }
        return text
    }
}
