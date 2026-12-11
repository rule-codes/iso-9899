#if String
    public import ISO_9899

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
            let utf8 = Array(string.utf8) + [0]
            let buffer = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: utf8.count)
            utf8.withUnsafeBufferPointer { src in
                guard let base = src.baseAddress else {
                    preconditionFailure("The UTF-8 array always contains the NUL terminator, so it is non-empty")
                }
                unsafe buffer.update(from: base, count: src.count)
            }
            unsafe self.init(allocated: buffer, count: Cardinal(UInt(contentLength)))
        }
    }

    extension Swift.String {

        @inlinable
        public func withISO9899View<R: ~Copyable, E: Swift::Error>(
            _ body: (borrowing ISO.`9899`.String.Borrowed) throws(E) -> R
        ) throws(E) -> R {
            let utf8Array = Array(self.utf8)
            let count = utf8Array.count
            let buffer = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: count + 1)
            defer { unsafe buffer.deallocate() }
            utf8Array.withUnsafeBufferPointer { src in
                if let base = src.baseAddress {
                    unsafe buffer.update(from: base, count: src.count)
                }
            }
            unsafe buffer[count] = 0
            let view = unsafe ISO.`9899`.String.Borrowed(UnsafePointer(buffer), count: Cardinal(UInt(count)))
            return try body(view)
        }
    }
#endif
