#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO_9899
    import ISO_9899_String
    import Testing

    extension Allocations {
        @Test
        func `A string copied to a C string and viewed as one`() {
            let text = "a string too long for the small form of Swift"
            // CEILING: the one buffer the C string holds.
            Self.record("ISO.`9899`.String.init(_:)", expected: 1) { Benchmark.consume(ISO.`9899`.String(text).count) }
            Self.record("Swift.String.withISO9899View(_:)", expected: 0) {
                Benchmark.consume(text.withISO9899View { view in view.count })
            }
        }

        @Test
        func `A C string taken as a string`() {
            let text = "a string too long for the small form of Swift"
            var next: ISO.`9899`.String? = ISO.`9899`.String(text)
            var last: ISO.`9899`.String? = ISO.`9899`.String(text)
            // CEILING: the one storage the Swift string holds.
            Self.record("Swift.String.init(_: ISO.`9899`.String)", expected: 1) {
                let owned = next.take()
                next = last.take()
                if let owned { Benchmark.consume(Swift.String(owned)) }
            }
        }
    }
#endif
