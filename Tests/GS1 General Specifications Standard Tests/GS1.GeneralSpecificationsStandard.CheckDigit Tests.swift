import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.CheckDigit Tests` {

    @Test(
        arguments: [
            ("37610425002123456", 9), ("952123450001", 8), ("61414123456", 1), ("1234567", 0), ("0950600013435", 2),
            ("1987654321098765", 7),
        ] as [(String, UInt8)]
    )
    func `the digit completes a body of each length, the first being the example of section 7.9.1`(body: String, digit: UInt8) throws {
        #expect(try GS1.GeneralSpecificationsStandard.CheckDigit(body).value == digit)
    }

    @Test
    func `a body of another length or with a letter is refused`() {
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(8)) { try GS1.GeneralSpecificationsStandard.CheckDigit("12345678") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.CheckDigit("123456A") }
    }
}
