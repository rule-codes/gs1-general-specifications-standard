import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.ApplicationIdentifier Tests` {

    @Test(arguments: ["00", "01", "10", "37", "99", "235", "254", "402", "417", "710", "3103", "3929", "4309", "7003", "8030"])
    func `an identifier has the length its first two digits state`(text: String) throws {
        #expect(try GS1.GeneralSpecificationsStandard.ApplicationIdentifier(text).description == text)
    }

    @Test(arguments: ["", "0", "1", "04", "14", "50", "010", "23", "25", "2540", "310", "A1", "31O3"])
    func `another text is refused`(text: String) {
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.identifier) { try GS1.GeneralSpecificationsStandard.ApplicationIdentifier(text) }
    }

    @Test(arguments: ["04", "14", "18", "19", "234", "256", "409", "418", "715X", "718", "3106", "3170", "3380", "3589", "3944", "3956", "4334", "7012", "7260", "8009A", "8300"])
    func `an identifier that is not assigned is refused`(text: String) {
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.identifier) { try GS1.GeneralSpecificationsStandard.ApplicationIdentifier(text) }
    }

    @Test(arguments: ["21", "22", "30", "37"])
    func `21, 22, 30 and 37 have two digits, by Table 7-5`(text: String) throws {
        #expect(try GS1.GeneralSpecificationsStandard.ApplicationIdentifier(text).value == text)
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.identifier) { try GS1.GeneralSpecificationsStandard.ApplicationIdentifier(text + "0") }
    }
}
