import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.GLN Tests` {

    @Test(arguments: ["5412345678908", "3898765432108"])
    func `a number of the document is read and written as its text`(text: String) throws {
        let key = try GS1.GeneralSpecificationsStandard.GLN(text)
        #expect(key.description == text)
        #expect(key.prefix == .company)
    }

    @Test
    func `a wrong check digit, another length and a letter are refused`() throws {
        let digit = try GS1.GeneralSpecificationsStandard.CheckDigit("541234567890")
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.checkDigit(expected: digit)) { try GS1.GeneralSpecificationsStandard.GLN("5412345678909") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(12)) { try GS1.GeneralSpecificationsStandard.GLN("541234567890") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.GLN("541234567890A") }
    }
}
