public import ISO_9899_String_Shims

extension ISO.`9899` {

    @frozen @safe public struct String: ~Copyable {

        @usableFromInline
        internal let pointer: UnsafeMutablePointer<Char>

        public let count: Int

        @inlinable
        deinit {
            unsafe pointer.deallocate()
        }
    }
}

extension ISO.`9899`.String {

    @inlinable
    public init(allocated pointer: UnsafeMutablePointer<ISO.`9899`.String.Char>, count: Cardinal) {
        let count = Int(bitPattern: count)
        precondition(
            count >= 0,
            "ISO.9899.String: count must fit in an Int"
        )
        precondition(
            unsafe (pointer[count] == ISO.`9899`.String.terminator),
            "ISO.9899.String: adopted buffer must be null-terminated"
        )
        unsafe (self.pointer = pointer)
        self.count = count
    }

    @inlinable
    public init(copying view: borrowing ISO.`9899`.String.Borrowed) {
        let length = view.count
        let buffer = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: length + 1)
        _ = unsafe iso9899_strcpy(buffer, view.pointer)
        unsafe self.init(allocated: buffer, count: Cardinal(UInt(length)))
    }

    @inlinable
    public init(copying pointer: UnsafePointer<ISO.`9899`.String.Char>) {
        let length = unsafe ISO.`9899`.String.Length.strlen(pointer)
        let buffer = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: Int(bitPattern: length + .one))
        _ = unsafe iso9899_strcpy(buffer, pointer)
        unsafe self.init(allocated: buffer, count: length)
    }
}

extension ISO.`9899`.String {

    @inlinable
    public borrowing func withUnsafePointer<R: ~Copyable, E: Swift::Error>(
        _ body: (UnsafePointer<ISO.`9899`.String.Char>) throws(E) -> R
    ) throws(E) -> R {
        try unsafe body(pointer)
    }

    @inlinable
    public mutating func withUnsafeMutablePointer<R: ~Copyable, E: Swift::Error>(
        _ body: (UnsafeMutablePointer<ISO.`9899`.String.Char>) throws(E) -> R
    ) throws(E) -> R {
        try unsafe body(pointer)
    }

    @inlinable
    public var view: ISO.`9899`.String.Borrowed {
        @_lifetime(borrow self) borrowing get {
            let view = unsafe ISO.`9899`.String.Borrowed(UnsafePointer(pointer), count: Cardinal(UInt(count)))
            return unsafe _overrideLifetime(view, borrowing: self)
        }
    }

    @inlinable
    public var span: Swift::Span<Char> {
        @_lifetime(borrow self) borrowing get {
            let span = unsafe Span(_unsafeStart: UnsafePointer(pointer), count: count)
            return unsafe _overrideLifetime(span, borrowing: self)
        }
    }
}

extension ISO.`9899`.String {

    @inlinable
    public consuming func take() -> (
        pointer: UnsafeMutablePointer<ISO.`9899`.String.Char>, count: Int
    ) {
        let result = unsafe (pointer, count)
        discard self
        return unsafe result
    }
}

extension ISO.`9899`.String {

    @available(*, deprecated, message: "rewrite: String.init(allocated: $0, count: Cardinal(UInt($1)))")
    @_disfavoredOverload
    @inlinable
    public init<Integer: BinaryInteger>(allocated pointer: UnsafeMutablePointer<ISO.`9899`.String.Char>, count: Integer) {
        unsafe self.init(allocated: pointer, count: Cardinal(UInt(count)))
    }
}
