# gs1-general-specifications-standard

The GS1 General Specifications Standard: GTIN and the other GS1 identification keys, their check digits, and element strings with application identifiers.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/gs1-general-specifications-standard", branch: "main")`
- `.product(name: "GS1 General Specifications Standard", package: "gs1-general-specifications-standard")`
- `.product(name: "GS1 General Specifications Standard JSON", package: "gs1-general-specifications-standard")`, which needs `traits: ["JSON"]` on the `.package` line
- `.product(name: "GS1 General Specifications Standard Form", package: "gs1-general-specifications-standard")`, which needs `traits: ["Form"]` on the `.package` line

## Products

- `GS1 General Specifications Standard` (library)
- `GS1 General Specifications Standard JSON` (library)
- `GS1 General Specifications Standard Form` (library)

## Traits

- `JSON`
- `Form`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Left out

The package implements Release 26.0 of January 2026.

- The formats of the application identifiers (section 3.2): a value is held to its characters and to at most 90 of them, and only an identifier of a key or of predefined length has its whole value checked. Whether an identifier of three or four digits is assigned is not checked either.
- The meaning of a value that is no key: dates (sections 3.4 and 7.12), decimal positions (7.8.7) and geographic positions (7.13).
- The check digits of price and weight fields (sections 7.9.2 to 7.9.4), which are used inside numbers for restricted circulation.
- The way from 14 digits back to a shorter GTIN: a GTIN-12 may begin with zeros of its own, so the document states no rule for it (section 1.3.1).
- The U.P.C. Prefix (section 1.2.3.4): a prefix is read by Table 1-4, also in 12 digits. The two tables differ on the prefix 5.
- Where a GS1 Company Prefix ends inside a key: the digits do not say it.
- ISBN, ISMN and ISSN, which are other documents.
- Drawing and scanning a symbol, the `%` that a GS1 QR Code may use as separator included.
