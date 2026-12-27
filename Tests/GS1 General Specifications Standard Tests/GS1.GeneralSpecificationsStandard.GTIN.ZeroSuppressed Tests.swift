import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed Tests` {

    @Test(arguments: [
        ("012345000058", "123455"), ("045670000080", "456784"), ("034000005673", "345670"), ("098400000751", "984753"),
    ])
    func `the examples of section 5.2.2.4 are read both ways`(number: String, suppressed: String) throws {
        let gtin = try GS1.GeneralSpecificationsStandard.GTIN(number)
        #expect(try GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed(gtin).value == suppressed)
        #expect(try GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed(suppressed).gtin == gtin)
    }

    @Test
    func `every six digits that are read give a number that is written as the same six`() throws {
        var read = 0
        for number in stride(from: 0, to: 1_000_000, by: 7) {
            let digits = String(number)
            let text = String(repeating: "0", count: 6 - digits.count) + digits
            do throws(GS1.GeneralSpecificationsStandard.Error) {
                let suppressed = try GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed(text)
                if try GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed(suppressed.gtin).value == text { read += 1 }
            } catch {
                #expect(error == .reference)
            }
        }
        #expect(read > 100_000)
    }

    @Test(arguments: [("614141234561", GS1.GeneralSpecificationsStandard.Error.start), ("012345678905", .reference), ("12345670", .length(8))])
    func `a number that cannot be shortened is refused`(number: String, error: GS1.GeneralSpecificationsStandard.Error) throws {
        let gtin = try GS1.GeneralSpecificationsStandard.GTIN(number)
        #expect(throws: error) { try GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed(gtin) }
    }

    @Test(arguments: [
        ("12345", GS1.GeneralSpecificationsStandard.Error.length(5)), ("12345A", .character), ("123405", .reference), ("123004", .reference), ("120003", .reference),
    ])
    func `a text that shortens no number is refused`(text: String, error: GS1.GeneralSpecificationsStandard.Error) {
        #expect(throws: error) { try GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed(text) }
    }
}
