import IETF_RFC_9923_Test_Support
import Testing

@testable import IETF_RFC_9923

enum `IETF.RFC.9923 Tests` {}

extension `IETF.RFC.9923 Tests` {
    @Suite struct `Test Vectors` {}
    @Suite struct `Continuation` {}
    @Suite struct `Constants` {}
}

let vectors: [[UInt8]] = [
    [],
    Array("a".utf8),
    Array("foobar".utf8),
    Array("Hello!".utf8) + [0x01, 0xFF, 0xED],
]

let terminated: [[UInt8]] = vectors.map { $0 + [0x00] }

let basisString = Array(#"chongo <Landon Curt Noll> /\../\"#.utf8)

extension `IETF.RFC.9923 Tests`.`Test Vectors` {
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

    @Test
    func `FNV-0 of the basis string is the offset basis of each size`() {
        #expect(IETF.RFC.`9923`.Laws.fnv0DerivesOffsetBasis(UInt32.self))
        #expect(IETF.RFC.`9923`.Laws.fnv0DerivesOffsetBasis(UInt64.self))
        #expect(IETF.RFC.`9923`.Laws.fnv0DerivesOffsetBasis(UInt128.self))
    }

    @Test(arguments: [UInt8(0x00), 0x01, 0x61, 0x80, 0xFF])
    func `FNV-1a XORs then multiplies and FNV-1 multiplies then XORs, wrapping`(octet: UInt8) {
        for basis in [UInt32.max, 0, 0x811C_9DC5] {
            #expect(IETF.RFC.`9923`.Laws.xorAndMultiply(UInt32.self, from: basis, octet: octet))
        }
        for basis in [UInt64.max, 0, 0xCBF2_9CE4_8422_2325] {
            #expect(IETF.RFC.`9923`.Laws.xorAndMultiply(UInt64.self, from: basis, octet: octet))
        }
        for basis in [UInt128.max, 0, UInt128.fnv.offsetBasis] {
            #expect(IETF.RFC.`9923`.Laws.xorAndMultiply(UInt128.self, from: basis, octet: octet))
        }
    }

    @Test
    func `The value is an integer whose little-endian octets are the stored form`() {
        let value = IETF.RFC.`9923`.`FNV-1a`<UInt32>.hash("a".utf8)
        let octets = withUnsafeBytes(of: value.littleEndian) { unsafe Array($0) }
        #expect(value == 0xe40c_292c)
        #expect(octets == [0x2c, 0x29, 0x0c, 0xe4])
    }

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

extension `IETF.RFC.9923 Tests`.`Continuation` {
    func check<Value: IETF.RFC.`9923`.Size>(_: Value.Type, _ bytes: [UInt8]) {
        for split in 0...bytes.count {
            #expect(IETF.RFC.`9923`.Laws.continuation(Value.self, Array(bytes[..<split]), then: Array(bytes[split...])))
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
        #expect(IETF.RFC.`9923`.Laws.offset(UInt32.self))
        #expect(IETF.RFC.`9923`.Laws.offset(UInt64.self))
        #expect(IETF.RFC.`9923`.Laws.offset(UInt128.self))
        #expect(IETF.RFC.`9923`.`FNV-1a`<UInt64>().value == 0xcbf2_9ce4_8422_2325)
        #expect(IETF.RFC.`9923`.`FNV-1`<UInt64>().value == 0xcbf2_9ce4_8422_2325)
    }
}

extension `IETF.RFC.9923 Tests`.`Constants` {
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
