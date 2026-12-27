#if JSON
    public import Coder
    public import GS1_General_Specifications_Standard
    public import JSON

    extension GS1.GeneralSpecificationsStandard.Key where Self: JSON.Coded {

        @usableFromInline
        internal static func validated(_ text: consuming String) throws(JSON.Error) -> Self {
            do throws(GS1.GeneralSpecificationsStandard.Error) {
                return try Self(copy text)
            } catch {
                throw .typeMismatch(expected: "\(Self.self)", got: "\"\(text)\"")
            }
        }

        @usableFromInline
        internal static func text(_ value: borrowing Self) throws(JSON.Error) -> String {
            value.value
        }

        @inlinable
        public static var coder: Map<String, Self, JSON.Error>.Coder<JSON.String> {
            Map.Coder(upstream: JSON.String(), forward: validated, backward: text)
        }
    }

    extension GS1.GeneralSpecificationsStandard.GTIN: JSON.Coded {}

    extension GS1.GeneralSpecificationsStandard.GLN: JSON.Coded {}

    extension GS1.GeneralSpecificationsStandard.SSCC: JSON.Coded {}

    extension GS1.GeneralSpecificationsStandard.GSIN: JSON.Coded {}

    extension GS1.GeneralSpecificationsStandard.GINC: JSON.Coded {}

    extension GS1.GeneralSpecificationsStandard.GRAI: JSON.Coded {}

    extension GS1.GeneralSpecificationsStandard.GIAI: JSON.Coded {}

    extension GS1.GeneralSpecificationsStandard.GSRN: JSON.Coded {}

    extension GS1.GeneralSpecificationsStandard.GCN: JSON.Coded {}

    extension GS1.GeneralSpecificationsStandard.GDTI: JSON.Coded {}

    extension GS1.GeneralSpecificationsStandard.CPID: JSON.Coded {}

    extension GS1.GeneralSpecificationsStandard.GMN: JSON.Coded {}

    extension GS1.GeneralSpecificationsStandard.HIDRI: JSON.Coded {}

    extension GS1.GeneralSpecificationsStandard.ITIP: JSON.Coded {}
#endif
