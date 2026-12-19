import Testing

@testable import ISO_9899

enum `ISO.9899.Stdlib.Exit Tests` {}

extension `ISO.9899.Stdlib.Exit Tests` {
    @Suite
    struct Test {

        @Test
        func `atexit registers a handler`() {
            #expect(ISO.`9899`.Stdlib.atexit({}) == 0)
        }
    }
}
