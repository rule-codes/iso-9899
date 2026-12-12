#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO_9899
    import Testing

    extension Allocations {
        @Test
        func `String Length strlen`() {
            Self.text { string in
                Self.record("ISO.`9899`.String.Length.strlen(_:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.String.Length.strlen(string) as Cardinal)
                }
            }
        }

        @Test
        func `String Comparison`() {
            Self.text { string in
                let other = UnsafePointer(string)
                Self.record("ISO.`9899`.String.Comparison.equals(_:_:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.String.Comparison.equals(other, "hello world"))
                }
                Self.record("ISO.`9899`.String.Comparison.compare(_:_:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.String.Comparison.compare(other, other))
                }
                Self.record("ISO.`9899`.String.Comparison.compare(_:_:count:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.String.Comparison.compare(other, other, count: Cardinal(5)))
                }
            }
        }

        @Test
        func `String Copy and Concatenation`() {
            Self.text { source in
                var target = [ISO.`9899`.String.Char](repeating: 0, count: 64)
                target.withUnsafeMutableBufferPointer { buffer in
                    guard let destination = buffer.baseAddress else { return }
                    Self.record("ISO.`9899`.String.Copy.copy(to:from:)", expected: 0) {
                        Benchmark.consume(ISO.`9899`.String.Copy.copy(to: destination, from: source))
                    }
                    Self.record("ISO.`9899`.String.Copy.copy(to:from:count:)", expected: 0) {
                        Benchmark.consume(ISO.`9899`.String.Copy.copy(to: destination, from: source, count: Cardinal(12)))
                    }
                    Self.record("ISO.`9899`.String.Concatenation.append(to:from:)", expected: 0) {
                        destination[0] = 0
                        Benchmark.consume(ISO.`9899`.String.Concatenation.append(to: destination, from: source))
                    }
                    Self.record("ISO.`9899`.String.Concatenation.append(to:from:count:)", expected: 0) {
                        destination[0] = 0
                        Benchmark.consume(ISO.`9899`.String.Concatenation.append(to: destination, from: source, count: Cardinal(5)))
                    }
                }
            }
        }

        @Test
        func `String Memory`() {
            Self.text { source in
                var target = [ISO.`9899`.String.Char](repeating: 0, count: 16)
                target.withUnsafeMutableBufferPointer { buffer in
                    guard let base = buffer.baseAddress else { return }
                    let destination = UnsafeMutableRawPointer(base)
                    let raw = UnsafeRawPointer(source)
                    let count = Cardinal(8)
                    Self.record("ISO.`9899`.String.Memory.copy(to:from:count:)", expected: 0) {
                        ISO.`9899`.String.Memory.copy(to: destination, from: raw, count: count)
                    }
                    Self.record("ISO.`9899`.String.Memory.move(to:from:count:)", expected: 0) {
                        ISO.`9899`.String.Memory.move(to: destination, from: raw, count: count)
                    }
                    Self.record("ISO.`9899`.String.Memory.compare(_:_:count:)", expected: 0) {
                        Benchmark.consume(ISO.`9899`.String.Memory.compare(raw, UnsafeRawPointer(destination), count: count))
                    }
                    Self.record("ISO.`9899`.String.Memory.find(in:byte:count:)", expected: 0) {
                        Benchmark.consume(ISO.`9899`.String.Memory.find(in: raw, byte: 0x6F, count: count) != nil)
                        Benchmark.consume(ISO.`9899`.String.Memory.find(in: destination, byte: 0x6F, count: count) != nil)
                    }
                    Self.record("ISO.`9899`.String.Memory.fill(_:with:count:)", expected: 0) {
                        ISO.`9899`.String.Memory.fill(destination, with: 0, count: count)
                    }
                }
            }
        }

        @Test
        func `String Search`() {
            Self.text { string in
                let constant = UnsafePointer(string)
                let accept: [ISO.`9899`.String.Char] = Array("leh".utf8) + [0]
                accept.withUnsafeBufferPointer { buffer in
                    guard let set = buffer.baseAddress else { return }
                    Self.record("ISO.`9899`.String.Search.character(in:byte:)", expected: 0) {
                        Benchmark.consume(ISO.`9899`.String.Search.character(in: constant, byte: 0x6F) != nil)
                        Benchmark.consume(ISO.`9899`.String.Search.character(in: string, byte: 0x6F) != nil)
                    }
                    Self.record("ISO.`9899`.String.Search.lastCharacter(in:byte:)", expected: 0) {
                        Benchmark.consume(ISO.`9899`.String.Search.lastCharacter(in: constant, byte: 0x6F) != nil)
                        Benchmark.consume(ISO.`9899`.String.Search.lastCharacter(in: string, byte: 0x6F) != nil)
                    }
                    Self.record("ISO.`9899`.String.Search.substring(in:find:)", expected: 0) {
                        Benchmark.consume(ISO.`9899`.String.Search.substring(in: constant, find: set) != nil)
                        Benchmark.consume(ISO.`9899`.String.Search.substring(in: string, find: set) != nil)
                    }
                    Self.record("ISO.`9899`.String.Search.anyCharacter(in:from:)", expected: 0) {
                        Benchmark.consume(ISO.`9899`.String.Search.anyCharacter(in: constant, from: set) != nil)
                        Benchmark.consume(ISO.`9899`.String.Search.anyCharacter(in: string, from: set) != nil)
                    }
                    Self.record("ISO.`9899`.String.Search.span(in:accept:)", expected: 0) {
                        Benchmark.consume(ISO.`9899`.String.Search.span(in: constant, accept: set) as Cardinal)
                    }
                    Self.record("ISO.`9899`.String.Search.complementSpan(in:reject:)", expected: 0) {
                        Benchmark.consume(ISO.`9899`.String.Search.complementSpan(in: constant, reject: set) as Cardinal)
                    }
                }
            }
        }
    }

    extension Allocations {
        @Test
        func `String adopted and taken`() {
            Self.text { buffer in
                let count = Cardinal(11)
                Self.record("ISO.`9899`.String.init(allocated:count:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.String(allocated: buffer, count: count).take().count)
                }
                Self.record("ISO.`9899`.String.take()", expected: 0) {
                    Benchmark.consume(ISO.`9899`.String(allocated: buffer, count: count).take().count)
                }
            }
        }

        // CEILING: The owned string keeps its own copy of the characters.
        //   That copy is the one allocation; the string frees it at the end of the call.
        @Test
        func `String init copying`() {
            Self.text { buffer in
                let source = UnsafePointer(buffer)
                Self.record("ISO.`9899`.String.init(copying:)", expected: 1) {
                    Benchmark.consume(ISO.`9899`.String(copying: source).count)
                }
            }
        }

        @Test
        func `String access`() {
            let storage = UnsafeMutablePointer<ISO.`9899`.String.Char>.allocate(capacity: 6)
            storage.initialize(repeating: 0x61, count: 5)
            storage[5] = 0
            var string = ISO.`9899`.String(allocated: storage, count: Cardinal(5))
            Self.record("ISO.`9899`.String.withUnsafePointer(_:)", expected: 0) {
                Benchmark.consume(string.withUnsafePointer { $0.pointee })
            }
            Self.record("ISO.`9899`.String.withUnsafeMutablePointer(_:)", expected: 0) {
                Benchmark.consume(string.withUnsafeMutablePointer { $0.pointee })
            }
            Self.record("ISO.`9899`.String.view", expected: 0) { Benchmark.consume(string.view.count) }
            Self.record("ISO.`9899`.String.span", expected: 0) { Benchmark.consume(string.span.count) }
        }
    }
#endif
