import Testing

@testable import ISO_9899

enum `ISO.9899.Library Tests` {}

extension `ISO.9899.Library Tests` {
    @Suite struct `Ctype` {
        @Test func `each class holds its members and not the others`() {
            typealias Ctype = ISO.`9899`.Ctype
            let cases: [(@Sendable (Int32) -> Bool, Character, Character)] = [
                (Ctype.isAlphanumeric, "7", "!"),
                (Ctype.isAlpha, "a", "7"),
                (Ctype.isBlank, "\t", "a"),
                (Ctype.isControl, "\n", "a"),
                (Ctype.isDigit, "7", "a"),
                (Ctype.isGraph, "!", " "),
                (Ctype.isLower, "a", "A"),
                (Ctype.isPrint, " ", "\n"),
                (Ctype.isPunctuation, "!", "a"),
                (Ctype.isSpace, " ", "a"),
                (Ctype.isUpper, "A", "a"),
                (Ctype.isHexDigit, "F", "G"),
            ]
            for (belongs, member, other) in cases {
                #expect(belongs(code(member)), "\(member)")
                #expect(!belongs(code(other)), "\(other)")
            }
            #expect(Ctype.toLower(code("A")) == code("a"))
            #expect(Ctype.toUpper(code("a")) == code("A"))
        }

        @Test(arguments: [Int32.min, -129, -1, 256, 100_000, Int32.max])
        func `a value that is no character is in no class and keeps its case`(value: Int32) {
            typealias Ctype = ISO.`9899`.Ctype
            let classes: [@Sendable (Int32) -> Bool] = [
                Ctype.isAlphanumeric, Ctype.isAlpha, Ctype.isBlank, Ctype.isControl, Ctype.isDigit, Ctype.isGraph,
                Ctype.isLower, Ctype.isPrint, Ctype.isPunctuation, Ctype.isSpace, Ctype.isUpper, Ctype.isHexDigit,
            ]
            #expect(classes.allSatisfy { belongs in !belongs(value) })
            #expect(Ctype.toLower(value) == value)
            #expect(Ctype.toUpper(value) == value)
        }
    }

    @Suite struct `Conversion` {
        @Test func `a base that C does not know gives zero`() {
            typealias Conversion = ISO.`9899`.Stdlib.Conversion
            let bytes: [CChar] = [0x31, 0x32, 0]
            bytes.withUnsafeBufferPointer { buffer in
                guard let text = buffer.baseAddress else { return }
                for base: Int32 in [-1, 1, 37] {
                    let long = unsafe Conversion.parseLong(text, base: base)
                    let longLong = unsafe Conversion.parseLongLong(text, base: base)
                    let unsigned = unsafe Conversion.parseUnsignedLong(text, base: base)
                    let unsignedLong = unsafe Conversion.parseUnsignedLongLong(text, base: base)
                    #expect(unsafe long.value == 0 && longLong.value == 0)
                    #expect(unsafe unsigned.value == 0 && unsignedLong.value == 0)
                }
            }
        }

        @Test func `text converts to a number`() {
            typealias Conversion = ISO.`9899`.Stdlib.Conversion
            var bytes: [CChar] = [0x34, 0x32, 0]
            bytes.withUnsafeMutableBufferPointer { buffer in
                let text = unsafe UnsafePointer(buffer.baseAddress!)
                let double = unsafe Conversion.toDouble(text)
                let int = unsafe Conversion.toInt(text)
                let long = unsafe Conversion.toLong(text)
                let longLong = unsafe Conversion.toLongLong(text)
                #expect(double == 42 && int == 42)
                #expect(long == 42 && longLong == 42)
            }
        }

        @Test func `parsing says where the number ends`() {
            typealias Conversion = ISO.`9899`.Stdlib.Conversion
            var bytes: [CChar] = [0x31, 0x32, 0x3B, 0]
            bytes.withUnsafeMutableBufferPointer { buffer in
                let start = buffer.baseAddress!
                let text = unsafe UnsafePointer(start)
                let double = unsafe Conversion.parseDouble(text)
                let float = unsafe Conversion.parseFloat(text)
                let long = unsafe Conversion.parseLong(text)
                let longLong = unsafe Conversion.parseLongLong(text)
                let unsigned = unsafe Conversion.parseUnsignedLong(text)
                let unsignedLong = unsafe Conversion.parseUnsignedLongLong(text)
                let floating = unsafe double.value == 12 && float.value == 12
                let signed = unsafe long.value == 12 && longLong.value == 12
                let unsignedToo = unsafe unsigned.value == 12 && unsignedLong.value == 12
                #expect(floating)
                #expect(signed)
                #expect(unsignedToo)
                let end = unsafe start + 2
                let ends = unsafe [double.end, float.end, long.end, longLong.end, unsigned.end, unsignedLong.end]
                let allAtEnd = unsafe ends.allSatisfy { unsafe $0 == end }
                #expect(allAtEnd)
            }
        }
    }

