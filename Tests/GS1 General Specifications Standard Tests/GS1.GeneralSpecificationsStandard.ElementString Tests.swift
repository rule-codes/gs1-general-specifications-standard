import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.ElementString Tests` {

    @Test(arguments: [
        ("00", "095212340005678903"),
        ("01", "09521234500001"),
        ("02", "09521234000020"),
        ("03", "09506000134352"),
        ("10", "ABC123"),
        ("11", "250504"),
        ("20", "01"),
        ("253", "5412345000129Ab"),
        ("255", "5412345000136"),
        ("401", "9521234ABC"),
        ("402", "54123450000001232"),
        ("414", "9521234500018"),
        ("3943", "1020"),
        ("7023", "09521234500XY098"),
        ("8003", "09524141234564789"),
        ("8004", "09521234500XY098"),
        ("8006", "095212345000010102"),
        ("8010", "9521234#A"),
        ("8013", "1987654Ad4X4bL5ttr2310c2K"),
        ("8014", "1987654Ad4X4bL5ttr2310c2K"),
        ("8017", "541234500000012346"),
        ("8018", "541234500000012346"),
        ("8030", "Ab-_12=="),
    ])
    func `a value that fits its identifier is read and written`(identifier: String, value: String) throws {
        let element = try GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier(identifier), value)
        #expect(element.description == identifier + value)
        #expect(element.interpretation == "(\(identifier))\(value)")
    }

    @Test(arguments: [
        ("00", "095212340005678904"), ("01", "09521234500002"), ("02", "09521234500002"), ("03", "09521234500002"),
        ("253", "A"), ("255", "A"), ("401", "A"), ("402", "A"), ("410", "9521234500019"), ("417", "9521234500019"),
        ("7023", "A"), ("8003", "A"), ("8004", "A"), ("8006", "A"), ("8010", "A"), ("8013", "A"), ("8014", "A"),
        ("8017", "A"), ("8018", "A"), ("8026", "A"),
    ])
    func `a value that is no such key is refused with the reason`(identifier: String, value: String) throws {
        let identifier = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier(identifier)
        #expect {
            try GS1.GeneralSpecificationsStandard.ElementString(identifier, value)
        } throws: { error in
            guard case .key(identifier, _)? = error as? GS1.GeneralSpecificationsStandard.ElementString.Error else { return false }
            return true
        }
    }

    @Test
    func `a wrong length or character is refused with the identifier`() throws {
        let date = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier("11")
        let batch = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier("10")
        let signature = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier("8030")
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.length(date)) { try GS1.GeneralSpecificationsStandard.ElementString(date, "2505") }
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.character(date)) { try GS1.GeneralSpecificationsStandard.ElementString(date, "25O504") }
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.length(batch)) { try GS1.GeneralSpecificationsStandard.ElementString(batch, "") }
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.length(batch)) { try GS1.GeneralSpecificationsStandard.ElementString(batch, String(repeating: "1", count: 91)) }
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.character(batch)) { try GS1.GeneralSpecificationsStandard.ElementString(batch, "A B") }
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.character(signature)) { try GS1.GeneralSpecificationsStandard.ElementString(signature, "A+B") }
    }
}
