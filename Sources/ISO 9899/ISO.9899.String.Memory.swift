public import ISO_9899_String_Shims

extension ISO.`9899`.String {

    @frozen public enum Memory {}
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

extension ISO.`9899`.String.Memory {

    @available(*, deprecated, message: "rewrite: copy(to: $0, from: $1, count: Cardinal(UInt(truncatingIfNeeded: $2)))")
    @_disfavoredOverload
    @inline(always)
    public static func copy<Integer: BinaryInteger>(
        to destination: UnsafeMutableRawPointer,
        from source: UnsafeRawPointer,
        count: Integer
    ) {
        unsafe copy(to: destination, from: source, count: Cardinal(UInt(truncatingIfNeeded: count)))
    }

    @available(*, deprecated, message: "rewrite: move(to: $0, from: $1, count: Cardinal(UInt(truncatingIfNeeded: $2)))")
    @_disfavoredOverload
    @inline(always)
    public static func move<Integer: BinaryInteger>(
        to destination: UnsafeMutableRawPointer,
        from source: UnsafeRawPointer,
        count: Integer
    ) {
        unsafe move(to: destination, from: source, count: Cardinal(UInt(truncatingIfNeeded: count)))
    }

    @available(
        *,
        deprecated,
        message: "compare(_:_:count:) takes a Cardinal count and returns an ISO.9899.String.Order"
    )
    @_disfavoredOverload
    @inline(always)
    public static func compare<Integer: BinaryInteger>(
        _ lhs: UnsafeRawPointer,
        _ rhs: UnsafeRawPointer,
        count: Integer
    ) -> Int {
        unsafe Int(iso9899_memcmp(lhs, rhs, Int(truncatingIfNeeded: count)))
    }

    @available(*, deprecated, message: "rewrite: find(in: $0, byte: $1, count: Cardinal(UInt(truncatingIfNeeded: $2)))")
    @_disfavoredOverload
    @inline(always)
    public static func find<Integer: BinaryInteger>(
        in buffer: UnsafeRawPointer,
        byte: UInt8,
        count: Integer
    ) -> UnsafeRawPointer? {
        unsafe find(in: buffer, byte: byte, count: Cardinal(UInt(truncatingIfNeeded: count)))
    }

    @available(*, deprecated, message: "rewrite: find(in: $0, byte: $1, count: Cardinal(UInt(truncatingIfNeeded: $2)))")
    @_disfavoredOverload
    @inline(always)
    public static func find<Integer: BinaryInteger>(
        in buffer: UnsafeMutableRawPointer,
        byte: UInt8,
        count: Integer
    ) -> UnsafeMutableRawPointer? {
        unsafe find(in: buffer, byte: byte, count: Cardinal(UInt(truncatingIfNeeded: count)))
    }

    @available(*, deprecated, message: "rewrite: fill($0, with: $1, count: Cardinal(UInt(truncatingIfNeeded: $2)))")
    @_disfavoredOverload
    @inline(always)
    public static func fill<Integer: BinaryInteger>(
        _ destination: UnsafeMutableRawPointer,
        with byte: UInt8,
        count: Integer
    ) {
        unsafe fill(destination, with: byte, count: Cardinal(UInt(truncatingIfNeeded: count)))
    }
}
