import GS1_General_Specifications_Standard
import Testing

@Suite
struct `GS1.GeneralSpecificationsStandard.Prefix Tests` {

    @Test(arguments: [
        ("000000012345", GS1.GeneralSpecificationsStandard.Prefix.restricted(.company)),
        ("000000112345", .unused), ("000009912345", .unused),
        ("000010012345", .productCode), ("001912345678", .productCode), ("019912345678", .productCode),
        ("021234567890", .restricted(.region)), ("031234567890", .productCode),
        ("041234567890", .restricted(.company)), ("051234567890", .productCode), ("099999999999", .productCode),
        ("100123456789", .company), ("199123456789", .company),
        ("200123456789", .restricted(.region)), ("299123456789", .restricted(.region)),
        ("300123456789", .company), ("950123456789", .company), ("951123456789", .manager),
        ("952123456789", .demonstration), ("953123456789", .company), ("976123456789", .company),
        ("977123456789", .issn), ("978123456789", .isbn), ("979123456789", .isbn), ("980123456789", .refund),
        ("981123456789", .currencyCoupon), ("983123456789", .currencyCoupon),
        ("984123456789", .reserved), ("989123456789", .reserved),
        ("990123456789", .coupon), ("999999999999", .coupon),
    ])
    func `the first digits of 13 have the meaning of Table 1-4`(body: String, prefix: GS1.GeneralSpecificationsStandard.Prefix) throws {
        #expect(try GS1.GeneralSpecificationsStandard.GTIN(body + GS1.GeneralSpecificationsStandard.CheckDigit(body).description).prefix == prefix)
    }

    @Test(arguments: [
        ("0001234", GS1.GeneralSpecificationsStandard.Prefix.restricted(.company)), ("0991234", .restricted(.company)),
        ("1001234", .gtin8), ("1991234", .gtin8),
        ("2001234", .restricted(.company)), ("2991234", .restricted(.company)),
        ("3001234", .gtin8), ("9511234", .gtin8), ("9521234", .demonstration), ("9531234", .gtin8),
        ("9761234", .gtin8), ("9771234", .reserved), ("9991234", .reserved),
    ])
    func `the first digits of 8 have the meaning of Table 1-5`(body: String, prefix: GS1.GeneralSpecificationsStandard.Prefix) throws {
        #expect(try GS1.GeneralSpecificationsStandard.GTIN(body + GS1.GeneralSpecificationsStandard.CheckDigit(body).description).prefix == prefix)
    }
}
