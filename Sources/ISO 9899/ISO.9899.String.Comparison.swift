public import ISO_9899_String_Shims

extension ISO.`9899`.String {

    @frozen public enum Comparison {}
}

extension ISO.`9899`.String.Comparison {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func compare(
        _ lhs: UnsafePointer<ISO.`9899`.String.Char>,
        _ rhs: UnsafePointer<ISO.`9899`.String.Char>
    ) -> ISO.`9899`.String.Order {
        unsafe ISO.`9899`.String.Order(cResult: iso9899_strcmp(lhs, rhs))
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func compare(
        _ lhs: UnsafePointer<ISO.`9899`.String.Char>,
        _ rhs: UnsafePointer<ISO.`9899`.String.Char>,
        count: Cardinal
    ) -> ISO.`9899`.String.Order {
        unsafe ISO.`9899`.String.Order(cResult: iso9899_strncmp(lhs, rhs, Int(bitPattern: count)))
    }
}

extension ISO.`9899`.String.Comparison {

    @available(*, deprecated, message: "rewrite: compare($0, $1, count: Cardinal(UInt($2)))")
    @_disfavoredOverload
    @inline(always)
    public static func compare<Integer: BinaryInteger>(
        _ lhs: UnsafePointer<ISO.`9899`.String.Char>,
        _ rhs: UnsafePointer<ISO.`9899`.String.Char>,
        count: Integer
    ) -> ISO.`9899`.String.Order {
        precondition(count >= 0, "count must be non-negative")
        return unsafe compare(lhs, rhs, count: Cardinal(UInt(count)))
    }
}
