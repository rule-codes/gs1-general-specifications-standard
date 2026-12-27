import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.GSIN Tests` {

    @Test(arguments: ["54123450000001232"])
    func `a number, made with the rule of section 7.9.1, is read and written as its text`(text: String) throws {
        let key = try GS1.GeneralSpecificationsStandard.GSIN(text)
        #expect(key.description == text)
        #expect(key.prefix == .company)
    }

    @Test
    func `a wrong check digit, another length and a letter are refused`() throws {
        let digit = try GS1.GeneralSpecificationsStandard.CheckDigit("5412345000000123")
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.checkDigit(expected: digit)) { try GS1.GeneralSpecificationsStandard.GSIN("54123450000001233") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(16)) { try GS1.GeneralSpecificationsStandard.GSIN("5412345000000123") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.GSIN("5412345000000123A") }
    }
}
