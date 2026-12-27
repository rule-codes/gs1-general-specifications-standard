import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.GIAI Tests` {

    @Test
    func `a key of section 1.2.4.4 is read and written as its text`() throws {
        #expect(try GS1.GeneralSpecificationsStandard.GIAI("09521234500XY098").description == "09521234500XY098")
        #expect(try GS1.GeneralSpecificationsStandard.GIAI(String(repeating: "1", count: 30)).value.count == 30)
    }

    @Test
    func `an empty or long key, a foreign character and a letter in front are refused`() {
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(0)) { try GS1.GeneralSpecificationsStandard.GIAI("") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(31)) { try GS1.GeneralSpecificationsStandard.GIAI(String(repeating: "1", count: 31)) }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.GIAI("9521 ") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.start) { try GS1.GeneralSpecificationsStandard.GIAI("A9521") }
    }
}
