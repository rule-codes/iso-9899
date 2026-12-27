public import ISO_9899_String_Shims

extension ISO.`9899`.String {

    public enum Copy {}
}

extension ISO.`9899`.String.Copy {

    @inline(always)
    @discardableResult
    @unsafe public static func copy(
        to destination: UnsafeMutablePointer<ISO.`9899`.String.Char>,
        from source: UnsafePointer<ISO.`9899`.String.Char>
    ) -> UnsafeMutablePointer<ISO.`9899`.String.Char> {
        _ = unsafe iso9899_strcpy(destination, source)
        return unsafe destination
    }

    @inline(always)
    @discardableResult
    @unsafe public static func copy(
        to destination: UnsafeMutablePointer<ISO.`9899`.String.Char>,
        from source: UnsafePointer<ISO.`9899`.String.Char>,
        count: Cardinal
    ) -> UnsafeMutablePointer<ISO.`9899`.String.Char> {
        _ = unsafe iso9899_strncpy(destination, source, Int(bitPattern: count))
        return unsafe destination
    }
}
