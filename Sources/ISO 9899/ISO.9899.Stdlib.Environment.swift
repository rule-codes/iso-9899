public import ISO_9899_Stdlib_Shims

extension ISO.`9899`.Stdlib {

    @frozen public enum Environment {}
}

extension ISO.`9899`.Stdlib.Environment {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func get(
        _ name: UnsafePointer<CChar>
    ) -> UnsafePointer<CChar>? {
        unsafe iso9899_getenv(name).map { unsafe UnsafePointer($0) }
    }
}
