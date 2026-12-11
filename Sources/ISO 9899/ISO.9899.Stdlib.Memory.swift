public import ISO_9899_Stdlib_Shims

extension ISO.`9899`.Stdlib {

    @frozen public enum Memory {}
}

extension ISO.`9899`.Stdlib.Memory {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func allocate(
        count: Cardinal
    ) throws(ISO.`9899`.Errno.Require.Error) -> UnsafeMutableRawPointer {
        try unsafe ISO.`9899`.Errno.Require.rawPointer {
            unsafe iso9899_malloc(Int(bitPattern: count))
        }
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func allocateZeroed(
        count: Cardinal,
        size: Cardinal
    ) throws(ISO.`9899`.Errno.Require.Error) -> UnsafeMutableRawPointer {
        try unsafe ISO.`9899`.Errno.Require.rawPointer {
            unsafe iso9899_calloc(Int(bitPattern: count), Int(bitPattern: size))
        }
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func reallocate(
        _ pointer: UnsafeMutableRawPointer?,
        count: Cardinal
    ) throws(ISO.`9899`.Errno.Require.Error) -> UnsafeMutableRawPointer {
        try unsafe ISO.`9899`.Errno.Require.rawPointer {
            unsafe iso9899_realloc(pointer, Int(bitPattern: count))
        }
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func allocateAligned(
        alignment: Cardinal,
        size: Cardinal
    ) throws(ISO.`9899`.Errno.Require.Error) -> UnsafeMutableRawPointer {
        try unsafe ISO.`9899`.Errno.Require.rawPointer {
            unsafe iso9899_aligned_alloc(Int(bitPattern: alignment), Int(bitPattern: size))
        }
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func deallocate(_ pointer: UnsafeMutableRawPointer?) {
        unsafe iso9899_free(pointer)
    }
}

extension ISO.`9899`.Stdlib.Memory {

    @available(*, deprecated, message: "rewrite: allocate(count: Cardinal(UInt(truncatingIfNeeded: $0)))")
    @_disfavoredOverload
    @inline(always)
    public static func allocate<Integer: BinaryInteger>(
        count: Integer
    ) throws(ISO.`9899`.Errno.Require.Error) -> UnsafeMutableRawPointer {
        try unsafe allocate(count: Cardinal(UInt(truncatingIfNeeded: count)))
    }

    @available(
        *,
        deprecated,
        message: "rewrite: allocateZeroed(count: Cardinal(UInt(truncatingIfNeeded: $0)), size: Cardinal(UInt(truncatingIfNeeded: $1)))"
    )
    @_disfavoredOverload
    @inline(always)
    public static func allocateZeroed<Integer: BinaryInteger>(
        count: Integer,
        size: Integer
    ) throws(ISO.`9899`.Errno.Require.Error) -> UnsafeMutableRawPointer {
        try unsafe allocateZeroed(count: Cardinal(UInt(truncatingIfNeeded: count)), size: Cardinal(UInt(truncatingIfNeeded: size)))
    }

    @available(*, deprecated, message: "rewrite: reallocate($0, count: Cardinal(UInt(truncatingIfNeeded: $1)))")
    @_disfavoredOverload
    @inline(always)
    public static func reallocate<Integer: BinaryInteger>(
        _ pointer: UnsafeMutableRawPointer?,
        count: Integer
    ) throws(ISO.`9899`.Errno.Require.Error) -> UnsafeMutableRawPointer {
        try unsafe reallocate(pointer, count: Cardinal(UInt(truncatingIfNeeded: count)))
    }

    @available(
        *,
        deprecated,
        message: "rewrite: allocateAligned(alignment: Cardinal(UInt(truncatingIfNeeded: $0)), size: Cardinal(UInt(truncatingIfNeeded: $1)))"
    )
    @_disfavoredOverload
    @inline(always)
    public static func allocateAligned<Integer: BinaryInteger>(
        alignment: Integer,
        size: Integer
    ) throws(ISO.`9899`.Errno.Require.Error) -> UnsafeMutableRawPointer {
        try unsafe allocateAligned(alignment: Cardinal(UInt(truncatingIfNeeded: alignment)), size: Cardinal(UInt(truncatingIfNeeded: size)))
    }
}
