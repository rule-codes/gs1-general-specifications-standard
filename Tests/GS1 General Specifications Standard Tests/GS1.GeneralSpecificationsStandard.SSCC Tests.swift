import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.SSCC Tests` {

    @Test(arguments: ["376123450000010008", "376123450000010015", "376123450000010022", "376123450000010039"])
    func `a number of section 2.1.10 is read and written as its text`(text: String) throws {
        let key = try GS1.GeneralSpecificationsStandard.SSCC(text)
        #expect(key.description == text)
        #expect(key.prefix == .company)
    }

    @Test
    func `a wrong check digit, another length and a letter are refused`() throws {
        let digit = try GS1.GeneralSpecificationsStandard.CheckDigit("37612345000001000")
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.checkDigit(expected: digit)) { try GS1.GeneralSpecificationsStandard.SSCC("376123450000010009") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(17)) { try GS1.GeneralSpecificationsStandard.SSCC("37612345000001000") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.SSCC("37612345000001000A") }
    }
}
