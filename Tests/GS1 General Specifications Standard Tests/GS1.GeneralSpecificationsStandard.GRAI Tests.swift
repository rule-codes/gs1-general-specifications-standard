import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.GRAI Tests` {

    @Test
    func `the serial is optional, in the example of section 1.4`() throws {
        let whole = try GS1.GeneralSpecificationsStandard.GRAI("9524141234564789")
        #expect(whole.description == "9524141234564789")
        #expect(whole.serial == "789")
        #expect(whole.prefix == .demonstration)
        #expect(try GS1.GeneralSpecificationsStandard.GRAI("9524141234564").serial == nil)
    }

    @Test
    func `a serial is held to its characters and its 16 places`() throws {
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.serial) { try GS1.GeneralSpecificationsStandard.GRAI("95241412345647 9") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.serial) { try GS1.GeneralSpecificationsStandard.GRAI("9524141234564" + String(repeating: "1", count: 17)) }
        #expect(try GS1.GeneralSpecificationsStandard.GRAI("9524141234564" + String(repeating: "1", count: 16)).serial?.count == 16)
    }

    @Test
    func `a wrong check digit, a short number and a letter are refused`() throws {
        let digit = try GS1.GeneralSpecificationsStandard.CheckDigit("952414123456")
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.checkDigit(expected: digit)) { try GS1.GeneralSpecificationsStandard.GRAI("9524141234565") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(12)) { try GS1.GeneralSpecificationsStandard.GRAI("952414123456") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.GRAI("952414123456A") }
    }

    @Test
    func `the field has one zero in front that is no part of the key`() throws {
        let grai = try GS1.GeneralSpecificationsStandard.GRAI(field: "09524141234564789")
        #expect(grai.value == "9524141234564789")
        #expect(grai.field == "09524141234564789")
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.start) { try GS1.GeneralSpecificationsStandard.GRAI(field: "9524141234564789") }
    }
}
