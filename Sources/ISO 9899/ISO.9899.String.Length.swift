public import ISO_9899_String_Shims

extension ISO.`9899`.String {

    public enum Length {}
}

extension ISO.`9899`.String.Length {

    @inline(always)
    @unsafe public static func strlen(_ string: UnsafePointer<ISO.`9899`.String.Char>) -> Cardinal {
        Cardinal(UInt(bitPattern: unsafe iso9899_strlen(string)))
    }
}
