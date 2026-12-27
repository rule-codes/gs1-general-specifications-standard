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

    @Test(arguments: [
        ("253", "5412345000129"), ("423", "528"), ("423", "528056276"), ("4330", "023020"), ("4330", "000250-"), ("7007", "250101"),
        ("7007", "250101250103"), ("7011", "250101"), ("7011", "2501011430"), ("7258", "2/3"), ("8008", "25010114"), ("8008", "2501011430"),
        ("8008", "250101143059"), ("8043", "123456789012345678"), ("8043", "1234567890123456789"), ("3929", "0123456789"),
    ])
    func `an optional part may be there or not`(identifier: String, value: String) throws {
        #expect(try GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier(identifier), value).value == value)
    }

    @Test(arguments: [
        ("423", "5280"), ("7007", "2501012501"), ("7011", "25010114"), ("8008", "250101143"), ("8008", "25010114305"), ("3922", "12"), ("3912", "71012"),
    ])
    func `a part of another length is refused`(identifier: String, value: String) throws {
        let identifier = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier(identifier)
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.length(identifier)) {
            try GS1.GeneralSpecificationsStandard.ElementString(identifier, value)
        }
    }

    @Test(arguments: [("421", "5A8123"), ("4330", "000250+"), ("7040", "A123"), ("7258", "2-3"), ("7230", "E 123"), ("8030", "A/B"), ("8030", "A.B")])
    func `a character outside the set of its part is refused`(identifier: String, value: String) throws {
        let identifier = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier(identifier)
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.character(identifier)) {
            try GS1.GeneralSpecificationsStandard.ElementString(identifier, value)
        }
    }

    @Test
    func `8030 takes 90 characters of set 64 and the pad character of Table 7-22`() throws {
        let identifier = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier("8030")
        let characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_="
        #expect(try GS1.GeneralSpecificationsStandard.ElementString(identifier, characters).value == characters)
        #expect(try GS1.GeneralSpecificationsStandard.ElementString(identifier, String(repeating: "A", count: 90)).value.utf8.count == 90)
        #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.length(identifier)) {
            try GS1.GeneralSpecificationsStandard.ElementString(identifier, String(repeating: "A", count: 91))
        }
    }
}
