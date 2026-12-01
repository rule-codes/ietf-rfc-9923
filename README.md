# ietf-rfc-9923

Use this package when you need the FNV-1 or FNV-1a hash of some bytes, as RFC 9923 defines them: a fast, non-cryptographic hash for hash tables, cache keys, entity tags and content-addressed names. Start from ``IETF.RFC.`9923`.`FNV-1a`<UInt64>``; RFC 9923 suggests FNV-1a for general use. Call `hash(_:)` for the hash of one sequence of bytes, or make a value, call `update(with:)` once per piece, and read `value`. ``IETF.RFC.`9923`.`FNV-1` `` is the same hash with the two steps in the other order. Choose the hash size with the generic parameter: `UInt32`, `UInt64` or `UInt128`. Do not use FNV where an attacker can choose the input and gains from a collision; use a cryptographic hash for that.

## Laws

- The 32-, 64- and 128-bit sizes use the primes and offset bases of RFC 9923 §5 bit for bit; `UInt64.fnv` is prime `0x100000001b3` and offset basis `0xcbf29ce484222325`. The 256-, 512- and 1024-bit sizes are not offered, because no standard-library integer holds them.
- FNV-1a XORs each octet into the hash and then multiplies by the prime; FNV-1 multiplies and then XORs. The multiply wraps modulo `2^bitWidth`.
- A new hash holds the offset basis, so the hash of no octets is the offset basis.
- `update(with:)` continues the hash. Updating with `X` and then `Y` gives the same value as updating with `X | Y` once, and so does a new hash made with `init(basis:)` from the value after `X`, then updated with `Y` (RFC 9923 §4).
- `init(basis: 0)` with FNV-1 is FNV-0. FNV-0 of `chongo <Landon Curt Noll> /\../\` is the offset basis of each size (RFC 9923 §2.2).
- `value` is an integer in the platform's byte order. RFC 9923 §2.3 asks for little-endian octets when a hash is stored or sent; use `value.littleEndian` or write the octets low byte first.
