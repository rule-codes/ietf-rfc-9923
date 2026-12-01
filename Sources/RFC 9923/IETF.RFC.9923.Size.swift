extension IETF.RFC.`9923` {
    /// An unsigned integer whose bit width is an FNV hash size that RFC 9923 §5 gives constants for.
    ///
    /// `UInt32`, `UInt64` and `UInt128` conform.
    public protocol Size: FixedWidthInteger, UnsignedInteger, Sendable {
        /// The FNV prime and offset basis for this hash size.
        static var fnv: IETF.RFC.`9923`.Constants<Self> { get }
    }
}

extension UInt32: IETF.RFC.`9923`.Size {
    /// RFC 9923 §5: `2^24 + 2^8 + 0x93` and `0x811C9DC5`.
    @inlinable
    public static var fnv: IETF.RFC.`9923`.Constants<UInt32> {
        IETF.RFC.`9923`.Constants(
            prime: 0x0100_0193,
            offsetBasis: 0x811C_9DC5
        )
    }
}

extension UInt64: IETF.RFC.`9923`.Size {
    /// RFC 9923 §5: `2^40 + 2^8 + 0xB3` and `0xCBF29CE484222325`.
    @inlinable
    public static var fnv: IETF.RFC.`9923`.Constants<UInt64> {
        IETF.RFC.`9923`.Constants(
            prime: 0x0000_0100_0000_01B3,
            offsetBasis: 0xCBF2_9CE4_8422_2325
        )
    }
}

extension UInt128: IETF.RFC.`9923`.Size {
    /// RFC 9923 §5: `2^88 + 2^8 + 0x3B` and `0x6C62272E07BB014262B821756295C58D`.
    @inlinable
    public static var fnv: IETF.RFC.`9923`.Constants<UInt128> {
        IETF.RFC.`9923`.Constants(
            prime: 0x0000_0000_0100_0000_0000_0000_0000_013B,
            offsetBasis: 0x6C62_272E_07BB_0142_62B8_2175_6295_C58D
        )
    }
}
