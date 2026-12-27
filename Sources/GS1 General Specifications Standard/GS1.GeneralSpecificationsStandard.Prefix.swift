extension GS1.GeneralSpecificationsStandard {
    @frozen public enum Prefix: Hashable {
        case company
        case productCode
        case gtin8
        case restricted(Circulation)
        case unused
        case manager
        case demonstration
        case issn
        case isbn
        case refund
        case currencyCoupon
        case coupon
        case reserved
    }
}

extension GS1.GeneralSpecificationsStandard.Prefix {

    internal init(number: some Swift.Collection<UInt8>, count: Int = 7) {
        self =
            switch Self.leading(count, of: number) {
            case 0: .restricted(.company)
            case 1...99: .unused
            case 200_000...299_999: .restricted(.region)
            case 400_000...499_999: .restricted(.company)
            case 100...999_999: .productCode
            case 2_000_000...2_999_999: .restricted(.region)
            case 9_510_000...9_519_999: .manager
            case 9_520_000...9_529_999: .demonstration
            case 9_770_000...9_779_999: .issn
            case 9_780_000...9_799_999: .isbn
            case 9_800_000...9_809_999: .refund
            case 9_810_000...9_839_999: .currencyCoupon
            case 9_840_000...9_899_999: .reserved
            case 9_900_000...: .coupon
            default: .company
            }
    }

    internal init(eight number: some Swift.Collection<UInt8>) {
        self =
            switch Self.leading(3, of: number) {
            case 0...99, 200...299: .restricted(.company)
            case 952: .demonstration
            case 977...: .reserved
            default: .gtin8
            }
    }

    private static func leading(_ count: Int, of number: some Swift.Collection<UInt8>) -> UInt32 {
        number.prefix(count).reduce(0) { $0 * 10 + UInt32($1 &- UInt8(ascii: "0")) }
    }
}
