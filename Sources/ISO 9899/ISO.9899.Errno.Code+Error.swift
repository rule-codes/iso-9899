public import Error

extension ISO.`9899`.Errno.Code {

    @inlinable
    public var platformCode: Error::Error.Code {
        .posix(rawValue)
    }
}

extension ISO.`9899`.Errno.Code {

    @inlinable
    public init?(_ code: Error::Error.Code) {
        guard let posix = code.posix else { return nil }
        self.init(rawValue: posix)
    }
}
