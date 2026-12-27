extension GS1.GeneralSpecificationsStandard.ApplicationIdentifier.Format {
    internal struct Component: Hashable {
        internal let characters: GS1.GeneralSpecificationsStandard.Characters
        internal let least: UInt8
        internal let greatest: UInt8
        internal var step: UInt8 = 1
        internal var isOptional = false
    }
}

extension GS1.GeneralSpecificationsStandard.ApplicationIdentifier.Format.Component {

    internal static func fixed(_ characters: GS1.GeneralSpecificationsStandard.Characters, _ count: UInt8) -> Self {
        Self(characters: characters, least: count, greatest: count)
    }

    internal static func upTo(_ greatest: UInt8, _ characters: GS1.GeneralSpecificationsStandard.Characters, least: UInt8 = 1) -> Self {
        Self(characters: characters, least: least, greatest: greatest)
    }

    internal func inSteps(of step: UInt8) -> Self {
        var component = self
        component.step = step
        return component
    }

    internal var optional: Self {
        var component = self
        component.isOptional = true
        return component
    }

    internal func read<Bytes: Swift.Collection<UInt8>>(
        _ rest: inout Bytes,
        of identifier: GS1.GeneralSpecificationsStandard.ApplicationIdentifier
    ) throws(GS1.GeneralSpecificationsStandard.ElementString.Error) where Bytes.SubSequence == Bytes {
        if isOptional, rest.isEmpty { return }
        let field = rest.prefix(Int(greatest))
        let count = field.count
        guard count >= Int(least), count.isMultiple(of: Int(step)) else { throw .length(identifier) }
        guard characters.hold(field) else { throw .character(identifier) }
        rest = rest[field.endIndex...]
    }
}

extension GS1.GeneralSpecificationsStandard.ApplicationIdentifier.Format.Component: CustomStringConvertible {
    internal var description: String {
        let count = characters == .minus ? "" : least == greatest ? "\(greatest)" : "..\(greatest)"
        let text = "\(characters.symbol)\(count)"
        return isOptional ? "[\(text)]" : text
    }
}
