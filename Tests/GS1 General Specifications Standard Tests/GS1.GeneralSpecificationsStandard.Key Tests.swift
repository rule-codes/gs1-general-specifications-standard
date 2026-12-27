import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.Key Tests` {

    private func read<Key: GS1.GeneralSpecificationsStandard.Key>(_ type: Key.Type, _ text: String) throws -> Key {
        try Key(text)
    }

    @Test
    func `a key is read and written by code that does not know which key it is`() throws {
        #expect(try read(GS1.GeneralSpecificationsStandard.GLN.self, "9521234500018").description == "9521234500018")
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(13)) {
            try read(GS1.GeneralSpecificationsStandard.SSCC.self, "9521234500018")
        }
    }
}
