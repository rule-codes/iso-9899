public import ISO_9899_Stdlib_Shims

extension ISO.`9899`.Stdlib {

    @frozen public enum Conversion {}
}

extension ISO.`9899`.Stdlib.Conversion {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func toDouble(_ string: UnsafePointer<CChar>) -> Double {
        unsafe iso9899_atof(string)
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func toInt(_ string: UnsafePointer<CChar>) -> Int32 {
        unsafe iso9899_atoi(string)
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func toLong(_ string: UnsafePointer<CChar>) -> CLong {
        CLong(unsafe iso9899_atol(string))
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func toLongLong(_ string: UnsafePointer<CChar>) -> Int64 {
        unsafe iso9899_atoll(string)
    }
}

extension ISO.`9899`.Stdlib.Conversion {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func parseDouble(
        _ string: UnsafePointer<CChar>
    ) -> (value: Double, end: UnsafeMutablePointer<CChar>?) {
        var end: UnsafeMutablePointer<CChar>?
        let value = unsafe iso9899_strtod(string, &end)
        return unsafe (value, end)
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func parseFloat(
        _ string: UnsafePointer<CChar>
    ) -> (value: Float, end: UnsafeMutablePointer<CChar>?) {
        var end: UnsafeMutablePointer<CChar>?
        let value = unsafe iso9899_strtof(string, &end)
        return unsafe (value, end)
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func parseLong(
        _ string: UnsafePointer<CChar>,
        base: Int32 = 10
    ) -> (value: Int, end: UnsafeMutablePointer<CChar>?) {
        var end: UnsafeMutablePointer<CChar>?

        let value = unsafe iso9899_strtol(string, &end, base)
        return unsafe (value, end)
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func parseLongLong(
        _ string: UnsafePointer<CChar>,
        base: Int32 = 10
    ) -> (value: Int64, end: UnsafeMutablePointer<CChar>?) {
        var end: UnsafeMutablePointer<CChar>?
        let value = unsafe iso9899_strtoll(string, &end, base)
        return unsafe (value, end)
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func parseUnsignedLong(
        _ string: UnsafePointer<CChar>,
        base: Int32 = 10
    ) -> (value: UInt, end: UnsafeMutablePointer<CChar>?) {
        var end: UnsafeMutablePointer<CChar>?

        let value = unsafe iso9899_strtoul(string, &end, base)
        return unsafe (value, end)
    }

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func parseUnsignedLongLong(
        _ string: UnsafePointer<CChar>,
        base: Int32 = 10
    ) -> (value: UInt64, end: UnsafeMutablePointer<CChar>?) {
        var end: UnsafeMutablePointer<CChar>?
        let value = unsafe iso9899_strtoull(string, &end, base)
        return unsafe (value, end)
    }
}
