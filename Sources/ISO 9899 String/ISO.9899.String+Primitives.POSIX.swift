#if String && !os(Windows)

    public import ISO_9899
    import String

    extension ISO.`9899`.String {

        @inlinable
        public init(_ view: borrowing String::String.Borrowed) {
            let count = unsafe String::String.count(of: view.pointer)
            let length = Int(bitPattern: count)
            let buffer = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: length + 1)

            let src = unsafe view.pointer
            unsafe buffer.update(from: src, count: length + 1)

            unsafe self.init(allocated: buffer, count: count)
        }
    }

    extension String::String {

        @inlinable
        public init(_ view: borrowing ISO.`9899`.String.Borrowed) {
            let length = view.length
            let buffer = UnsafeMutablePointer<String::String.Char>.allocate(
                capacity: length + 1
            )

            let src = unsafe view.pointer
            unsafe buffer.update(from: src, count: length + 1)

            unsafe self.init(adopting: buffer, count: Cardinal(UInt(length)))
        }
    }

#endif