    @Suite struct `Allocation` {
        @Test func `memory shrunk to nothing is still a block to free`() {
            typealias Memory = ISO.`9899`.Stdlib.Memory
            #expect(throws: Never.self) {
                let pointer = try unsafe Memory.allocate(count: 4)
                unsafe Memory.deallocate(try unsafe Memory.reallocate(pointer, count: 0))
            }
        }

        #if !os(macOS) && !os(iOS) && !os(tvOS) && !os(watchOS) && !os(visionOS)
            @Test func `an alignment that is no power of two throws`() {
                typealias Memory = ISO.`9899`.Stdlib.Memory
                #expect(throws: ISO.`9899`.Errno.Require.Error.self) {
                    _ = try unsafe Memory.allocateAligned(alignment: 3, size: 8)
                }
            }
        #endif

        @Test func `allocated memory holds what is written and survives growing`() throws {
            typealias Memory = ISO.`9899`.Stdlib.Memory
            var pointer = try unsafe Memory.allocate(count: 4)
            unsafe pointer.storeBytes(of: 7, as: UInt8.self)
            unsafe pointer = try unsafe Memory.reallocate(pointer, count: 4_096)
            #expect(unsafe pointer.load(as: UInt8.self) == 7)
            unsafe Memory.deallocate(pointer)
        }

        @Test func `zeroed memory is zero and aligned memory is aligned`() throws {
            typealias Memory = ISO.`9899`.Stdlib.Memory
            let zeroed = try unsafe Memory.allocateZeroed(count: 4, size: 2)
            #expect(unsafe zeroed.load(as: UInt64.self) == 0)
            unsafe Memory.deallocate(zeroed)
            let aligned = try unsafe Memory.allocateAligned(alignment: 64, size: 128)
            #expect(Int(bitPattern: aligned) % 64 == 0)
            unsafe Memory.deallocateAligned(aligned)
        }
    }

    @Suite struct `Utilities` {
        @Test func `the same seed gives the same sequence`() {
            typealias Random = ISO.`9899`.Stdlib.Random
            Random.seed(1)
            let first = [Random.next(), Random.next()]
            Random.seed(1)
            #expect([Random.next(), Random.next()] == first)
            #expect(first[0] != first[1])
        }

        @Test func `an environment variable is read by its name`() {
            #expect(isSet("PATH"))
            #expect(!isSet("ISO_9899_TEST_UNSET"))
        }
    }

    @Suite struct `Errno` {
        @Test func `a code converts to the platform's code and back`() {
            typealias Code = ISO.`9899`.Errno.Code
            let code = Code.range
            #expect(Code(code.platformCode) == code)
            #expect(Code(Error.Code.win32(2)) == nil)
        }

        @Test func `a capture returns the result beside the error it left`() {
            let outcome = ISO.`9899`.Errno.capture {
                ISO.`9899`.Errno.set(.range)
                return 3
            }
            #expect(outcome.result == 3)
            #expect(outcome.error == .range)
        }

        @Test func `an error from before the call is not reported for it`() {
            typealias Errno = ISO.`9899`.Errno
            Errno.set(.range)
            let outcome = Errno.capture { 3 }
            #expect(outcome.error == .success)
            #expect(throws: Errno.Require.Error.unset) {
                Errno.set(.range)
                _ = try unsafe Errno.Require.pointer { () -> UnsafeMutablePointer<UInt8>? in nil }
            }
            #expect(throws: Errno.Require.Error.unset) {
                Errno.set(.range)
                _ = try unsafe Errno.Require.rawPointer { nil }
            }
            #expect(throws: Errno.Require.Error.unset) {
                Errno.set(.range)
                _ = try Errno.Require.int { -1 }
            }
            #expect(throws: Errno.Require.Error.unset) {
                Errno.set(.range)
                _ = try Errno.Require.nonZero { 0 }
            }
        }

        @Test func `a required pointer or non-zero result throws the error that was set`() throws {
            typealias Require = ISO.`9899`.Errno.Require
            let buffer = UnsafeMutablePointer<UInt8>.allocate(capacity: 1)
            defer { unsafe buffer.deallocate() }
            let required = try unsafe Require.pointer { unsafe buffer }
            let same = unsafe required == buffer
            #expect(same)
            #expect(try Require.nonZero { 5 } == 5)
            #expect(throws: Require.Error.code(.range)) {
                _ = try unsafe Require.pointer { () -> UnsafeMutablePointer<UInt8>? in
                    ISO.`9899`.Errno.set(.range)
                    return nil
                }
            }
            #expect(throws: Require.Error.unset) { try Require.nonZero { 0 } }
        }
    }
}

private func isSet(_ name: Swift.String) -> Bool {
    var bytes = Array(name.utf8CString)
    return bytes.withUnsafeMutableBufferPointer { buffer in
        let text = unsafe UnsafePointer(buffer.baseAddress!)
        let value = unsafe ISO.`9899`.Stdlib.Environment.get(text)
        return unsafe value != nil
    }
}

private func code(_ character: Character) -> Int32 {
    Int32(character.asciiValue ?? 0)
}
