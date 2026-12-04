import Testing

@testable import RFC_9923

enum `IETF.RFC.9923 Tests` {}

extension `IETF.RFC.9923 Tests` {
    @Suite
    struct `RFC 9923 Tests` {
        @Suite struct `Test Vectors` {}
        @Suite struct `Continuation` {}
        @Suite struct `Constants` {}
    }
}

/// The test strings of RFC 9923 §8.3 (`teststring[]` in `main.c`), as octets.
let vectors: [[UInt8]] = [
    [],
    Array("a".utf8),
    Array("foobar".utf8),
    Array("Hello!".utf8) + [0x01, 0xFF, 0xED],
]

/// The same strings with the terminating NUL that the block tests of RFC 9923 §8.3 include.
let terminated: [[UInt8]] = vectors.map { $0 + [0x00] }

/// The string whose FNV-0 hash is the offset basis of every size (RFC 9923 §2.2).
let basisString = Array(#"chongo <Landon Curt Noll> /\../\"#.utf8)

extension `IETF.RFC.9923 Tests`.`RFC 9923 Tests`.`Test Vectors` {
    // RFC 9923 §8.3, Test32: FNV32svalues and FNV32bvalues.
    @Test
    func `FNV-1a 32 matches the RFC vectors`() {
        let strings: [UInt32] = [0x811c_9dc5, 0xe40c_292c, 0xbf9c_f968, 0xfd9d_3881]
        let blocks: [UInt32] = [0x050c_5d1f, 0x2b24_d044, 0x0c1c_9eb8, 0xbf7f_f313]
        for (input, expected) in zip(vectors, strings) {
            #expect(IETF.RFC.`9923`.`FNV-1a`<UInt32>.hash(input) == expected)
        }
        for (input, expected) in zip(terminated, blocks) {
            #expect(IETF.RFC.`9923`.`FNV-1a`<UInt32>.hash(input) == expected)
        }
    }

    // RFC 9923 §8.3, Test64: FNV64svalues and FNV64bvalues.
    @Test
    func `FNV-1a 64 matches the RFC vectors`() {
        let strings: [UInt64] = [
            0xcbf2_9ce4_8422_2325, 0xaf63_dc4c_8601_ec8c, 0x8594_4171_f739_67e8, 0xbd51_ea70_94ee_6fa1,
        ]
        let blocks: [UInt64] = [
            0xaf63_bd4c_8601_b7df, 0x089b_e207_b544_f1e4, 0x3453_1ca7_168b_8f38, 0xa0a0_fe4d_1127_ae93,
        ]
        for (input, expected) in zip(vectors, strings) {
            #expect(IETF.RFC.`9923`.`FNV-1a`<UInt64>.hash(input) == expected)
        }
        for (input, expected) in zip(terminated, blocks) {
            #expect(IETF.RFC.`9923`.`FNV-1a`<UInt64>.hash(input) == expected)
        }
    }

    // RFC 9923 §8.3, Test128: FNV128svalues and FNV128bvalues.
    @Test
    func `FNV-1a 128 matches the RFC vectors`() {
        let strings: [UInt128] = [
            0x6c62_272e_07bb_0142_62b8_2175_6295_c58d,
            0xd228_cb69_6f1a_8caf_7891_2b70_4e4a_8964,
            0x343e_1662_793c_64bf_6f0d_3597_ba44_6f18,
            0x7420_2c60_0b05_1c16_5b1a_cafe_d10d_1419,
        ]
        let blocks: [UInt128] = [
            0xd228_cb69_101a_8caf_7891_2b70_4e4a_147f,
            0x0880_9545_19ab_1be9_5aa0_7330_55b7_0e0c,
            0xe01f_cf9a_454f_f78d_a540_f1b2_3234_b288,
            0xe267_a741_a849_8f82_19f7_c78b_3b17_bac3,
        ]
        for (input, expected) in zip(vectors, strings) {
            #expect(IETF.RFC.`9923`.`FNV-1a`<UInt128>.hash(input) == expected)
        }
        for (input, expected) in zip(terminated, blocks) {
            #expect(IETF.RFC.`9923`.`FNV-1a`<UInt128>.hash(input) == expected)
        }
    }

    // RFC 9923 §2.2: the offset basis is the FNV-0 hash of the basis string.
    // FNV-0 is FNV-1 started from zero, so this checks FNV-1 against the RFC at every size.
    @Test
    func `FNV-0 of the basis string is the offset basis`() {
        var h32 = IETF.RFC.`9923`.`FNV-1`<UInt32>(basis: 0)
        h32.update(with: basisString)
        #expect(h32.value == 0x811C_9DC5)

        var h64 = IETF.RFC.`9923`.`FNV-1`<UInt64>(basis: 0)
        h64.update(with: basisString)
        #expect(h64.value == 0xCBF2_9CE4_8422_2325)

        var h128 = IETF.RFC.`9923`.`FNV-1`<UInt128>(basis: 0)
        h128.update(with: basisString)
        #expect(h128.value == 0x6C62_272E_07BB_0142_62B8_2175_6295_C58D)
    }

    // RFC 9923 has FNV-1a vectors only. These FNV-1 values are the published reference
    // values for "", "a" and "foobar", and the RFC string with octets 0x01 0xFF 0xED,
    // checked against an independent implementation of the §2 pseudocode.
    @Test
    func `FNV-1 matches the reference values`() {
        let v32: [UInt32] = [0x811c_9dc5, 0x050c_5d7e, 0x31f0_b262, 0x7f4e_84d5]
        let v64: [UInt64] = [
            0xcbf2_9ce4_8422_2325, 0xaf63_bd4c_8601_b7be, 0x340d_8765_a4dd_a9c2, 0xf66e_a988_034f_ed35,
        ]
        let v128: [UInt128] = [
            0x6c62_272e_07bb_0142_62b8_2175_6295_c58d,
            0xd228_cb69_101a_8caf_7891_2b70_4e4a_141e,
            0x7896_bfea_9c3c_64bf_6dc5_8353_d2c2_93aa,
            0x8d7b_6373_5703_b298_410a_7aab_3593_2c4d,
        ]
        for index in vectors.indices {
            #expect(IETF.RFC.`9923`.`FNV-1`<UInt32>.hash(vectors[index]) == v32[index])
            #expect(IETF.RFC.`9923`.`FNV-1`<UInt64>.hash(vectors[index]) == v64[index])
            #expect(IETF.RFC.`9923`.`FNV-1`<UInt128>.hash(vectors[index]) == v128[index])
        }
    }
}

extension `IETF.RFC.9923 Tests`.`RFC 9923 Tests`.`Continuation` {
    /// Every split of `bytes` into two pieces gives the one-piece hash, both by continuing
    /// the same value and by starting a new hash from the first piece's value (RFC 9923 §4).
    func check<Value: IETF.RFC.`9923`.Size>(_: Value.Type, _ bytes: [UInt8]) {
        let whole1a = IETF.RFC.`9923`.`FNV-1a`<Value>.hash(bytes)
        let whole1 = IETF.RFC.`9923`.`FNV-1`<Value>.hash(bytes)
        (0...bytes.count).forEach { split in
            let head = bytes[..<split]
            let tail = bytes[split...]

            var running1a = IETF.RFC.`9923`.`FNV-1a`<Value>()
            running1a.update(with: head)
            running1a.update(with: tail)
            #expect(running1a.value == whole1a)

            var restarted1a = IETF.RFC.`9923`.`FNV-1a`<Value>(
                basis: IETF.RFC.`9923`.`FNV-1a`<Value>.hash(head)
            )
            restarted1a.update(with: tail)
            #expect(restarted1a.value == whole1a)

            var running1 = IETF.RFC.`9923`.`FNV-1`<Value>()
            running1.update(with: head)
            running1.update(with: tail)
            #expect(running1.value == whole1)

            var restarted1 = IETF.RFC.`9923`.`FNV-1`<Value>(
                basis: IETF.RFC.`9923`.`FNV-1`<Value>.hash(head)
            )
            restarted1.update(with: tail)
            #expect(restarted1.value == whole1)
        }
    }

    @Test(arguments: vectors + terminated + [basisString])
    func `Two pieces hash as one`(bytes: [UInt8]) {
        check(UInt32.self, bytes)
        check(UInt64.self, bytes)
        check(UInt128.self, bytes)
    }

    @Test
    func `Single octets hash as a sequence`() {
        var single = IETF.RFC.`9923`.`FNV-1a`<UInt64>()
        for byte in basisString {
            single.update(with: byte)
        }
        #expect(single.value == IETF.RFC.`9923`.`FNV-1a`<UInt64>.hash(basisString))
    }

    @Test
    func `No octets leave the offset basis`() {
        #expect(IETF.RFC.`9923`.`FNV-1a`<UInt64>().value == 0xcbf2_9ce4_8422_2325)
        #expect(IETF.RFC.`9923`.`FNV-1`<UInt64>().value == 0xcbf2_9ce4_8422_2325)
    }
}

extension `IETF.RFC.9923 Tests`.`RFC 9923 Tests`.`Constants` {
    // RFC 9923 §5, Table 1 (as expressions) and Table 2.
    @Test
    func `Constants match the RFC tables`() {
        #expect(UInt32.fnv.prime == (UInt32(1) << 24) + (UInt32(1) << 8) + 0x93)
        #expect(UInt32.fnv.prime == 16_777_619)
        #expect(UInt32.fnv.offsetBasis == 2_166_136_261)

        #expect(UInt64.fnv.prime == (UInt64(1) << 40) + (UInt64(1) << 8) + 0xB3)
        #expect(UInt64.fnv.prime == 1_099_511_628_211)
        #expect(UInt64.fnv.offsetBasis == 14_695_981_039_346_656_037)

        #expect(UInt128.fnv.prime == (UInt128(1) << 88) + (UInt128(1) << 8) + 0x3B)
        #expect(UInt128.fnv.prime == 309_485_009_821_345_068_724_781_371)
        #expect(UInt128.fnv.offsetBasis == 144_066_263_297_769_815_596_495_629_667_062_367_629)
    }
}
