public import ISO_9899_Errno_Shims

extension ISO.`9899` {

    @frozen public enum Errno {}
}

extension ISO.`9899`.Errno {

    @inline(always)
    public static var current: Code {
        Code(rawValue: iso9899_get_errno())
    }

    @inline(always)
    public static func set(_ code: Code) {
        code.assign()
    }

    @inline(always)
    public static func clear() {
        iso9899_set_errno(0)
    }

    @inline(always)
    public static func capture<T>(_ operation: () -> T) -> (result: T, error: Code) {
        clear()
        let result = operation()
        return (result, current)
    }
}
