extension ISO.`9899`.Errno {

    public enum Require {}
}

extension ISO.`9899`.Errno.Require {

    @inline(always)
    @unsafe public static func pointer<T>(
        _ operation: () -> UnsafeMutablePointer<T>?
    ) throws(ISO.`9899`.Errno.Require.Error) -> UnsafeMutablePointer<T> {
        ISO.`9899`.Errno.clear()
        guard let result = unsafe operation() else {
            throw Error.current
        }
        return unsafe result
    }

    @inline(always)
    @unsafe public static func rawPointer(
        _ operation: () -> UnsafeMutableRawPointer?
    ) throws(ISO.`9899`.Errno.Require.Error) -> UnsafeMutableRawPointer {
        ISO.`9899`.Errno.clear()
        guard let result = unsafe operation() else {
            throw Error.current
        }
        return unsafe result
    }

    @inline(always)
    public static func int(
        _ operation: () -> Int32
    ) throws(ISO.`9899`.Errno.Require.Error) -> Int32 {
        ISO.`9899`.Errno.clear()
        let result = operation()
        guard result != -1 else {
            throw Error.current
        }
        return result
    }

    @inline(always)
    public static func nonZero(
        _ operation: () -> Int32
    ) throws(ISO.`9899`.Errno.Require.Error) -> Int32 {
        ISO.`9899`.Errno.clear()
        let result = operation()
        guard result != 0 else {
            throw Error.current
        }
        return result
    }
}
