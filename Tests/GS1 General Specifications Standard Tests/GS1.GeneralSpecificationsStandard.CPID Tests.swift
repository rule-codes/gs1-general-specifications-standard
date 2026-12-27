import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.CPID Tests` {

    @Test
    func `a key is read and written as its text`() throws {
        #expect(try GS1.GeneralSpecificationsStandard.CPID("9521234#A/B-1").description == "9521234#A/B-1")
        #expect(try GS1.GeneralSpecificationsStandard.CPID(String(repeating: "1", count: 30)).value.count == 30)
    }

    @Test
    func `an empty or long key, a foreign character and a letter in front are refused`() {
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(0)) { try GS1.GeneralSpecificationsStandard.CPID("") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(31)) { try GS1.GeneralSpecificationsStandard.CPID(String(repeating: "1", count: 31)) }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.CPID("9521a") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.start) { try GS1.GeneralSpecificationsStandard.CPID("A9521") }
    }
}
