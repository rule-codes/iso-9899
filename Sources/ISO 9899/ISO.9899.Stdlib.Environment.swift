public import ISO_9899_Stdlib_Shims

extension ISO.`9899`.Stdlib {

    public enum Environment {}
}

extension ISO.`9899`.Stdlib.Environment {

    @inline(always)
    @unsafe public static func get(
        _ name: UnsafePointer<CChar>
    ) -> UnsafePointer<CChar>? {
        unsafe iso9899_getenv(name).map { unsafe UnsafePointer($0) }
    }
}
