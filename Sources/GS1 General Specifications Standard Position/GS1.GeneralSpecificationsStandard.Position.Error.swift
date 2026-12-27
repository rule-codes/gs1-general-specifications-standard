#if Position
    public import GS1_General_Specifications_Standard

    extension GS1.GeneralSpecificationsStandard.Position {
        @frozen public enum Error: Swift::Error, Hashable {
            case identifier
            case latitude
            case longitude
            case precision
        }
    }
#endif
