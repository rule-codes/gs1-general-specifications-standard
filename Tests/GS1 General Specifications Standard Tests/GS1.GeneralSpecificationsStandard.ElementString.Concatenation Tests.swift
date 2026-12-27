import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.ElementString.Concatenation Tests` {

    @Test(arguments: [
        ("010952123450000110ABC123\u{1D}11250504", "(01)09521234500001(10)ABC123(11)250504"),
        ("01095212345000011125050410ABC123", "(01)09521234500001(11)250504(10)ABC123"),
        ("80030952414123456478910A(1)", "(8003)0952414123456478910A(1)"),
        ("", ""),
    ])
    func `element strings are read and written, with a separator only where one is needed`(
        text: String,
        interpretation: String
    ) throws {
        let message = try GS1.GeneralSpecificationsStandard.ElementString.Concatenation(text)
        #expect(message.description == text)
        #expect(message.interpretation == interpretation)
    }

    @Test
    func `element strings put together are read again`() throws {
        let elements = [
            try GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier("402"), "54123450000001232"),
            try GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier("00"), "095212340005678903"),
        ]
        let message = GS1.GeneralSpecificationsStandard.ElementString.Concatenation(elements)
        #expect(message.description == "40254123450000001232\u{1D}00095212340005678903")
        #expect(try GS1.GeneralSpecificationsStandard.ElementString.Concatenation(message.description).elements == elements)
    }

    @Test(arguments: ["11250504\u{1D}10ABC", "11250504\u{1D}10ABC\u{1D}", "1125050410ABC\u{1D}"])
    func `one separator after any element string is read, needed or not, and is not written back`(text: String) throws {
        let message = try GS1.GeneralSpecificationsStandard.ElementString.Concatenation(text)
        #expect(message.interpretation == "(11)250504(10)ABC")
        #expect(message.description == "1125050410ABC")
    }

    @Test(arguments: ["\u{1D}10ABC", "\u{1D}", "10ABC\u{1D}\u{1D}", "10ABC\u{1D}\u{1D}11250504", "11250504\u{1D}\u{1D}10ABC"])
    func `a separator before the first element string and a second one are refused`(text: String) {
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.separator) { try GS1.GeneralSpecificationsStandard.ElementString.Concatenation(text) }
    }

    @Test
    func `a cut value and an unknown identifier are refused`() throws {
        let gtin = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier("01")
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.length(gtin)) { try GS1.GeneralSpecificationsStandard.ElementString.Concatenation("010952123") }
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.identifier) { try GS1.GeneralSpecificationsStandard.ElementString.Concatenation("5012") }
    }
}
