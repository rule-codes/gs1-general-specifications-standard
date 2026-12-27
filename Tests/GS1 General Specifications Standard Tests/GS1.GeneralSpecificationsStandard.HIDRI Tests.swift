import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.HIDRI Tests` {

    @Test
    func `the example of section 7.9.5 is read and written as its text`() throws {
        #expect(try GS1.GeneralSpecificationsStandard.HIDRI("1987654Ad4X4bL5ttr2310c2K").description == "1987654Ad4X4bL5ttr2310c2K")
    }

    @Test
    func `a reference of digits alone is refused`() throws {
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.reference) { try GS1.GeneralSpecificationsStandard.HIDRI("95212345678RC") }
    }

    @Test
    func `wrong check characters, a wrong length, a space and a letter in front are refused`() throws {
        let pair = try GS1.GeneralSpecificationsStandard.CheckCharacters("1987654Ad4X4bL5ttr2310c")
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.checkCharacters(expected: pair)) { try GS1.GeneralSpecificationsStandard.HIDRI("1987654Ad4X4bL5ttr2310c2L") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(2)) { try GS1.GeneralSpecificationsStandard.HIDRI("2K") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(26)) { try GS1.GeneralSpecificationsStandard.HIDRI(String(repeating: "1", count: 26)) }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.HIDRI("1987654 2K") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.start) { try GS1.GeneralSpecificationsStandard.HIDRI("A9876542K") }
    }
}
