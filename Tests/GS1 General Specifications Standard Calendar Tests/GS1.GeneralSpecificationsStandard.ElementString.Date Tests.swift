#if Calendar
    import Calendar_Gregorian
    import GS1_General_Specifications_Standard
    import GS1_General_Specifications_Standard_Calendar
    import Testing

    @Suite
    struct `GS1.GeneralSpecificationsStandard.ElementString.Date Tests` {

        private func read(_ identifier: String, _ value: String, in year: Int = 2026) throws -> GS1.GeneralSpecificationsStandard.ElementString.Date {
            let element = try GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier(identifier), value)
            return try GS1.GeneralSpecificationsStandard.ElementString.Date(element, in: Calendar.Gregorian.Year(rawValue: year))
        }

        private func day(_ year: Int, _ month: Int, _ day: Int) throws -> Calendar.Gregorian.Date {
            try Calendar.Gregorian.Date(year: Calendar.Gregorian.Year(rawValue: year), month: Calendar.Gregorian.Month(month), day: day)
        }

        @Test(arguments: ["11", "12", "13", "15", "16", "17"])
        func `day 00 is the last day of the month, in a leap year too`(identifier: String) throws {
            #expect(try read(identifier, "130200") == .day(day(2013, 2, 28)))
            #expect(try read(identifier, "160200") == .day(day(2016, 2, 29)))
            #expect(try read(identifier, "250504") == .day(day(2025, 5, 4)))
        }

        @Test(arguments: [
            (2026, "76", 2076), (2026, "77", 1977), (2026, "00", 2000), (2026, "99", 1999), (2049, "00", 2000), (2050, "00", 2100), (2050, "01", 2001),
            (2060, "10", 2110), (2060, "11", 2011), (2099, "49", 2149), (2099, "50", 2050), (2000, "50", 2050), (2000, "51", 1951),
        ])
        func `a year is from 49 years back to 50 years ahead`(current: Int, year: String, expected: Int) throws {
            #expect(try read("11", "\(year)0101", in: current) == .day(day(expected, 1, 1)))
        }

        @Test
        func `a date with a time is a moment`() throws {
            let date = try day(2025, 1, 31)
            #expect(try read("7003", "2501311400") == .moment(Calendar.Gregorian.Moment(date: date, hour: 14)))
            #expect(try read("7011", "2501311430") == .moment(Calendar.Gregorian.Moment(date: date, hour: 14, minute: 30)))
            #expect(try read("8008", "25013114") == .moment(Calendar.Gregorian.Moment(date: date, hour: 14)))
            #expect(try read("8008", "2501311430") == .moment(Calendar.Gregorian.Moment(date: date, hour: 14, minute: 30)))
            #expect(try read("8008", "250131143059") == .moment(Calendar.Gregorian.Moment(date: date, hour: 14, minute: 30, second: 59)))
        }

        @Test(arguments: ["4324", "4325"])
        func `a delivery time of nines is no time, and its day may be 00`(identifier: String) throws {
            #expect(try read(identifier, "1602009999") == .day(day(2016, 2, 29)))
            #expect(try read(identifier, "2501311430") == .moment(Calendar.Gregorian.Moment(date: day(2025, 1, 31), hour: 14, minute: 30)))
        }

        @Test
        func `a date without a time is a day, and a harvest may last several days`() throws {
            #expect(try read("4326", "250131") == .day(day(2025, 1, 31)))
            #expect(try read("7006", "250131") == .day(day(2025, 1, 31)))
            #expect(try read("7007", "250131") == .day(day(2025, 1, 31)))
            #expect(try read("7011", "250131") == .day(day(2025, 1, 31)))
            #expect(try read("7007", "250131250202") == .days(day(2025, 1, 31)...day(2025, 2, 2)))
        }

        @Test
        func `a date of birth has its century`() throws {
            #expect(try read("7250", "19160229") == .day(day(1916, 2, 29)))
            #expect(try read("7251", "191602291430") == .moment(Calendar.Gregorian.Moment(date: day(1916, 2, 29), hour: 14, minute: 30)))
        }

        @Test(arguments: [
            ("11", "251301", GS1.GeneralSpecificationsStandard.ElementString.Date.Error.date), ("11", "250000", .date), ("11", "250230", .date),
            ("4326", "250200", .date), ("7003", "2502001200", .date), ("7006", "250200", .date), ("7011", "250200", .date), ("7250", "20250200", .date),
            ("7003", "2501012400", .time), ("7003", "2501011260", .time), ("8008", "250101120060", .time), ("7003", "2501019999", .time),
            ("7007", "250102250102", .order), ("7007", "250102250101", .order), ("10", "250101", .identifier), ("8005", "250101", .identifier),
        ])
        func `another value is refused with the reason`(
            identifier: String,
            value: String,
            error: GS1.GeneralSpecificationsStandard.ElementString.Date.Error
        ) {
            #expect(throws: error) { try read(identifier, value) }
        }
    }
#endif
