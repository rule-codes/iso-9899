public import ISO_9899_String_Shims

extension ISO.`9899`.String {

    @frozen public enum Length {}
}

extension ISO.`9899`.String.Length {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func strlen(_ string: UnsafePointer<ISO.`9899`.String.Char>) -> Cardinal {
        Cardinal(UInt(bitPattern: unsafe iso9899_strlen(string)))
    }
}

extension ISO.`9899`.String.Length {

    @available(*, deprecated, message: "strlen(_:) returns a Cardinal; where an Int is needed, convert it with Int(bitPattern:)")
    @_disfavoredOverload
    @inline(always)
    public static func strlen(_ string: UnsafePointer<ISO.`9899`.String.Char>) -> Int {
        unsafe iso9899_strlen(string)
    }
}
