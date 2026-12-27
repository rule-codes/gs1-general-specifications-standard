#if Form
    public import Coder
    public import Form
    public import GS1_General_Specifications_Standard

    extension GS1.GeneralSpecificationsStandard.Key where Self: Form.Coded {

        @inlinable
        public static var fields: Map<String, Self, Form.Error>.Coder<Form.Scalar<String>> {
            Form.Scalar<String>()
                .map(
                    to: { text throws(Form.Error) in
                        do throws(GS1.GeneralSpecificationsStandard.Error) {
                            return try Self(text)
                        } catch {
                            throw .invalid(path: [], value: text, expected: "\(Self.self)")
                        }
                    },
                    from: { $0.value }
                )
        }
    }

    extension GS1.GeneralSpecificationsStandard.GTIN: Form.Coded {}

    extension GS1.GeneralSpecificationsStandard.GLN: Form.Coded {}

    extension GS1.GeneralSpecificationsStandard.SSCC: Form.Coded {}

    extension GS1.GeneralSpecificationsStandard.GSIN: Form.Coded {}

    extension GS1.GeneralSpecificationsStandard.GINC: Form.Coded {}

    extension GS1.GeneralSpecificationsStandard.GRAI: Form.Coded {}

    extension GS1.GeneralSpecificationsStandard.GIAI: Form.Coded {}

    extension GS1.GeneralSpecificationsStandard.GSRN: Form.Coded {}

    extension GS1.GeneralSpecificationsStandard.GCN: Form.Coded {}

    extension GS1.GeneralSpecificationsStandard.GDTI: Form.Coded {}

    extension GS1.GeneralSpecificationsStandard.CPID: Form.Coded {}

    extension GS1.GeneralSpecificationsStandard.GMN: Form.Coded {}

    extension GS1.GeneralSpecificationsStandard.HIDRI: Form.Coded {}

    extension GS1.GeneralSpecificationsStandard.ITIP: Form.Coded {}
#endif
