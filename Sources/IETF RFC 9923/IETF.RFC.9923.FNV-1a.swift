extension IETF.RFC.`9923` {
    @frozen public struct `FNV-1a`<Value: IETF.RFC.`9923`.Size>: Sendable, Hashable {
        @usableFromInline
        var state: Value

        @inlinable
        public init() {
            self.state = Value.fnv.offsetBasis
        }

        @inlinable
        public init(basis: Value) {
            self.state = basis
        }
    }
}

extension IETF.RFC.`9923`.`FNV-1a` {
    @inlinable
    public mutating func update(with byte: UInt8) {
        state ^= Value(byte)
        state &*= Value.fnv.prime
    }

    @inlinable
    public mutating func update(with bytes: some Swift.Sequence<UInt8>) {
        for byte in bytes {
            update(with: byte)
        }
    }

    @inlinable
    public static func hash(_ bytes: some Swift.Sequence<UInt8>) -> Value {
        var hasher = Self()
        hasher.update(with: bytes)
        return hasher.value
    }
}

extension IETF.RFC.`9923`.`FNV-1a` {
    public var value: Value { state }
}
