extension GS1.GeneralSpecificationsStandard.GTIN {
    @frozen public enum Indicator: Hashable {
        case grouping(UInt8)
        case variableMeasure
    }
}
