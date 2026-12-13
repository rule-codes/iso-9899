public import ISO_9899_String_Shims

extension ISO.`9899`.String {

    public enum Concatenation {}
}

extension ISO.`9899`.String.Concatenation {

    @inline(always)
    @discardableResult
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func append(
        to destination: UnsafeMutablePointer<ISO.`9899`.String.Char>,
        from source: UnsafePointer<ISO.`9899`.String.Char>
    ) -> UnsafeMutablePointer<ISO.`9899`.String.Char> {
        unsafe iso9899_strcat(destination, source)
    }

    @inline(always)
    @discardableResult
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func append(
        to destination: UnsafeMutablePointer<ISO.`9899`.String.Char>,
        from source: UnsafePointer<ISO.`9899`.String.Char>,
        count: Cardinal
    ) -> UnsafeMutablePointer<ISO.`9899`.String.Char> {
        unsafe iso9899_strncat(destination, source, Int(bitPattern: count))
    }
}
