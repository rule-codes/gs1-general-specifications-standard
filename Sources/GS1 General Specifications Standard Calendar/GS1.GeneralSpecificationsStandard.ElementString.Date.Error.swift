#if Calendar
    public import GS1_General_Specifications_Standard

    extension GS1.GeneralSpecificationsStandard.ElementString.Date {
        @frozen public enum Error: Swift::Error, Hashable {
            case identifier
            case date
            case time
            case order
        }
    }
#endif
