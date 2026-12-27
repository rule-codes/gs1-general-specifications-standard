extension GS1.GeneralSpecificationsStandard.ElementString {
    @frozen public enum Error: Swift::Error, Hashable {
        case identifier
        case separator
        case length(GS1.GeneralSpecificationsStandard.ApplicationIdentifier)
        case character(GS1.GeneralSpecificationsStandard.ApplicationIdentifier)
        case key(GS1.GeneralSpecificationsStandard.ApplicationIdentifier, GS1.GeneralSpecificationsStandard.Error)
    }
}
