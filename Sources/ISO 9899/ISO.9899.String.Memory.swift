public import ISO_9899_String_Shims

extension ISO.`9899`.String {

    public enum Memory {}
}

extension ISO.`9899`.String.Memory {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func copy(
        to destination: UnsafeMutableRawPointer,
        from source: UnsafeRawPointer,
        count: Cardinal
    ) {
        _ = unsafe iso9899_memcpy(destination, source, Int(bitPattern: count))
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func move(
        to destination: UnsafeMutableRawPointer,
        from source: UnsafeRawPointer,
        count: Cardinal
    ) {
        _ = unsafe iso9899_memmove(destination, source, Int(bitPattern: count))
    }
}

extension ISO.`9899`.String.Memory {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func compare(
        _ lhs: UnsafeRawPointer,
        _ rhs: UnsafeRawPointer,
        count: Cardinal
    ) -> ISO.`9899`.String.Order {
        unsafe ISO.`9899`.String.Order(cResult: iso9899_memcmp(lhs, rhs, Int(bitPattern: count)))
    }
}

extension ISO.`9899`.String.Memory {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func find(
        in buffer: UnsafeRawPointer,
        byte: UInt8,
        count: Cardinal
    ) -> UnsafeRawPointer? {
        unsafe iso9899_memchr_const(buffer, Int32(byte), Int(bitPattern: count))
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func find(
        in buffer: UnsafeMutableRawPointer,
        byte: UInt8,
        count: Cardinal
    ) -> UnsafeMutableRawPointer? {
        unsafe iso9899_memchr(buffer, Int32(byte), Int(bitPattern: count))
    }
}

extension ISO.`9899`.String.Memory {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func fill(
        _ destination: UnsafeMutableRawPointer,
        with byte: UInt8,
        count: Cardinal
    ) {
        _ = unsafe iso9899_memset(destination, Int32(byte), Int(bitPattern: count))
    }
}
