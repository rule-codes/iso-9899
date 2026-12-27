public import ISO_9899_String_Shims

extension ISO.`9899`.String {

    public enum Concatenation {}
}

extension ISO.`9899`.String.Concatenation {

    @inline(always)
    @discardableResult
    @unsafe public static func append(
        to destination: UnsafeMutablePointer<ISO.`9899`.String.Char>,
        from source: UnsafePointer<ISO.`9899`.String.Char>
    ) -> UnsafeMutablePointer<ISO.`9899`.String.Char> {
        _ = unsafe iso9899_strcat(destination, source)
        return unsafe destination
    }

    @inline(always)
    @discardableResult
    @unsafe public static func append(
        to destination: UnsafeMutablePointer<ISO.`9899`.String.Char>,
        from source: UnsafePointer<ISO.`9899`.String.Char>,
        count: Cardinal
    ) -> UnsafeMutablePointer<ISO.`9899`.String.Char> {
        _ = unsafe iso9899_strncat(destination, source, Int(bitPattern: count))
        return unsafe destination
    }
}
