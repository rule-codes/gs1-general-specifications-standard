import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.GCN Tests` {

    @Test
    func `the serial is optional, in a number made with the rule of section 7.9.1`() throws {
        let whole = try GS1.GeneralSpecificationsStandard.GCN("54123450001360042")
        #expect(whole.description == "54123450001360042")
        #expect(whole.serial == "0042")
        #expect(whole.prefix == .company)
        #expect(try GS1.GeneralSpecificationsStandard.GCN("5412345000136").serial == nil)
    }

    @Test
    func `a serial is held to its characters and its 12 places`() throws {
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.serial) { try GS1.GeneralSpecificationsStandard.GCN("54123450001364A") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.serial) { try GS1.GeneralSpecificationsStandard.GCN("5412345000136" + String(repeating: "1", count: 13)) }
        #expect(try GS1.GeneralSpecificationsStandard.GCN("5412345000136" + String(repeating: "1", count: 12)).serial?.count == 12)
    }

    @Test
    func `a wrong check digit, a short number and a letter are refused`() throws {
        let digit = try GS1.GeneralSpecificationsStandard.CheckDigit("541234500013")
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.checkDigit(expected: digit)) { try GS1.GeneralSpecificationsStandard.GCN("5412345000137") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(12)) { try GS1.GeneralSpecificationsStandard.GCN("541234500013") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.GCN("541234500013A") }
    }
}
