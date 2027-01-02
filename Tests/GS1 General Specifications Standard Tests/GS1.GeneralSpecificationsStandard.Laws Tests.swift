import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_Test_Support
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.Laws Tests` {

    struct Trimmed: GS1.GeneralSpecificationsStandard.Key {
        let value: String

        init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) {
            guard let first = text.split(whereSeparator: \.isWhitespace).first else { throw .length(0) }
            value = String(first)
        }
    }

    struct Loose: GS1.GeneralSpecificationsStandard.Key {
        let value: String

        init(_ text: some StringProtocol) throws(GS1.GeneralSpecificationsStandard.Error) { value = String(text) }

        static func == (_: Self, _: Self) -> Bool { true }

        func hash(into _: inout Hasher) {}
    }

    static func check<Key: GS1.GeneralSpecificationsStandard.Key>(_: Key.Type, _ texts: String...) throws {
        let keys = try texts.map { text throws(GS1.GeneralSpecificationsStandard.Error) in try Key(text) }
        for text in texts { #expect(GS1.GeneralSpecificationsStandard.Laws.reading(text, keepsItAs: Key.self)) }
        for key in keys {
            #expect(GS1.GeneralSpecificationsStandard.Laws.refusal(ofSpaceAround: key))
            for other in keys { #expect(GS1.GeneralSpecificationsStandard.Laws.equality(of: key, and: other)) }
        }
    }

    @Test
    func `each key of digits obeys the laws of a key`() throws {
        try Self.check(GS1.GeneralSpecificationsStandard.GTIN.self, "95212340", "9521234500018", "09521234500018")
        try Self.check(GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed.self, "123455", "123456")
        try Self.check(GS1.GeneralSpecificationsStandard.GLN.self, "9521234500018", "5412345000013")
        try Self.check(GS1.GeneralSpecificationsStandard.SSCC.self, "095212345678900009")
        try Self.check(GS1.GeneralSpecificationsStandard.GSIN.self, "54123450000001232")
        try Self.check(GS1.GeneralSpecificationsStandard.GSRN.self, "541234500000012346")
        try Self.check(GS1.GeneralSpecificationsStandard.ITIP.self, "095212345000010203")
    }

    @Test
    func `each key with characters of its own obeys the laws of a key`() throws {
        try Self.check(GS1.GeneralSpecificationsStandard.GRAI.self, "9524141234564", "95241412345641")
        try Self.check(GS1.GeneralSpecificationsStandard.GCN.self, "5412345000136", "54123450001360042")
        try Self.check(GS1.GeneralSpecificationsStandard.GDTI.self, "5412345000129", "5412345000129A")
        try Self.check(GS1.GeneralSpecificationsStandard.GIAI.self, "09521234500XY098", "09521234500xy098")
        try Self.check(GS1.GeneralSpecificationsStandard.GINC.self, "9521234ABC", "9521234abc")
        try Self.check(GS1.GeneralSpecificationsStandard.CPID.self, "9521234#A/B-1", "9521234#A")
        try Self.check(GS1.GeneralSpecificationsStandard.GMN.self, "1987654Ad4X4bL5ttr2310c2K")
        try Self.check(GS1.GeneralSpecificationsStandard.HIDRI.self, "1987654Ad4X4bL5ttr2310c2K")
    }

    @Test
    func `a key that drops a space breaks the laws of a text`() throws {
        #expect(GS1.GeneralSpecificationsStandard.Laws.reading("9521", keepsItAs: Trimmed.self))
        #expect(!GS1.GeneralSpecificationsStandard.Laws.reading("9521 ", keepsItAs: Trimmed.self))
        #expect(!GS1.GeneralSpecificationsStandard.Laws.reading("", keepsItAs: Trimmed.self))
        #expect(!GS1.GeneralSpecificationsStandard.Laws.refusal(ofSpaceAround: try Trimmed("9521")))
    }

    @Test
    func `a key that is equal to a key of another text breaks the law of equality`() throws {
        #expect(GS1.GeneralSpecificationsStandard.Laws.equality(of: try Loose("1"), and: try Loose("1")))
        #expect(!GS1.GeneralSpecificationsStandard.Laws.equality(of: try Loose("1"), and: try Loose("2")))
    }
}
