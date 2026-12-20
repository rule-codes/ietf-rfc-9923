#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_9923
    import Testing

    extension Allocations {
        static let bytes: [UInt8] = [0x66, 0x6F, 0x6F, 0x62, 0x61, 0x72]

        @Test
        func `FNV-1 update with a byte`() {
            Self.record("IETF.RFC.`9923`.`FNV-1`.update(with: UInt8)", expected: 0) {
                var hasher = IETF.RFC.`9923`.`FNV-1`<UInt64>()
                hasher.update(with: 0x61 as UInt8)
                Benchmark.consume(hasher)
            }
        }

        @Test
        func `FNV-1 update with bytes`() {
            let bytes = Self.bytes
            Self.record("IETF.RFC.`9923`.`FNV-1`.update(with: some Swift.Sequence<UInt8>)", expected: 0) {
                var hasher = IETF.RFC.`9923`.`FNV-1`<UInt64>()
                hasher.update(with: bytes)
                Benchmark.consume(hasher)
            }
        }

        @Test
        func `FNV-1 value`() {
            let hasher = IETF.RFC.`9923`.`FNV-1`<UInt64>()
            Self.record("IETF.RFC.`9923`.`FNV-1`.value", expected: 0) { Benchmark.consume(hasher.value) }
        }

        @Test
        func `FNV-1 hash`() {
            let bytes = Self.bytes
            Self.record("IETF.RFC.`9923`.`FNV-1`.hash(_:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`9923`.`FNV-1`<UInt64>.hash(bytes))
            }
        }

        @Test
        func `FNV-1a update with a byte`() {
            Self.record("IETF.RFC.`9923`.`FNV-1a`.update(with: UInt8)", expected: 0) {
                var hasher = IETF.RFC.`9923`.`FNV-1a`<UInt64>()
                hasher.update(with: 0x61 as UInt8)
                Benchmark.consume(hasher)
            }
        }

        @Test
        func `FNV-1a update with bytes`() {
            let bytes = Self.bytes
            Self.record("IETF.RFC.`9923`.`FNV-1a`.update(with: some Swift.Sequence<UInt8>)", expected: 0) {
                var hasher = IETF.RFC.`9923`.`FNV-1a`<UInt64>()
                hasher.update(with: bytes)
                Benchmark.consume(hasher)
            }
        }

        @Test
        func `FNV-1a value`() {
            let hasher = IETF.RFC.`9923`.`FNV-1a`<UInt64>()
            Self.record("IETF.RFC.`9923`.`FNV-1a`.value", expected: 0) { Benchmark.consume(hasher.value) }
        }

        @Test
        func `FNV-1a hash`() {
            let bytes = Self.bytes
            Self.record("IETF.RFC.`9923`.`FNV-1a`.hash(_:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`9923`.`FNV-1a`<UInt64>.hash(bytes))
            }
        }
    }
#endif
