#if Decimal
    public import Decimal
    public import GS1_General_Specifications_Standard

    extension GS1.GeneralSpecificationsStandard.ElementString {

        public var decimal: Decimal.Format64? {
            guard let decimals = identifier.decimals else { return nil }
            let isNegative = value.utf8.last == UInt8(ascii: "-")
            let hasCurrency = identifier.value.hasPrefix("391") || identifier.value.hasPrefix("393")
            let digits = value.utf8.dropFirst(hasCurrency ? 3 : 0).dropLast(isNegative ? 1 : 0)
            let number = digits.reduce(0) { $0 * 10 + Int64($1 - UInt8(ascii: "0")) }
            return Decimal.Format64(sign: isNegative ? .minus : .plus, exponent: -decimals, significand: Decimal.Format64(number))
        }
    }
#endif
