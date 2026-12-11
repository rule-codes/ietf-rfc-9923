public import IETF_RFC_9923

extension IETF.RFC.`9923` {
    @frozen
    public enum Laws {}
}

extension IETF.RFC.`9923`.Laws {
    @inlinable
    public static func offset<Value: IETF.RFC.`9923`.Size>(_: Value.Type) -> Bool {
        let empty: [UInt8] = []
        return IETF.RFC.`9923`.`FNV-1`<Value>().value == Value.fnv.offsetBasis
            && IETF.RFC.`9923`.`FNV-1a`<Value>().value == Value.fnv.offsetBasis
            && IETF.RFC.`9923`.`FNV-1`<Value>.hash(empty) == Value.fnv.offsetBasis
            && IETF.RFC.`9923`.`FNV-1a`<Value>.hash(empty) == Value.fnv.offsetBasis
            && Value.fnv.prime & 1 == 1
    }

    @inlinable
    public static func continuation<Value: IETF.RFC.`9923`.Size>(
        _: Value.Type,
        _ head: [UInt8],
        then tail: [UInt8]
    ) -> Bool {
        let bytes = head + tail

        var running1a = IETF.RFC.`9923`.`FNV-1a`<Value>()
        running1a.update(with: head)
        running1a.update(with: tail)
        var restarted1a = IETF.RFC.`9923`.`FNV-1a`<Value>(basis: IETF.RFC.`9923`.`FNV-1a`<Value>.hash(head))
        restarted1a.update(with: tail)

        var running1 = IETF.RFC.`9923`.`FNV-1`<Value>()
        running1.update(with: head)
        running1.update(with: tail)
        var restarted1 = IETF.RFC.`9923`.`FNV-1`<Value>(basis: IETF.RFC.`9923`.`FNV-1`<Value>.hash(head))
        restarted1.update(with: tail)

        let whole1a = IETF.RFC.`9923`.`FNV-1a`<Value>.hash(bytes)
        let whole1 = IETF.RFC.`9923`.`FNV-1`<Value>.hash(bytes)
        return running1a.value == whole1a && restarted1a.value == whole1a
            && running1.value == whole1 && restarted1.value == whole1
    }
}
