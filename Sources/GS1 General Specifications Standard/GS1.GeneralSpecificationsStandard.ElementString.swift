extension GS1.GeneralSpecificationsStandard {
    @frozen public struct ElementString: Hashable {
        public let identifier: ApplicationIdentifier
        public let value: String
    }
}

extension GS1.GeneralSpecificationsStandard.ElementString {

    public init(
        _ identifier: GS1.GeneralSpecificationsStandard.ApplicationIdentifier,
        _ value: some StringProtocol
    ) throws(GS1.GeneralSpecificationsStandard.ElementString.Error) {
        let isPredefined = identifier.predefined != nil
        if isPredefined { try identifier.format.verify(value, of: identifier) }
        let isKey: Bool
        do throws(GS1.GeneralSpecificationsStandard.Error) {
            isKey = try Self.verify(value, as: identifier)
        } catch {
            throw .key(identifier, error)
        }
        if !isKey, !isPredefined { try identifier.format.verify(value, of: identifier) }
        self.identifier = identifier
        self.value = String(value)
    }

    private static func verify(
        _ value: some StringProtocol,
        as identifier: GS1.GeneralSpecificationsStandard.ApplicationIdentifier
    ) throws(GS1.GeneralSpecificationsStandard.Error) -> Bool {
        switch identifier.value {
        case "00": _ = try GS1.GeneralSpecificationsStandard.SSCC(value)
        case "01", "02", "03": _ = try GS1.GeneralSpecificationsStandard.GTIN(value)
        case "253": _ = try GS1.GeneralSpecificationsStandard.GDTI(value)
        case "255": _ = try GS1.GeneralSpecificationsStandard.GCN(value)
        case "401": _ = try GS1.GeneralSpecificationsStandard.GINC(value)
        case "402": _ = try GS1.GeneralSpecificationsStandard.GSIN(value)
        case "410", "411", "412", "413", "414", "415", "416", "417": _ = try GS1.GeneralSpecificationsStandard.GLN(value)
        case "7023", "8004": _ = try GS1.GeneralSpecificationsStandard.GIAI(value)
        case "8003": _ = try GS1.GeneralSpecificationsStandard.GRAI(field: value)
        case "8006", "8026": _ = try GS1.GeneralSpecificationsStandard.ITIP(value)
        case "8010": _ = try GS1.GeneralSpecificationsStandard.CPID(value)
        case "8013": _ = try GS1.GeneralSpecificationsStandard.GMN(value)
        case "8014": _ = try GS1.GeneralSpecificationsStandard.HIDRI(value)
        case "8017", "8018": _ = try GS1.GeneralSpecificationsStandard.GSRN(value)
        default: return false
        }
        return true
    }

    public var interpretation: String { "(\(identifier.value))\(value)" }
}

extension GS1.GeneralSpecificationsStandard.ElementString: CustomStringConvertible {
    public var description: String { identifier.value + value }
}
