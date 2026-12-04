extension IETF.RFC.`9923` {
    /// The FNV-1a hash (RFC 9923 §2): the octet is XORed in before the multiply; RFC 9923 suggests it for general use.
    ///
    /// The value is a running hash. Each call to `update(with:)` continues it over more octets,
    /// so hashing `X` and then `Y` gives the hash of `X | Y` (RFC 9923 §4).
    public struct `FNV-1a`<Value: IETF.RFC.`9923`.Size>: Sendable, Hashable {
        @usableFromInline
        var state: Value

        /// A hash that starts from the size's standard offset basis.
        @inlinable
        public init() {
            self.state = Value.fnv.offsetBasis
        }

        /// A hash that starts from `basis`.
        ///
        /// Pass an earlier hash value to continue it (RFC 9923 §4), or zero to get FNV-0.
        @inlinable
        public init(basis: Value) {
            self.state = basis
        }
    }
}

extension IETF.RFC.`9923`.`FNV-1a` {
    /// Continues the hash over one octet.
    @inlinable
    public mutating func update(with byte: UInt8) {
        state ^= Value(byte)
        state &*= Value.fnv.prime
    }

    /// Continues the hash over `bytes`, in order.
    @inlinable
    public mutating func update(with bytes: some Swift.Sequence<UInt8>) {
        for byte in bytes {
            update(with: byte)
        }
    }

    /// The hash of `bytes` from the standard offset basis.
    @inlinable
    public static func hash(_ bytes: some Swift.Sequence<UInt8>) -> Value {
        var hasher = Self()
        hasher.update(with: bytes)
        return hasher.value
    }
}

extension IETF.RFC.`9923`.`FNV-1a` {

    /// The hash of the octets so far, or the basis if there were none.
    public var value: Value { state }
}
