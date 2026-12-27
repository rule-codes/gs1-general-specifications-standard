extension GS1.GeneralSpecificationsStandard.GTIN {
    @frozen public enum Length: Hashable {
        case eight
        case twelve
        case thirteen
        case fourteen
    }
}

extension GS1.GeneralSpecificationsStandard.GTIN.Length {
    internal init?(digits: Int) {
        switch digits {
        case 8: self = .eight
        case 12: self = .twelve
        case 13: self = .thirteen
        case 14: self = .fourteen
        default: return nil
        }
    }
}
