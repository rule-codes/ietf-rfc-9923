extension IETF.RFC.`9923` {
    /// The FNV prime and offset basis of one hash size (RFC 9923 §2.1, §2.2, §5).
    public struct Constants<Value: FixedWidthInteger & UnsignedInteger & Sendable>: Sendable, Hashable {
        /// The FNV prime that the hash is multiplied by, modulo `2^bitWidth`.
        public let prime: Value

        /// The value the hash starts from before any octet is hashed.
        public let offsetBasis: Value

        @inlinable
        public init(prime: Value, offsetBasis: Value) {
            self.prime = prime
            self.offsetBasis = offsetBasis
        }
    }
}
