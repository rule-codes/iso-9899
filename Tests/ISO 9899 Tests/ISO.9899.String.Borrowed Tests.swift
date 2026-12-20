import Testing

@testable import ISO_9899

#if !os(Windows)
    import String
#endif

enum `ISO.9899.String.Borrowed Tests` {}

extension `ISO.9899.String.Borrowed Tests` {
    @Suite
    struct `ISO.9899.String.Borrowed - Termination` {

        @Test
        func `terminated pointer is borrowed with its count`() {
            let buffer = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: 3)
            defer { unsafe buffer.deallocate() }
            unsafe buffer.initialize(from: [0x61, 0x62, 0x00], count: 3)
            let view = unsafe ISO.`9899`.String.Borrowed(UnsafePointer(buffer), count: Cardinal(2))
            #expect(view.count == 2)
        }

        @Test(.timeLimit(.minutes(1)))
        func `count that misses the terminator traps`() async {
            await #expect(processExitsWith: .failure) {
                let buffer = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: 3)
                unsafe buffer.initialize(from: [0x61, 0x62, 0x00], count: 3)
                let view = unsafe ISO.`9899`.String.Borrowed(UnsafePointer(buffer), count: Cardinal.one)
                _ = view.count
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `allocated buffer that misses the terminator traps`() async {
            await #expect(processExitsWith: .failure) {
                let buffer = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: 3)
                unsafe buffer.initialize(from: [0x61, 0x62, 0x00], count: 3)
                let string = unsafe ISO.`9899`.String(allocated: buffer, count: 1)
                _ = string.count
            }
        }
    }
}
