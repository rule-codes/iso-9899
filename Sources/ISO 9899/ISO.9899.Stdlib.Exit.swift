public import ISO_9899_Stdlib_Shims

extension ISO.`9899`.Stdlib {

    @discardableResult
    @inline(always)
    public static func atexit(
        _ function: @convention(c) () -> Void
    ) -> Int32 {
        iso9899_atexit(function)
    }
}
