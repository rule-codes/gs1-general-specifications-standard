import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.CheckCharacters Tests` {

    @Test
    func `the example of section 7.9.5 gives 2K`() throws {
        #expect(try GS1.GeneralSpecificationsStandard.CheckCharacters("1987654Ad4X4bL5ttr2310c").description == "2K")
    }

    @Test(arguments: [
        ("!", "22"), ("\"", "24"), ("%", "26"), ("?", "3S"), ("A", "3U"), ("Z", "5E"), ("_", "5G"), ("a", "5J"), ("z", "74"),
    ])
    func `one character weighs twice its place in set 82`(body: String, pair: String) throws {
        #expect(try GS1.GeneralSpecificationsStandard.CheckCharacters(body).description == pair)
    }

    @Test
    func `a body too long, empty or outside set 82 is refused`() {
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(0)) { try GS1.GeneralSpecificationsStandard.CheckCharacters("") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(24)) { try GS1.GeneralSpecificationsStandard.CheckCharacters(String(repeating: "1", count: 24)) }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.CheckCharacters("1 2") }
    }
}
