public import ISO_9899_Ctype_Shims

extension ISO.`9899` {

    public enum Ctype {}
}

extension ISO.`9899`.Ctype {

    @inline(always)
    public static func isAlphanumeric(_ c: Int32) -> Bool {
        iso9899_isalnum(character(c)) != 0
    }

    @inline(always)
    public static func isAlpha(_ c: Int32) -> Bool {
        iso9899_isalpha(character(c)) != 0
    }

    @inline(always)
    public static func isBlank(_ c: Int32) -> Bool {
        iso9899_isblank(character(c)) != 0
    }

    @inline(always)
    public static func isControl(_ c: Int32) -> Bool {
        iso9899_iscntrl(character(c)) != 0
    }

    @inline(always)
    public static func isDigit(_ c: Int32) -> Bool {
        iso9899_isdigit(character(c)) != 0
    }

    @inline(always)
    public static func isGraph(_ c: Int32) -> Bool {
        iso9899_isgraph(character(c)) != 0
    }

    @inline(always)
    public static func isLower(_ c: Int32) -> Bool {
        iso9899_islower(character(c)) != 0
    }

    @inline(always)
    public static func isPrint(_ c: Int32) -> Bool {
        iso9899_isprint(character(c)) != 0
    }

    @inline(always)
    public static func isPunctuation(_ c: Int32) -> Bool {
        iso9899_ispunct(character(c)) != 0
    }

    @inline(always)
    public static func isSpace(_ c: Int32) -> Bool {
        iso9899_isspace(character(c)) != 0
    }

    @inline(always)
    public static func isUpper(_ c: Int32) -> Bool {
        iso9899_isupper(character(c)) != 0
    }

    @inline(always)
    public static func isHexDigit(_ c: Int32) -> Bool {
        iso9899_isxdigit(character(c)) != 0
    }
}

extension ISO.`9899`.Ctype {

    @inline(always)
    public static func toLower(_ c: Int32) -> Int32 {
        holds(c) ? iso9899_tolower(c) : c
    }

    @inline(always)
    public static func toUpper(_ c: Int32) -> Int32 {
        holds(c) ? iso9899_toupper(c) : c
    }
}

extension ISO.`9899`.Ctype {

    @inlinable
    internal static func holds(_ c: Int32) -> Bool {
        UInt32(bitPattern: c) <= 0xFF
    }

    @inlinable
    internal static func character(_ c: Int32) -> Int32 {
        holds(c) ? c : -1
    }
}
