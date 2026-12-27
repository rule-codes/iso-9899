#if String
    public import ISO_9899
    #if !os(Windows)
        public import String
    #endif

    #if os(Windows)
        extension Swift.String {

            @inlinable
            public init(_ view: borrowing ISO.`9899`.String.Borrowed) {
                self = unsafe Swift::String(
                    cString: UnsafeRawPointer(view.pointer).assumingMemoryBound(to: CChar.self)
                )
            }
        }
    #endif

    extension Swift.String {

        @inlinable
        public init(_ owned: consuming ISO.`9899`.String) {
            self = unsafe Swift::String(
                cString: UnsafeRawPointer(owned.view.pointer).assumingMemoryBound(to: CChar.self)
            )
        }
    }

    extension ISO.`9899`.String {

        @inlinable
        public init(_ string: Swift::String) {
            let contentLength = string.utf8.count
            let buffer = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: contentLength + 1)
            let written = unsafe UnsafeMutableBufferPointer(start: buffer, count: contentLength)
            _ = unsafe written.initialize(from: string.utf8)
            unsafe (buffer + contentLength).initialize(to: 0)
            unsafe self.init(allocated: buffer, count: Cardinal(UInt(contentLength)))
        }
    }

    extension Swift.String {

        @inlinable
        public func withISO9899View<R: ~Copyable, E: Swift::Error>(
            _ body: (borrowing ISO.`9899`.String.Borrowed) throws(E) -> R
        ) throws(E) -> R {
            let count = Cardinal(UInt(utf8.count))
            var result: R?
            var failure: E?
            withCString(encodedAs: UTF8.self) { pointer in
                let view = unsafe ISO.`9899`.String.Borrowed(pointer, count: count)
                do throws(E) {
                    result = .some(try body(view))
                } catch {
                    failure = error
                }
            }
            if let failure { throw failure }
            guard let value = result.take() else { preconditionFailure("withCString runs its body once") }
            return value
        }
    }
#endif
