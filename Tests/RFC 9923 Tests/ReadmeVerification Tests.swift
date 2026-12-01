import Testing

@testable import RFC_9923

extension `IETF.RFC.9923 Tests`.`RFC 9923 Tests` {
    @Suite struct `README Verification` {}
}

extension `IETF.RFC.9923 Tests`.`RFC 9923 Tests`.`README Verification` {
    @Test
    func `README example`() {
        let tag = IETF.RFC.`9923`.`FNV-1a`<UInt64>.hash("foobar".utf8)
        #expect(tag == 0x8594_4171_f739_67e8)

        var hasher = IETF.RFC.`9923`.`FNV-1a`<UInt64>()
        hasher.update(with: "foo".utf8)
        hasher.update(with: "bar".utf8)
        #expect(hasher.value == tag)
    }

    @Test
    func `README constants`() {
        #expect(UInt64.fnv.prime == 0x100_0000_01b3)
        #expect(UInt64.fnv.offsetBasis == 0xcbf2_9ce4_8422_2325)
    }
}
