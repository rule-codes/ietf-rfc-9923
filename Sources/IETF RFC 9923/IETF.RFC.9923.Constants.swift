extension IETF.RFC.`9923` {
    @frozen public struct Constants<Value: FixedWidthInteger & UnsignedInteger & Sendable>: Sendable, Hashable {
        public let prime: Value

        public let offsetBasis: Value

        @inlinable
        public init(prime: Value, offsetBasis: Value) {
            self.prime = prime
            self.offsetBasis = offsetBasis
        }
    }
}
