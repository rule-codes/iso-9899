#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO_9899
    import Testing

    extension Allocations {
        static func text(_ body: (UnsafeMutablePointer<ISO.`9899`.String.Char>) -> Void) {
            var bytes: [ISO.`9899`.String.Char] = Array("hello world".utf8) + [0]
            bytes.withUnsafeMutableBufferPointer { buffer in
                guard let base = buffer.baseAddress else { return }
                body(base)
            }
        }

        static func digits(_ body: (UnsafePointer<CChar>) -> Void) {
            let bytes: [CChar] = Array("42.5".utf8CString)
            bytes.withUnsafeBufferPointer { buffer in
                guard let base = buffer.baseAddress else { return }
                body(base)
            }
        }
    }

    extension Allocations {
        @Test
        func `Errno capture`() {
            Self.record("ISO.`9899`.Errno.capture(_:)", expected: 0) {
                Benchmark.consume(ISO.`9899`.Errno.capture { 7 }.result)
            }
        }

        @Test
        func `Errno Code init`() {
            let code = Error.Code.posix(2)
            Self.record("ISO.`9899`.Errno.Code.init(_:)", expected: 0) { Benchmark.consume(ISO.`9899`.Errno.Code(code)) }
        }

        @Test
        func `Errno Code init posix`() {
            let code = Error.Code.posix(2)
            Self.record("ISO.`9899`.Errno.Code.init(posix:)", expected: 0) {
                Benchmark.consume(ISO.`9899`.Errno.Code(posix: code))
            }
        }

        @Test
        func `Errno Require pointer`() {
            var value: Int32 = 3
            withUnsafeMutablePointer(to: &value) { pointer in
                Self.record("ISO.`9899`.Errno.Require.pointer(_:)", expected: 0) {
                    do throws(ISO.`9899`.Errno.Require.Error) {
                        Benchmark.consume(try ISO.`9899`.Errno.Require.pointer { pointer }.pointee)
                    } catch {}
                }
            }
        }

        @Test
        func `Errno Require rawPointer`() {
            var value: Int32 = 3
            withUnsafeMutablePointer(to: &value) { pointer in
                let raw = UnsafeMutableRawPointer(pointer)
                Self.record("ISO.`9899`.Errno.Require.rawPointer(_:)", expected: 0) {
                    do throws(ISO.`9899`.Errno.Require.Error) {
                        Benchmark.consume(try ISO.`9899`.Errno.Require.rawPointer { raw })
                    } catch {}
                }
            }
        }

        @Test
        func `Math nan`() {
            Self.digits { tag in
                Self.record("ISO.`9899`.Math.nan(_:)", expected: 0) { Benchmark.consume(ISO.`9899`.Math.nan(tag)) }
            }
        }

        @Test
        func `Math nanf`() {
            Self.digits { tag in
                Self.record("ISO.`9899`.Math.nanf(_:)", expected: 0) { Benchmark.consume(ISO.`9899`.Math.nanf(tag)) }
            }
        }

        @Test
        func `Math remquo`() {
            let x = 7.5
            let y = 2.0
            let xf: Float = 7.5
            let yf: Float = 2
            var quotient: Int32 = 0
            Self.record("ISO.`9899`.Math.remquo(_:_:_:)", expected: 0) {
                withUnsafeMutablePointer(to: &quotient) { pointer in
                    Benchmark.consume(ISO.`9899`.Math.remquo(x, y, pointer))
                    Benchmark.consume(ISO.`9899`.Math.remquo(xf, yf, pointer))
                }
            }
        }

        @Test
        func `Stdio put`() {
            let empty: [CChar] = [0]
            empty.withUnsafeBufferPointer { buffer in
                guard let base = buffer.baseAddress else { return }
                Self.record("ISO.`9899`.Stdio.put(_:to:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.Stdio.put(base, to: .error))
                }
            }
        }
    }

    extension Allocations {
        @Test
        func `Stdlib Conversion`() {
            Self.digits { string in
                Self.record("ISO.`9899`.Stdlib.Conversion.toDouble(_:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.Stdlib.Conversion.toDouble(string))
                }
                Self.record("ISO.`9899`.Stdlib.Conversion.toInt(_:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.Stdlib.Conversion.toInt(string))
                }
                Self.record("ISO.`9899`.Stdlib.Conversion.toLong(_:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.Stdlib.Conversion.toLong(string))
                }
                Self.record("ISO.`9899`.Stdlib.Conversion.toLongLong(_:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.Stdlib.Conversion.toLongLong(string))
                }
                Self.record("ISO.`9899`.Stdlib.Conversion.parseDouble(_:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.Stdlib.Conversion.parseDouble(string).value)
                }
                Self.record("ISO.`9899`.Stdlib.Conversion.parseFloat(_:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.Stdlib.Conversion.parseFloat(string).value)
                }
                Self.record("ISO.`9899`.Stdlib.Conversion.parseLong(_:base:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.Stdlib.Conversion.parseLong(string, base: 10).value)
                }
                Self.record("ISO.`9899`.Stdlib.Conversion.parseLongLong(_:base:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.Stdlib.Conversion.parseLongLong(string, base: 10).value)
                }
                Self.record("ISO.`9899`.Stdlib.Conversion.parseUnsignedLong(_:base:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.Stdlib.Conversion.parseUnsignedLong(string, base: 10).value)
                }
                Self.record("ISO.`9899`.Stdlib.Conversion.parseUnsignedLongLong(_:base:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.Stdlib.Conversion.parseUnsignedLongLong(string, base: 10).value)
                }
            }
        }

        @Test
        func `Stdlib Environment get`() {
            let name: [CChar] = Array("PATH".utf8CString)
            name.withUnsafeBufferPointer { buffer in
                guard let base = buffer.baseAddress else { return }
                Self.record("ISO.`9899`.Stdlib.Environment.get(_:)", expected: 0) {
                    Benchmark.consume(ISO.`9899`.Stdlib.Environment.get(base) != nil)
                }
            }
        }

        // CEILING: It is the C allocator: each call makes the one allocation it returns.
        @Test
        func `Stdlib Memory allocate`() {
            let count = Cardinal(16)
            Self.record("ISO.`9899`.Stdlib.Memory.allocate(count:)", expected: 1) {
                do throws(ISO.`9899`.Errno.Require.Error) {
                    ISO.`9899`.Stdlib.Memory.deallocate(try ISO.`9899`.Stdlib.Memory.allocate(count: count))
                } catch {}
            }
        }

        // CEILING: It is the C allocator: each call makes the one allocation it returns.
        @Test
        func `Stdlib Memory allocateZeroed`() {
            let count = Cardinal(4)
            let size = Cardinal(4)
            Self.record("ISO.`9899`.Stdlib.Memory.allocateZeroed(count:size:)", expected: 1) {
                do throws(ISO.`9899`.Errno.Require.Error) {
                    ISO.`9899`.Stdlib.Memory.deallocate(try ISO.`9899`.Stdlib.Memory.allocateZeroed(count: count, size: size))
                } catch {}
            }
        }

        // CEILING: It is the C allocator: each call makes the one allocation it returns.
        @Test
        func `Stdlib Memory allocateAligned`() {
            let alignment = Cardinal(16)
            let size = Cardinal(32)
            Self.record("ISO.`9899`.Stdlib.Memory.allocateAligned(alignment:size:)", expected: 1) {
                do throws(ISO.`9899`.Errno.Require.Error) {
                    ISO.`9899`.Stdlib.Memory.deallocate(try ISO.`9899`.Stdlib.Memory.allocateAligned(alignment: alignment, size: size))
                } catch {}
            }
        }

        // CEILING: It is the C allocator: from no memory, realloc makes the one allocation it returns.
        @Test
        func `Stdlib Memory reallocate`() {
            let count = Cardinal(16)
            Self.record("ISO.`9899`.Stdlib.Memory.reallocate(_:count:)", expected: 1) {
                do throws(ISO.`9899`.Errno.Require.Error) {
                    ISO.`9899`.Stdlib.Memory.deallocate(try ISO.`9899`.Stdlib.Memory.reallocate(nil, count: count))
                } catch {}
            }
        }

        @Test
        func `Stdlib Memory deallocate`() {
            Self.record("ISO.`9899`.Stdlib.Memory.deallocate(_:)", expected: 0) { ISO.`9899`.Stdlib.Memory.deallocate(nil) }
        }
    }
#endif
