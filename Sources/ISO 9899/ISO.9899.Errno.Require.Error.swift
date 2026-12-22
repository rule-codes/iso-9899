extension ISO.`9899`.Errno.Require {

    @frozen public enum Error: Swift::Error, Equatable, Hashable {
        case code(ISO.`9899`.Errno.Code)
        case unset
    }
}

extension ISO.`9899`.Errno.Require.Error {

    @inline(always)
    public static var current: Self {
        let code = ISO.`9899`.Errno.current
        return code == .success ? .unset : .code(code)
    }
}
