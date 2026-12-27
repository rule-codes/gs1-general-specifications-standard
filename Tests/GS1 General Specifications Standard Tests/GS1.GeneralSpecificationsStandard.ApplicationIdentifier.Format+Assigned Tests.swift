import Foundation
import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.ApplicationIdentifier.Format+Assigned Tests` {

    private struct List: Decodable {
        let applicationIdentifiers: [Entry]
    }

    private struct Entry: Decodable {
        let applicationIdentifier: String?
        let formatString: String?
        let separatorRequired: Bool?
        let regex: String?
        let components: [Component]?
    }

    private struct Component: Decodable {
        let type: String
        let length: Int
        let key: Bool?
        let checkDigit: Bool?
    }

    private func entries() throws -> [Entry] {
        let file = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
            .appendingPathComponent("Fixtures/GS1_Application_Identifiers.jsonld")
        return try JSONDecoder().decode(List.self, from: Data(contentsOf: file)).applicationIdentifiers.filter { $0.applicationIdentifier != nil }
    }

    private func notation(_ format: String, of identifier: String) throws -> String {
        let prefix = "N\(identifier.count)+"
        try #require(format.hasPrefix(prefix))
        return String(format.dropFirst(prefix.count).replacing("[+", with: "+[").replacing("[N1..N2]", with: "[N..2]"))
    }

    private func longest(_ components: [Component], of identifier: String) -> String {
        switch identifier {
        case "4330", "4331", "4332", "4333": "111111-"
        case "7258": "1/1"
        default: String(repeating: "1", count: components.reduce(0) { $0 + $1.length })
        }
    }

    @Test
    func `each entry of the list of GS1 has the same format, and the list has 541`() throws {
        let entries = try entries()
        #expect(entries.count == 541)
        for entry in entries {
            let text = try #require(entry.applicationIdentifier)
            let format = try notation(#require(entry.formatString), of: text)
            #expect(try GS1.GeneralSpecificationsStandard.ApplicationIdentifier(text).format.description == format, "\(text)")
        }
    }

    @Test
    func `no identifier outside the list of GS1 is assigned`() throws {
        let listed = Set(try entries().compactMap(\.applicationIdentifier))
        var assigned: Set<String> = []
        for (count, numbers) in [(2, 0..<100), (3, 0..<1000), (4, 0..<10000)] {
            for number in numbers {
                let digits = String(number)
                let text = String(repeating: "0", count: count - digits.count) + digits
                do throws(GS1.GeneralSpecificationsStandard.ElementString.Error) {
                    assigned.insert(try GS1.GeneralSpecificationsStandard.ApplicationIdentifier(text).value)
                } catch {
                    #expect(error == .identifier)
                }
            }
        }
        #expect(assigned == listed)
    }

    @Test
    func `the longest value of each entry that is no key is read, and one character more is refused`() throws {
        var read = 0
        for entry in try entries() {
            let text = try #require(entry.applicationIdentifier)
            let components = try #require(entry.components)
            if components.contains(where: { $0.key == true || $0.checkDigit == true }) { continue }
            let identifier = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier(text)
            let value = longest(components, of: text)
            let regex = try Regex(#require(entry.regex))
            #expect(value.wholeMatch(of: regex) != nil, "\(text)")
            #expect(try GS1.GeneralSpecificationsStandard.ElementString(identifier, value).value == value, "\(text)")
            #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.length(identifier), "\(text)") {
                try GS1.GeneralSpecificationsStandard.ElementString(identifier, value + "1")
            }
            #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.length(identifier), "\(text)") {
                try GS1.GeneralSpecificationsStandard.ElementString(identifier, "")
            }
            if components.allSatisfy({ $0.type == "N" }) {
                #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.character(identifier), "\(text)") {
                    try GS1.GeneralSpecificationsStandard.ElementString(identifier, String(repeating: "a", count: value.utf8.count))
                }
            }
            read += 1
        }
        #expect(read == 515)
    }

    @Test
    func `a separator stands after each entry that needs one, and after no other`() throws {
        let last = try GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier("10"), "A")
        for entry in try entries() {
            let text = try #require(entry.applicationIdentifier)
            let components = try #require(entry.components)
            if components.contains(where: { $0.key == true || $0.checkDigit == true }) { continue }
            let value = longest(components, of: text)
            let element = try GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier(text), value)
            let isRequired: Bool = try #require(entry.separatorRequired as Bool?)
            let separator = isRequired ? "\u{1D}" : ""
            #expect(GS1.GeneralSpecificationsStandard.ElementString.Concatenation([element, last]).description == "\(text)\(value)\(separator)10A")
        }
    }

    @Test(arguments: [
        ("3103", "N6"), ("3929", "N..15"), ("3912", "N3+N..15"), ("253", "N13+[X..17]"), ("423", "N3+N..12"),
        ("4330", "N6+[-]"), ("7258", "N1+X1+N1"), ("8006", "N14+N2+N2"), ("8010", "Y..30"), ("8030", "Z..90"), ("8043", "N18+[N..2]"),
    ])
    func `a format is written as Table 3-1 writes it`(identifier: String, format: String) throws {
        #expect(try GS1.GeneralSpecificationsStandard.ApplicationIdentifier(identifier).format.description == format)
    }
}
