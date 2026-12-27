extension GS1.GeneralSpecificationsStandard {
    @frozen public enum Error: Swift::Error, Hashable {
        case length(Int)
        case character
        case start
        case checkDigit(expected: CheckDigit)
        case checkCharacters(expected: CheckCharacters)
        case serial
        case reference
    }
}
