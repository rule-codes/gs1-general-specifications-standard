#if Form
    import GS1_General_Specifications_Standard
    import GS1_General_Specifications_Standard_Form
    import Form
    import Testing

    @Suite
    struct `GS1.GeneralSpecificationsStandard.Key+Form.Coded Tests` {

        private func written<Value: GS1.GeneralSpecificationsStandard.Key & Form.Coded>(_ type: Value.Type, _ text: String) throws {
            var node = Form.Node.value(text)
            let value = try Value.fields.parse(&node)
            #expect(value.value == text)
            var written = Form.Node.value("")
            try Value.fields.serialize(value, into: &written)
            #expect(written == .value(text))
        }

        @Test
        func `each key is a form value`() throws {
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
        func `a value that is no key is refused by its name`() {
            #expect(throws: Form.Error.invalid(path: [], value: "614141234560", expected: "GTIN")) {
                var node = Form.Node.value("614141234560")
                return try GS1.GeneralSpecificationsStandard.GTIN.fields.parse(&node)
            }
        }
    }
#endif
