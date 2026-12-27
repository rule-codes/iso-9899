import Testing

@testable import ISO_9899

#if !os(Windows)
    import String
#endif

enum `ISO.9899.String Tests` {}

extension `ISO.9899.String Tests` {
    @Suite
    struct `ISO.9899.String - Ownership` {

        @Test
        func `allocated buffer is adopted and handed back by take`() {
            let buffer = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: 4)
            unsafe buffer.initialize(from: [0x61, 0x62, 0x63, 0x00], count: 4)
            let string = unsafe ISO.`9899`.String(allocated: buffer, count: 3)
            #expect(string.count == 3)
            let taken = unsafe string.take()
            #expect(unsafe taken.pointer == buffer)
            #expect(unsafe taken.count == 3)
            unsafe taken.pointer.deallocate()
        }

        @Test
        func `allocated buffer is freed by the string`() {
            let buffer = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: 2)
            unsafe buffer.initialize(from: [0x7A, 0x00], count: 2)
            let string = unsafe ISO.`9899`.String(allocated: buffer, count: 1)
            #expect(string.count == 1)
        }

        @Test
        func `copying a pointer owns an equal terminated copy`() {
            let source: [ISO.`9899`.String.Char] = [0x68, 0x69, 0x00]
            let original = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: 3)
            defer { unsafe original.deallocate() }
            unsafe original.initialize(from: source, count: 3)
            let string = unsafe ISO.`9899`.String(copying: UnsafePointer(original))
            #expect(unsafe !string.withUnsafePointer { pointer in unsafe pointer == UnsafePointer(original) })
            #expect(string.count == 2)
            let bytes = unsafe string.withUnsafePointer { pointer in
                unsafe [pointer[0], pointer[1], pointer[2]]
            }
            #expect(bytes == source)
        }

        @Test
        func `copying a view keeps the bytes after a zero in it`() {
            let source: [ISO.`9899`.String.Char] = [0x61, 0x00, 0x62, 0x00]
            let original = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: 4)
            defer { unsafe original.deallocate() }
            unsafe original.initialize(from: source, count: 4)
            let view = unsafe ISO.`9899`.String.Borrowed(UnsafePointer(original), count: 3)
            let string = ISO.`9899`.String(copying: view)
            #expect(string.count == 3)
            let bytes = unsafe string.withUnsafePointer { pointer in
                unsafe [pointer[0], pointer[1], pointer[2], pointer[3]]
            }
            #expect(bytes == source)
        }

        @Test
        func `a string stays terminated after its bytes are written`() {
            let buffer = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: 2)
            unsafe buffer.initialize(from: [0x61, 0x00], count: 2)
            var string = unsafe ISO.`9899`.String(allocated: buffer, count: 1)
            unsafe string.withUnsafeMutablePointer { pointer in
                unsafe pointer[0] = 0x62
                unsafe pointer[1] = 0x63
            }
            #expect(string.view.count == 1)
            let bytes = unsafe string.withUnsafePointer { pointer in unsafe [pointer[0], pointer[1]] }
            #expect(bytes == [0x62, 0x00])
        }
    }
}
