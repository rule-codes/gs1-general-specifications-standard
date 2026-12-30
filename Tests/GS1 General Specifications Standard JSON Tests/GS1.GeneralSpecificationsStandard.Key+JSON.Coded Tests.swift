#if JSON
    import GS1_General_Specifications_Standard
    import GS1_General_Specifications_Standard_JSON
    import JSON
    import Testing

    @Suite
    struct `GS1.GeneralSpecificationsStandard.Key+JSON.Coded Tests` {

        private func written<Value: GS1.GeneralSpecificationsStandard.Key & JSON.Coded>(_ type: Value.Type, _ text: String) throws {
            let value = try Value.coder.parse(json: .string(text))
            #expect(value.value == text)
            #expect(try Value.serialize(value).value.string == text)
        }

        @Test
        func `each key is a JSON string`() throws {
            try written(GS1.GeneralSpecificationsStandard.GTIN.self, "614141234561")
            try written(GS1.GeneralSpecificationsStandard.GLN.self, "9521234500018")
            try written(GS1.GeneralSpecificationsStandard.SSCC.self, "376123450000010008")
            try written(GS1.GeneralSpecificationsStandard.GSIN.self, "54123450000001232")
            try written(GS1.GeneralSpecificationsStandard.GINC.self, "9521234ABC")
            try written(GS1.GeneralSpecificationsStandard.GRAI.self, "9524141234564789")
            try written(GS1.GeneralSpecificationsStandard.GIAI.self, "09521234500XY098")
            try written(GS1.GeneralSpecificationsStandard.GSRN.self, "541234500000012346")
            try written(GS1.GeneralSpecificationsStandard.GCN.self, "54123450001360042")
            try written(GS1.GeneralSpecificationsStandard.GDTI.self, "5412345000129Ab")
            try written(GS1.GeneralSpecificationsStandard.CPID.self, "9521234#A")
            try written(GS1.GeneralSpecificationsStandard.GMN.self, "1987654Ad4X4bL5ttr2310c2K")
            try written(GS1.GeneralSpecificationsStandard.HIDRI.self, "1987654Ad4X4bL5ttr2310c2K")
            try written(GS1.GeneralSpecificationsStandard.ITIP.self, "095212345000010203")
        }

        @Test
        func `a string that is no key is refused by its name`() {
            #expect(throws: JSON.Error.typeMismatch(expected: "GTIN", got: "\"614141234560\"")) {
                try GS1.GeneralSpecificationsStandard.GTIN.coder.parse(json: .string("614141234560"))
            }
        }
    }
#endif
