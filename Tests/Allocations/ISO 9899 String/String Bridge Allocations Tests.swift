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
    }
#endif
