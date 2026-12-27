#if Decimal
    import Decimal
    import GS1_General_Specifications_Standard
    import GS1_General_Specifications_Standard_Decimal
    import Testing

    @Suite
    struct `GS1.GeneralSpecificationsStandard.ElementString+Decimal Tests` {

        private func read(_ identifier: String, _ value: String) throws -> Decimal.Format64? {
            try GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier(identifier), value).decimal
        }

        @Test(arguments: [
            ("3943", "1020", 1020, -3), ("3929", "300123456789", 300_123_456_789, -9), ("3923", "3000200", 3_000_200, -3),
            ("3902", "1234567", 1_234_567, -2), ("3900", "12345", 12345, 0), ("3912", "7101230", 1230, -2), ("3911", "7101230", 1230, -1),
            ("3910", "978123", 123, 0), ("3932", "7101230", 1230, -2), ("3940", "0010", 10, 0), ("3941", "0055", 55, -1),
            ("3953", "123456", 123456, -3), ("3202", "000150", 150, -2), ("3105", "123456", 123456, -5), ("3929", "999999999999999", 999_999_999_999_999, -9),
        ])
        func `the last digit of the identifier places the point`(identifier: String, value: String, digits: Int64, exponent: Int) throws {
            #expect(try read(identifier, value) == Decimal.Format64(sign: .plus, exponent: exponent, significand: Decimal.Format64(digits)))
        }

        @Test(arguments: [("4330", "023020", 23020), ("4331", "000090", 90), ("4332", "000250-", -250), ("4333", "001000-", -1000)])
        func `a temperature is in hundredths of a degree and may be negative`(identifier: String, value: String, hundredths: Int64) throws {
            #expect(try read(identifier, value) == Decimal.Format64(sign: .plus, exponent: -2, significand: Decimal.Format64(hundredths)))
        }

        @Test(arguments: [("10", "123"), ("30", "12"), ("37", "12"), ("8005", "123456"), ("4326", "250101"), ("7004", "1234")])
        func `a value without an implied point is no decimal`(identifier: String, value: String) throws {
            #expect(try read(identifier, value) == nil)
        }

        @Test
        func `a value has at least one digit before the point`() throws {
            let identifier = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier("3923")
            #expect(try read("3923", "1234") == Decimal.Format64(sign: .plus, exponent: -3, significand: 1234))
            #expect(throws: GS1.GeneralSpecificationsStandard.ElementString.Error.length(identifier)) { try read("3923", "123") }
        }
    }
#endif
