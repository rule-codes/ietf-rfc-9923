# ietf-rfc-9923

Use this package when you need the FNV-1 or FNV-1a hash of some bytes, as RFC 9923 defines them: a fast, non-cryptographic hash for hash tables, cache keys, entity tags and content-addressed names.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-9923", branch: "main")`
- `.product(name: "IETF RFC 9923", package: "ietf-rfc-9923")`
- `.product(name: "IETF RFC 9923 Test Support", package: "ietf-rfc-9923")`

## Products

- `IETF RFC 9923` (library)
- `IETF RFC 9923 Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_9923

- `IETF.RFC.9923` (enum)
- `IETF.RFC.9923.Constants` (struct)
- `IETF.RFC.9923.FNV-1` (struct)
- `IETF.RFC.9923.FNV-1a` (struct)
- `IETF.RFC.9923.Size` (protocol)

### IETF_RFC_9923_Test_Support

- `IETF.RFC.9923.Laws` (enum)

## Laws

- ``IETF.RFC.`9923`.Laws.continuation(_:_:then:)``
- ``IETF.RFC.`9923`.Laws.fnv0DerivesOffsetBasis(_:)``
- ``IETF.RFC.`9923`.Laws.offset(_:)``
- ``IETF.RFC.`9923`.Laws.xorAndMultiply(_:from:octet:)``
