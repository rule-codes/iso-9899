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

    @inlinable
    public init(posix code: Error::Error.Code) {
        guard let posix = code.posix else {
            preconditionFailure("Expected POSIX error code, got Windows error")
        }
        self.init(rawValue: posix)
    }
}

extension ISO.`9899`.Errno {

    @available(*, deprecated, renamed: "Error.Code")
    public typealias PlatformCode = Error::Error.Code
}
