import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.ITIP Tests` {

    @Test
    func `the parts are the GTIN, the piece and the total`() throws {
        let itip = try GS1.GeneralSpecificationsStandard.ITIP("095212345000010203")
        #expect(itip.description == "095212345000010203")
        #expect(try itip.gtin == GS1.GeneralSpecificationsStandard.GTIN("09521234500001"))
        #expect(itip.piece == "02")
        #expect(itip.total == "03")
    }

    @Test
    func `a wrong GTIN, another length and a letter are refused`() throws {
        let digit = try GS1.GeneralSpecificationsStandard.CheckDigit("0952123450000")
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.checkDigit(expected: digit)) { try GS1.GeneralSpecificationsStandard.ITIP("095212345000020203") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(14)) { try GS1.GeneralSpecificationsStandard.ITIP("09521234500001") }
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.ITIP("0952123450000102A3") }
    }
}
