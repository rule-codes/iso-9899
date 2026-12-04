public import ISO_9899_String_Shims

extension ISO.`9899`.String {

    public enum Copy {}
}

extension ISO.`9899`.String.Copy {

    @inline(always)
    @discardableResult
    public static func copy(
        to destination: UnsafeMutablePointer<ISO.`9899`.String.Char>,
        from source: UnsafePointer<ISO.`9899`.String.Char>
    ) -> UnsafeMutablePointer<ISO.`9899`.String.Char> {
        unsafe iso9899_strcpy(destination, source)
    }

    @inline(always)
    @discardableResult
    public static func copy(
        to destination: UnsafeMutablePointer<ISO.`9899`.String.Char>,
        from source: UnsafePointer<ISO.`9899`.String.Char>,
        count: Cardinal
    ) -> UnsafeMutablePointer<ISO.`9899`.String.Char> {
        unsafe iso9899_strncpy(destination, source, Int(bitPattern: count))
    }
}

extension ISO.`9899`.String.Copy {

    @available(*, deprecated, message: "rewrite: copy(to: $0, from: $1, count: Cardinal(UInt($2)))")
    @_disfavoredOverload
    @inline(always)
    @discardableResult
    public static func copy<Integer: BinaryInteger>(
        to destination: UnsafeMutablePointer<ISO.`9899`.String.Char>,
        from source: UnsafePointer<ISO.`9899`.String.Char>,
        count: Integer
    ) -> UnsafeMutablePointer<ISO.`9899`.String.Char> {
        precondition(count >= 0, "count must be non-negative")
        return unsafe copy(to: destination, from: source, count: Cardinal(UInt(count)))
    }
}
