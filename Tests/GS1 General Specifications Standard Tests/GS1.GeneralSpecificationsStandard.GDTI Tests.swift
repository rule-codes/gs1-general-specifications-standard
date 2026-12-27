import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.GDTI Tests` {

    @Test
    func `the serial is optional, in a number made with the rule of section 7.9.1`() throws {
        let whole = try GS1.GeneralSpecificationsStandard.GDTI("5412345000129Ab-1")
        #expect(whole.description == "5412345000129Ab-1")
        #expect(whole.serial == "Ab-1")
        #expect(whole.prefix == .company)
        #expect(try GS1.GeneralSpecificationsStandard.GDTI("5412345000129").serial == nil)
    }

    @Test
    func `a serial is held to its characters and its 17 places`() throws {
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.serial) { try GS1.GeneralSpecificationsStandard.GDTI("5412345000129A b") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.serial) { try GS1.GeneralSpecificationsStandard.GDTI("5412345000129" + String(repeating: "1", count: 18)) }
        #expect(try GS1.GeneralSpecificationsStandard.GDTI("5412345000129" + String(repeating: "1", count: 17)).serial?.count == 17)
    }

    @Test
    func `a wrong check digit, a short number and a letter are refused`() throws {
        let digit = try GS1.GeneralSpecificationsStandard.CheckDigit("541234500012")
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.checkDigit(expected: digit)) { try GS1.GeneralSpecificationsStandard.GDTI("5412345000120") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(12)) { try GS1.GeneralSpecificationsStandard.GDTI("541234500012") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.GDTI("541234500012A") }
    }
}
