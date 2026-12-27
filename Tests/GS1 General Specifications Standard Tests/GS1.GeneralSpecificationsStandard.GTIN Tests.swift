import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.GTIN Tests` {

    @Test(arguments: [
        ("12345670", GS1.GeneralSpecificationsStandard.GTIN.Length.eight),
        ("96385074", .eight),
        ("614141234561", .twelve),
        ("614141345670", .twelve),
        ("614141456789", .twelve),
        ("1234567890005", .thirteen),
        ("1234567890012", .thirteen),
        ("1234567890029", .thirteen),
        ("9501086100017", .thirteen),
        ("09506000134352", .fourteen),
        ("09521234500001", .fourteen),
        ("09521234000020", .fourteen),
        ("09506000134369", .fourteen),
        ("01234567890128", .fourteen),
        ("95012345678903", .fourteen),
        ("97612345000018", .fourteen),
        ("10012345678902", .fourteen),
        ("15400141288763", .fourteen),
        ("04012345678901", .fourteen),
    ])
    func `a number of each length is read and written as its text, those of 8 digits made with the rule of section 7.9.1`(
        text: String,
        length: GS1.GeneralSpecificationsStandard.GTIN.Length
    ) throws {
        let gtin = try GS1.GeneralSpecificationsStandard.GTIN(text)
        #expect(gtin.description == text)
        #expect(gtin.length == length)
    }

    @Test(arguments: [
        ("12345671", "0"), ("614141234560", "1"), ("9501086100010", "7"), ("09506000134353", "2"), ("061414123456", "7"), ("061414134567", "9"), ("061414145678", "1"),
    ])
    func `a wrong check digit is refused with the right one, also in the three numbers section 2.1.7.3 misprints`(
        text: String,
        expected: String
    ) throws {
        let digit = try GS1.GeneralSpecificationsStandard.CheckDigit(text.dropLast())
        #expect(digit.description == expected)
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.checkDigit(expected: digit)) { try GS1.GeneralSpecificationsStandard.GTIN(text) }
    }

    @Test(arguments: ["", "0", "1234567", "123456789", "12345678901", "123456789012345"])
    func `another length is refused`(text: String) {
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.length(text.utf8.count)) { try GS1.GeneralSpecificationsStandard.GTIN(text) }
    }

    @Test(arguments: ["6141 4123 4561", "61414123456A", "61414123456١", "-14141234561"])
    func `a character that is no digit is refused`(text: String) {
        #expect(throws: GS1.GeneralSpecificationsStandard.Error.character) { try GS1.GeneralSpecificationsStandard.GTIN(text) }
    }

    @Test(arguments: [
        ("12345670", "00000012345670"),
        ("614141234561", "00614141234561"),
        ("9501086100017", "09501086100017"),
        ("95012345678903", "95012345678903"),
    ])
    func `zeros in front make 14 digits, which are a GTIN too`(text: String, padded: String) throws {
        let gtin = try GS1.GeneralSpecificationsStandard.GTIN(text).padded
        #expect(gtin.value == padded)
        #expect(try gtin == GS1.GeneralSpecificationsStandard.GTIN(padded))
        #expect(gtin.padded == gtin)
    }

    @Test
    func `only 14 digits that begin with 1 to 9 have an indicator`() throws {
        #expect(try GS1.GeneralSpecificationsStandard.GTIN("614141234561").indicator == nil)
        #expect(try GS1.GeneralSpecificationsStandard.GTIN("09506000134352").indicator == nil)
        #expect(try GS1.GeneralSpecificationsStandard.GTIN("15400141288763").indicator == .grouping(1))
        #expect(try GS1.GeneralSpecificationsStandard.GTIN("97612345000018").indicator == .variableMeasure)
    }

    @Test(arguments: [
        ("1234567", GS1.GeneralSpecificationsStandard.Prefix.gtin8),
        ("0234567", .restricted(.company)),
        ("61414123456", .productCode),
        ("21234567890", .restricted(.region)),
        ("950108610001", .company),
        ("0952123450000", .demonstration),
        ("1540014128876", .company),
    ])
    func `the prefix is the same in 14 digits`(body: String, prefix: GS1.GeneralSpecificationsStandard.Prefix) throws {
        let gtin = try GS1.GeneralSpecificationsStandard.GTIN(body + GS1.GeneralSpecificationsStandard.CheckDigit(body).description)
        #expect(gtin.prefix == prefix)
        #expect(gtin.padded.prefix == prefix)
    }
}
