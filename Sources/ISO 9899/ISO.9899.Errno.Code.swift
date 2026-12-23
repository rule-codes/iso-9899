internal import ISO_9899_Errno_Shims

extension ISO.`9899`.Errno {

    @frozen public struct Code: RawRepresentable, Equatable, Hashable, Swift::Error {
        public let rawValue: Int32

        @inline(always)
        public init(rawValue: Int32) {
            self.rawValue = rawValue
        }
    }
}

extension ISO.`9899`.Errno.Code {

    @usableFromInline
    internal func assign() {
        iso9899_set_errno(self.rawValue)
    }
}

extension ISO.`9899`.Errno.Code {

    public static let success = Self(rawValue: 0)

    public static let dom = Self(rawValue: iso9899_EDOM())

    public static let ilseq = Self(rawValue: iso9899_EILSEQ())

    public static let range = Self(rawValue: iso9899_ERANGE())
}
