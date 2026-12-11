public import ISO_9899_String_Shims

extension ISO.`9899`.String {

    @frozen public enum Search {}
}

extension ISO.`9899`.String.Search {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func character(
        in string: UnsafePointer<ISO.`9899`.String.Char>,
        byte: ISO.`9899`.String.Char
    ) -> UnsafePointer<ISO.`9899`.String.Char>? {
        unsafe iso9899_strchr_const(string, Int32(byte))
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func character(
        in string: UnsafeMutablePointer<ISO.`9899`.String.Char>,
        byte: ISO.`9899`.String.Char
    ) -> UnsafeMutablePointer<ISO.`9899`.String.Char>? {
        unsafe iso9899_strchr(string, Int32(byte))
    }
}

extension ISO.`9899`.String.Search {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func lastCharacter(
        in string: UnsafePointer<ISO.`9899`.String.Char>,
        byte: ISO.`9899`.String.Char
    ) -> UnsafePointer<ISO.`9899`.String.Char>? {
        unsafe iso9899_strrchr_const(string, Int32(byte))
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func lastCharacter(
        in string: UnsafeMutablePointer<ISO.`9899`.String.Char>,
        byte: ISO.`9899`.String.Char
    ) -> UnsafeMutablePointer<ISO.`9899`.String.Char>? {
        unsafe iso9899_strrchr(string, Int32(byte))
    }
}

extension ISO.`9899`.String.Search {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func substring(
        in haystack: UnsafePointer<ISO.`9899`.String.Char>,
        find needle: UnsafePointer<ISO.`9899`.String.Char>
    ) -> UnsafePointer<ISO.`9899`.String.Char>? {
        unsafe iso9899_strstr_const(haystack, needle)
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func substring(
        in haystack: UnsafeMutablePointer<ISO.`9899`.String.Char>,
        find needle: UnsafePointer<ISO.`9899`.String.Char>
    ) -> UnsafeMutablePointer<ISO.`9899`.String.Char>? {
        unsafe iso9899_strstr(haystack, needle)
    }
}

extension ISO.`9899`.String.Search {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func anyCharacter(
        in string: UnsafePointer<ISO.`9899`.String.Char>,
        from accept: UnsafePointer<ISO.`9899`.String.Char>
    ) -> UnsafePointer<ISO.`9899`.String.Char>? {
        unsafe iso9899_strpbrk_const(string, accept)
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func anyCharacter(
        in string: UnsafeMutablePointer<ISO.`9899`.String.Char>,
        from accept: UnsafePointer<ISO.`9899`.String.Char>
    ) -> UnsafeMutablePointer<ISO.`9899`.String.Char>? {
        unsafe iso9899_strpbrk(string, accept)
    }
}

extension ISO.`9899`.String.Search {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func span(
        in string: UnsafePointer<ISO.`9899`.String.Char>,
        accept: UnsafePointer<ISO.`9899`.String.Char>
    ) -> Cardinal {
        Cardinal(UInt(bitPattern: unsafe iso9899_strspn(string, accept)))
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func complementSpan(
        in string: UnsafePointer<ISO.`9899`.String.Char>,
        reject: UnsafePointer<ISO.`9899`.String.Char>
    ) -> Cardinal {
        Cardinal(UInt(bitPattern: unsafe iso9899_strcspn(string, reject)))
    }
}

extension ISO.`9899`.String.Search {

    @available(*, deprecated, message: "span(in:accept:) returns a Cardinal; where an Int is needed, convert it with Int(bitPattern:)")
    @_disfavoredOverload
    @inline(always)
    public static func span(
        in string: UnsafePointer<ISO.`9899`.String.Char>,
        accept: UnsafePointer<ISO.`9899`.String.Char>
    ) -> Int {
        unsafe iso9899_strspn(string, accept)
    }

    @available(
        *,
        deprecated,
        message: "complementSpan(in:reject:) returns a Cardinal; where an Int is needed, convert it with Int(bitPattern:)"
    )
    @_disfavoredOverload
    @inline(always)
    public static func complementSpan(
        in string: UnsafePointer<ISO.`9899`.String.Char>,
        reject: UnsafePointer<ISO.`9899`.String.Char>
    ) -> Int {
        unsafe iso9899_strcspn(string, reject)
    }
}
