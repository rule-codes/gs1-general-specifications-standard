#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import GS1_General_Specifications_Standard
    import Testing

    extension Allocations {
        private static func read<Key: GS1.GeneralSpecificationsStandard.Key>(_ type: Key.Type, _ text: String) throws(GS1.GeneralSpecificationsStandard.Error) -> Key {
            try Key(text)
        }

        @Test
        func `GTIN from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.GTIN.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.GTIN("614141234561")) } catch {}
            }
        }

        @Test
        func `GLN from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.GLN.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.GLN("9521234500018")) } catch {}
            }
        }

        @Test
        func `SSCC from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.SSCC.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.SSCC("376123450000010008")) } catch {}
            }
        }

        @Test
        func `GSIN from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.GSIN.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.GSIN("54123450000001232")) } catch {}
            }
        }

        @Test
        func `GSRN from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.GSRN.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.GSRN("541234500000012346")) } catch {}
            }
        }

        @Test
        func `GRAI from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.GRAI.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.GRAI("9524141234564789")) } catch {}
            }
        }

        @Test
        func `GDTI from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.GDTI.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.GDTI("5412345000129Ab")) } catch {}
            }
        }

        @Test
        func `GCN from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.GCN.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.GCN("54123450001360042")) } catch {}
            }
        }

        @Test
        func `GMN from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.GMN.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.GMN("1987654Ad4X4bL5ttr2310c2K")) } catch {}
            }
        }

        @Test
        func `HIDRI from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.HIDRI.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.HIDRI("1987654Ad4X4bL5ttr2310c2K")) } catch {}
            }
        }

        @Test
        func `GIAI from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.GIAI.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.GIAI("09521234500XY098")) } catch {}
            }
        }

        @Test
        func `GINC from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.GINC.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.GINC("9521234ABC")) } catch {}
            }
        }

        @Test
        func `CPID from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.CPID.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.CPID("9521234#A")) } catch {}
            }
        }

        @Test
        func `ITIP from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.ITIP.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.ITIP("095212345000010203")) } catch {}
            }
        }

        @Test
        func `CheckDigit from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.CheckDigit.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.CheckDigit("61414123456")) } catch {}
            }
        }

        @Test
        func `CheckCharacters from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.CheckCharacters.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.CheckCharacters("1987654Ad4X4bL5ttr2310c")) } catch {}
            }
        }

        @Test
        func `GTIN prefix`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GTIN("614141234561")
            Self.record("GS1.GeneralSpecificationsStandard.GTIN.prefix", expected: 0) {
                Benchmark.consume(value.prefix)
            }
        }

        @Test
        func `GLN prefix`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GLN("9521234500018")
            Self.record("GS1.GeneralSpecificationsStandard.GLN.prefix", expected: 0) {
                Benchmark.consume(value.prefix)
            }
        }

        @Test
        func `SSCC prefix`() throws {
            let value = try GS1.GeneralSpecificationsStandard.SSCC("376123450000010008")
            Self.record("GS1.GeneralSpecificationsStandard.SSCC.prefix", expected: 0) {
                Benchmark.consume(value.prefix)
            }
        }

        @Test
        func `GSIN prefix`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GSIN("54123450000001232")
            Self.record("GS1.GeneralSpecificationsStandard.GSIN.prefix", expected: 0) {
                Benchmark.consume(value.prefix)
            }
        }

        @Test
        func `GSRN prefix`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GSRN("541234500000012346")
            Self.record("GS1.GeneralSpecificationsStandard.GSRN.prefix", expected: 0) {
                Benchmark.consume(value.prefix)
            }
        }

        @Test
        func `GRAI prefix`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GRAI("9524141234564789")
            Self.record("GS1.GeneralSpecificationsStandard.GRAI.prefix", expected: 0) {
                Benchmark.consume(value.prefix)
            }
        }

        @Test
        func `GDTI prefix`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GDTI("5412345000129Ab")
            Self.record("GS1.GeneralSpecificationsStandard.GDTI.prefix", expected: 0) {
                Benchmark.consume(value.prefix)
            }
        }

        @Test
        func `GCN prefix`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GCN("54123450001360042")
            Self.record("GS1.GeneralSpecificationsStandard.GCN.prefix", expected: 0) {
                Benchmark.consume(value.prefix)
            }
        }

        @Test
        func `GRAI serial`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GRAI("9524141234564789")
            Self.record("GS1.GeneralSpecificationsStandard.GRAI.serial", expected: 0) {
                Benchmark.consume(value.serial)
            }
        }

        @Test
        func `GDTI serial`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GDTI("5412345000129Ab")
            Self.record("GS1.GeneralSpecificationsStandard.GDTI.serial", expected: 0) {
                Benchmark.consume(value.serial)
            }
        }

        @Test
        func `GCN serial`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GCN("54123450001360042")
            Self.record("GS1.GeneralSpecificationsStandard.GCN.serial", expected: 0) {
                Benchmark.consume(value.serial)
            }
        }

        @Test
        func `GRAI field`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GRAI("9524141234564789")
            Self.record("GS1.GeneralSpecificationsStandard.GRAI.field", expected: 1) {
                Benchmark.consume(value.field)
            }
        }

        @Test
        func `GTIN padded`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GTIN("614141234561")
            Self.record("GS1.GeneralSpecificationsStandard.GTIN.padded", expected: 0) {
                Benchmark.consume(value.padded)
            }
        }

        @Test
        func `GTIN indicator`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GTIN("614141234561")
            Self.record("GS1.GeneralSpecificationsStandard.GTIN.indicator", expected: 0) {
                Benchmark.consume(value.indicator)
            }
        }

        @Test
        func `ITIP piece`() throws {
            let value = try GS1.GeneralSpecificationsStandard.ITIP("095212345000010203")
            Self.record("GS1.GeneralSpecificationsStandard.ITIP.piece", expected: 0) {
                Benchmark.consume(value.piece)
            }
        }

        @Test
        func `ITIP total`() throws {
            let value = try GS1.GeneralSpecificationsStandard.ITIP("095212345000010203")
            Self.record("GS1.GeneralSpecificationsStandard.ITIP.total", expected: 0) {
                Benchmark.consume(value.total)
            }
        }

        @Test
        func `CheckDigit description`() throws {
            let value = try GS1.GeneralSpecificationsStandard.CheckDigit("61414123456")
            Self.record("GS1.GeneralSpecificationsStandard.CheckDigit.description", expected: 0) {
                Benchmark.consume(value.description)
            }
        }

        @Test
        func `CheckCharacters description`() throws {
            let value = try GS1.GeneralSpecificationsStandard.CheckCharacters("1987654Ad4X4bL5ttr2310c")
            Self.record("GS1.GeneralSpecificationsStandard.CheckCharacters.description", expected: 0) {
                Benchmark.consume(value.description)
            }
        }

        @Test
        func `ApplicationIdentifier description`() throws {
            let value = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier("01")
            Self.record("GS1.GeneralSpecificationsStandard.ApplicationIdentifier.description", expected: 0) {
                Benchmark.consume(value.description)
            }
        }

        @Test
        func `format description`() throws {
            let value = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier("253")
            Self.record("GS1.GeneralSpecificationsStandard.ApplicationIdentifier.Format.description", expected: 1) {
                Benchmark.consume(value.format.description)
            }
        }

        @Test
        func `a key from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.Key.init(_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try Self.read(GS1.GeneralSpecificationsStandard.GTIN.self, "614141234561")) } catch {}
            }
        }

        @Test
        func `a key description`() throws {
            let value = try GS1.GeneralSpecificationsStandard.GTIN("614141234561")
            Self.record("GS1.GeneralSpecificationsStandard.Key.description", expected: 0) {
                Benchmark.consume(value.description)
            }
        }

        @Test
        func `ZeroSuppressed from text`() {
            Self.record("GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed.init(_: some StringProtocol)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed("123455")) } catch {}
            }
        }

        @Test
        func `ZeroSuppressed from a GTIN`() throws {
            let gtin = try GS1.GeneralSpecificationsStandard.GTIN("012345000058")
            Self.record("GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed.init(_: GS1.GeneralSpecificationsStandard.GTIN)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed(gtin)) } catch {}
            }
        }

        @Test
        func `element from its parts`() throws {
            let identifier = try GS1.GeneralSpecificationsStandard.ApplicationIdentifier("01")
            Self.record("GS1.GeneralSpecificationsStandard.ElementString.init(_:_:)", expected: 0) {
                do throws(GS1.GeneralSpecificationsStandard.ElementString.Error) { Benchmark.consume(try GS1.GeneralSpecificationsStandard.ElementString(identifier, "09521234500001")) } catch {}
            }
        }

        @Test
        func `element description`() throws {
            let element = try GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier("01"), "09521234500001")
            Self.record("GS1.GeneralSpecificationsStandard.ElementString.description", expected: 1) {
                Benchmark.consume(element.description)
            }
        }

        @Test
        func `element interpretation`() throws {
            let element = try GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier("01"), "09521234500001")
            Self.record("GS1.GeneralSpecificationsStandard.ElementString.interpretation", expected: 1) {
                Benchmark.consume(element.interpretation)
            }
        }

        @Test
        func `message from its elements`() throws {
            let element = try GS1.GeneralSpecificationsStandard.ElementString(GS1.GeneralSpecificationsStandard.ApplicationIdentifier("01"), "09521234500001")
            let elements = [element]
            Self.record("GS1.GeneralSpecificationsStandard.ElementString.Concatenation.init(_: [GS1.GeneralSpecificationsStandard.ElementString])", expected: 0) {
                Benchmark.consume(GS1.GeneralSpecificationsStandard.ElementString.Concatenation(elements))
            }
        }

        @Test
        func `message description`() throws {
            let message = try GS1.GeneralSpecificationsStandard.ElementString.Concatenation("0109521234500001")
            Self.record("GS1.GeneralSpecificationsStandard.ElementString.Concatenation.description", expected: 1) {
                Benchmark.consume(message.description)
            }
        }

        @Test
        func `message interpretation`() throws {
            let message = try GS1.GeneralSpecificationsStandard.ElementString.Concatenation("0109521234500001")
            Self.record("GS1.GeneralSpecificationsStandard.ElementString.Concatenation.interpretation", expected: 1) {
                Benchmark.consume(message.interpretation)
            }
        }
    }
#endif
