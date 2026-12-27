import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.GSRN Tests` {

    @Test(arguments: ["541234500000012346"])
    func `a number, made with the rule of section 7.9.1, is read and written as its text`(text: String) throws {
        let key = try GS1.GeneralSpecificationsStandard.GSRN(text)
        #expect(key.description == text)
        #expect(key.prefix == .company)
    }

    @Test
    func `a wrong check digit, another length and a letter are refused`() throws {
        let digit = try GS1.GeneralSpecificationsStandard.CheckDigit("54123450000001234")
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.checkDigit(expected: digit)) { try GS1.GeneralSpecificationsStandard.GSRN("541234500000012347") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(17)) { try GS1.GeneralSpecificationsStandard.GSRN("54123450000001234") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.GSRN("54123450000001234A") }
    }
}
