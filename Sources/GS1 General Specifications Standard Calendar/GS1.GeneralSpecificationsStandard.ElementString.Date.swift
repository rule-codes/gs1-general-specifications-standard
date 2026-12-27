#if Calendar
    public import Calendar_Gregorian
    public import GS1_General_Specifications_Standard

    extension GS1.GeneralSpecificationsStandard.ElementString {
        @frozen public enum Date: Hashable {
            case day(Calendar.Gregorian.Date)
            case days(ClosedRange<Calendar.Gregorian.Date>)
            case moment(Calendar.Gregorian.Moment)
        }
    }

    extension GS1.GeneralSpecificationsStandard.ElementString.Date {

        public init(
            _ element: GS1.GeneralSpecificationsStandard.ElementString,
            in current: Calendar.Gregorian.Year
        ) throws(GS1.GeneralSpecificationsStandard.ElementString.Date.Error) {
            var fields = element.value.utf8[...]
            switch element.identifier.value {
            case "11", "12", "13", "15", "16", "17":
                self = .day(try Self.day(&fields, orLast: Self.year(&fields, in: current)))

            case "4324", "4325":
                let day = try Self.day(&fields, orLast: Self.year(&fields, in: current))
                self = fields.elementsEqual("9999".utf8) ? .day(day) : .moment(try Self.moment(&fields, on: day))

            case "4326", "7006":
                self = .day(try Self.day(&fields, of: Self.year(&fields, in: current)))

            case "7003", "8008":
                self = .moment(try Self.moment(&fields, on: Self.day(&fields, of: Self.year(&fields, in: current))))

            case "7007":
                let start = try Self.day(&fields, of: Self.year(&fields, in: current))
                if fields.isEmpty {
                    self = .day(start)
                } else {
                    let end = try Self.day(&fields, of: Self.year(&fields, in: current))
                    guard start < end else { throw .order }
                    self = .days(start...end)
                }

            case "7011":
                let day = try Self.day(&fields, of: Self.year(&fields, in: current))
                self = fields.isEmpty ? .day(day) : .moment(try Self.moment(&fields, on: day))

            case "7250":
                self = .day(try Self.day(&fields, of: Calendar.Gregorian.Year(rawValue: Self.number(&fields, digits: 4))))

            case "7251":
                self = .moment(
                    try Self.moment(&fields, on: Self.day(&fields, of: Calendar.Gregorian.Year(rawValue: Self.number(&fields, digits: 4))))
                )

            default: throw .identifier
            }
        }

        private static func number(_ fields: inout Substring.UTF8View, digits count: Int) -> Int {
            let field = fields.prefix(count)
            fields = fields.dropFirst(count)
            return field.reduce(0) { $0 * 10 + Int($1 - UInt8(ascii: "0")) }
        }

        private static func year(_ fields: inout Substring.UTF8View, in current: Calendar.Gregorian.Year) -> Calendar.Gregorian.Year {
            let year = number(&fields, digits: 2)
            let place = Int(current) % 100
            let century = Int(current) - place
            return switch year - place {
            case 51...: Calendar.Gregorian.Year(rawValue: century - 100 + year)
            case ...(-50): Calendar.Gregorian.Year(rawValue: century + 100 + year)
            default: Calendar.Gregorian.Year(rawValue: century + year)
            }
        }

        private static func month(_ fields: inout Substring.UTF8View) throws(GS1.GeneralSpecificationsStandard.ElementString.Date.Error) -> Calendar.Gregorian.Month {
            do throws(Calendar.Gregorian.Month.Error) {
                return try Calendar.Gregorian.Month(number(&fields, digits: 2))
            } catch {
                throw .date
            }
        }

        private static func day(
            _ fields: inout Substring.UTF8View,
            of year: Calendar.Gregorian.Year
        ) throws(GS1.GeneralSpecificationsStandard.ElementString.Date.Error) -> Calendar.Gregorian.Date {
            let month = try month(&fields)
            do throws(Calendar.Gregorian.Month.Day.Error) {
                return try Calendar.Gregorian.Date(year: year, month: month, day: number(&fields, digits: 2))
            } catch {
                throw .date
            }
        }

        private static func day(
            _ fields: inout Substring.UTF8View,
            orLast year: Calendar.Gregorian.Year
        ) throws(GS1.GeneralSpecificationsStandard.ElementString.Date.Error) -> Calendar.Gregorian.Date {
            guard fields.dropFirst(2).starts(with: "00".utf8) else { return try day(&fields, of: year) }
            let month = try month(&fields)
            fields = fields.dropFirst(2)
            return Calendar.Gregorian.Year.Month(year: year, month: month).last
        }

        private static func moment(
            _ fields: inout Substring.UTF8View,
            on day: Calendar.Gregorian.Date
        ) throws(GS1.GeneralSpecificationsStandard.ElementString.Date.Error) -> Calendar.Gregorian.Moment {
            do throws(Calendar.Gregorian.Moment.Error) {
                return try Calendar.Gregorian.Moment(
                    date: day,
                    hour: number(&fields, digits: 2),
                    minute: number(&fields, digits: 2),
                    second: number(&fields, digits: 2)
                )
            } catch {
                throw .time
            }
        }
    }
#endif
