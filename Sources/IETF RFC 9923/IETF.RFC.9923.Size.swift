extension IETF.RFC.`9923` {
    public protocol Size: FixedWidthInteger, UnsignedInteger, Sendable {
        static var fnv: IETF.RFC.`9923`.Constants<Self> { get }
    }
}

extension UInt32: IETF.RFC.`9923`.Size {
    @inlinable
    public static var fnv: IETF.RFC.`9923`.Constants<UInt32> {
        IETF.RFC.`9923`.Constants(
            prime: 0x0100_0193,
            offsetBasis: 0x811C_9DC5
        )
    }
}

extension UInt64: IETF.RFC.`9923`.Size {
    @inlinable
    public static var fnv: IETF.RFC.`9923`.Constants<UInt64> {
        IETF.RFC.`9923`.Constants(
            prime: 0x0000_0100_0000_01B3,
            offsetBasis: 0xCBF2_9CE4_8422_2325
        )
    }
}

extension UInt128: IETF.RFC.`9923`.Size {
    @inlinable
    public static var fnv: IETF.RFC.`9923`.Constants<UInt128> {
        IETF.RFC.`9923`.Constants(
            prime: 0x0000_0000_0100_0000_0000_0000_0000_013B,
            offsetBasis: 0x6C62_272E_07BB_0142_62B8_2175_6295_C58D
        )
    }
}
