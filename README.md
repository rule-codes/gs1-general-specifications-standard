# gs1-general-specifications-standard

The GS1 General Specifications Standard: GTIN and the other GS1 identification keys, their check digits, and element strings with application identifiers.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/gs1-general-specifications-standard", branch: "main")`
- `.product(name: "GS1 General Specifications Standard", package: "gs1-general-specifications-standard")`
- `.product(name: "GS1 General Specifications Standard JSON", package: "gs1-general-specifications-standard")`, which needs `traits: ["JSON"]` on the `.package` line
- `.product(name: "GS1 General Specifications Standard Form", package: "gs1-general-specifications-standard")`, which needs `traits: ["Form"]` on the `.package` line
- `.product(name: "GS1 General Specifications Standard Calendar", package: "gs1-general-specifications-standard")`, which needs `traits: ["Calendar"]` on the `.package` line
- `.product(name: "GS1 General Specifications Standard Decimal", package: "gs1-general-specifications-standard")`, which needs `traits: ["Decimal"]` on the `.package` line
- `.product(name: "GS1 General Specifications Standard Position", package: "gs1-general-specifications-standard")`, which needs `traits: ["Position"]` on the `.package` line

## Products

- `GS1 General Specifications Standard` (library)
- `GS1 General Specifications Standard JSON` (library)
- `GS1 General Specifications Standard Form` (library)
- `GS1 General Specifications Standard Calendar` (library)
- `GS1 General Specifications Standard Decimal` (library)
- `GS1 General Specifications Standard Position` (library)

## Traits

- `JSON`
- `Form`
- `Calendar`
- `Decimal`
- `Position`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### GS1_General_Specifications_Standard

- `GS1.GeneralSpecificationsStandard` (enum)
- `GS1.GeneralSpecificationsStandard.ApplicationIdentifier` (struct)
- `GS1.GeneralSpecificationsStandard.ApplicationIdentifier.Format` (struct)
- `GS1.GeneralSpecificationsStandard.CPID` (struct)
- `GS1.GeneralSpecificationsStandard.CheckCharacters` (struct)
- `GS1.GeneralSpecificationsStandard.CheckDigit` (struct)
- `GS1.GeneralSpecificationsStandard.ElementString` (struct)
- `GS1.GeneralSpecificationsStandard.ElementString.Concatenation` (struct)
- `GS1.GeneralSpecificationsStandard.ElementString.Error` (enum)
- `GS1.GeneralSpecificationsStandard.Error` (enum)
- `GS1.GeneralSpecificationsStandard.GCN` (struct)
- `GS1.GeneralSpecificationsStandard.GDTI` (struct)
- `GS1.GeneralSpecificationsStandard.GIAI` (struct)
- `GS1.GeneralSpecificationsStandard.GINC` (struct)
- `GS1.GeneralSpecificationsStandard.GLN` (struct)
- `GS1.GeneralSpecificationsStandard.GMN` (struct)
- `GS1.GeneralSpecificationsStandard.GRAI` (struct)
- `GS1.GeneralSpecificationsStandard.GSIN` (struct)
- `GS1.GeneralSpecificationsStandard.GSRN` (struct)
- `GS1.GeneralSpecificationsStandard.GTIN` (struct)
- `GS1.GeneralSpecificationsStandard.GTIN.Indicator` (enum)
- `GS1.GeneralSpecificationsStandard.GTIN.Length` (enum)
- `GS1.GeneralSpecificationsStandard.GTIN.ZeroSuppressed` (struct)
- `GS1.GeneralSpecificationsStandard.HIDRI` (struct)
- `GS1.GeneralSpecificationsStandard.ITIP` (struct)
- `GS1.GeneralSpecificationsStandard.Key` (protocol)
- `GS1.GeneralSpecificationsStandard.Prefix` (enum)
- `GS1.GeneralSpecificationsStandard.Prefix.Circulation` (enum)
- `GS1.GeneralSpecificationsStandard.SSCC` (struct)

### GS1_General_Specifications_Standard_Calendar

- `GS1.GeneralSpecificationsStandard.ElementString.Date` (enum)
- `GS1.GeneralSpecificationsStandard.ElementString.Date.Error` (enum)

### GS1_General_Specifications_Standard_Position

- `GS1.GeneralSpecificationsStandard.Position` (struct)
- `GS1.GeneralSpecificationsStandard.Position.Error` (enum)

## Left out

The package implements Release 26.0 of January 2026.

- What a part of a value may say beyond its characters and its length: a code of another document (countries, currencies, the sexes of ISO/IEC 5218), a flag that is 0 or 1 (AI 4321 to 4323), a serial number that may not begin with 0 (AI 8011), an IBAN, percent-encoded text. The currency of AI 391n and 393n stands in the first three digits of the value and is no part of `decimal`.
- The unit of a measure (Tables 3-2 and 3-3), and which identifiers must or must not stand together (section 4.13).
- That a date is on the calendar is checked when `ElementString.Date` reads it, not when the element string is made.
- The check digits of price and weight fields (sections 7.9.2 to 7.9.4), which are used inside numbers for restricted circulation.
- The way from 14 digits back to a shorter GTIN: a GTIN-12 may begin with zeros of its own, so the document states no rule for it (section 1.3.1).
- The U.P.C. Prefix (section 1.2.3.4): a prefix is read by Table 1-4, also in 12 digits. The two tables differ on the prefix 5.
- Where a GS1 Company Prefix ends inside a key: the digits do not say it.
- ISBN, ISMN and ISSN, which are other documents.
- Drawing and scanning a symbol, the `%` that a GS1 QR Code may use as separator included.

## Notice

`Tests/Fixtures/GS1_Application_Identifiers.jsonld` is GS1's own list of application identifiers, version 1.2, last modified on 26 January 2026, from [ref.gs1.org](https://ref.gs1.org/ai/GS1_Application_Identifiers.jsonld), fetched on 27 December 2026 and unchanged. A test compares the package with it.

That file is under the Apache License 2.0 (`Tests/Fixtures/LICENSE`), and the AGPL and commercial licence above do not cover it:

```
Copyright 2015-2019 GS1 AISBL
Licensed under the Apache License, Version 2.0
```

GS1 and the GS1 logo are registered trademarks of GS1 AISBL. This package is independent of GS1.
