import Testing

@testable import ISO_9899

enum `ISO.9899.String Operations Tests` {}

private typealias Char = ISO.`9899`.String.Char
private typealias Search = ISO.`9899`.String.Search

extension `ISO.9899.String Operations Tests` {
    @Suite struct `Comparison and copying` {
        @Test func `strings order by their bytes`() {
            typealias Comparison = ISO.`9899`.String.Comparison
            unsafe withString("abc") { abc in
                unsafe withString("abd") { abd in
                    #expect(unsafe Comparison.compare(abc, abd) == .less)
                    #expect(unsafe Comparison.compare(abd, abc) == .greater)
                    #expect(unsafe Comparison.compare(abc, abd, count: 2) == .equal)
                }
                #expect(unsafe Comparison.equals(abc, "abc"))
                #expect(unsafe !Comparison.equals(abc, "ab"))
                #expect(unsafe !Comparison.equals(abc, "abcd"))
            }
            #expect(ISO.`9899`.String.Order(cResult: -3) == .less)
            #expect(ISO.`9899`.String.Order(cResult: 3) == .greater)
            #expect(ISO.`9899`.String.Order(cResult: 0) == .equal)
        }

        @Test func `copying and appending build a string in place`() {
            typealias Copy = ISO.`9899`.String.Copy
            typealias Concatenation = ISO.`9899`.String.Concatenation
            unsafe withString("ab") { ab in
                let buffer = UnsafeMutablePointer<Char>.allocate(capacity: 8)
                defer { unsafe buffer.deallocate() }
                unsafe buffer.initialize(repeating: 0, count: 8)
                unsafe Copy.copy(to: buffer, from: ab)
                unsafe Concatenation.append(to: buffer, from: ab)
                unsafe Concatenation.append(to: buffer, from: ab, count: 1)
                #expect(unsafe ISO.`9899`.String.Comparison.equals(UnsafePointer(buffer), "ababa"))
                unsafe Copy.copy(to: buffer, from: ab, count: 1)
                #expect(unsafe buffer[0] == UInt8(ascii: "a") && buffer[1] == UInt8(ascii: "b"))
                #expect(unsafe ISO.`9899`.String.Length.strlen(UnsafePointer(buffer)) == 5)
            }
        }

        @Test func `memory copies, moves, fills, compares and finds bytes`() {
            typealias Memory = ISO.`9899`.String.Memory
            var source: [UInt8] = [1, 2, 3, 4]
            var target: [UInt8] = [0, 0, 0, 0]
            source.withUnsafeMutableBytes { from in
                target.withUnsafeMutableBytes { to in
                    let destination = to.baseAddress!
                    let origin = from.baseAddress!
                    unsafe Memory.copy(to: destination, from: UnsafeRawPointer(origin), count: 4)
                    #expect(unsafe Memory.compare(destination, origin, count: 4) == .equal)
                    unsafe Memory.move(to: destination + 1, from: UnsafeRawPointer(destination), count: 3)
                    #expect(unsafe Array(to) == [1, 1, 2, 3])
                    #expect(unsafe Memory.find(in: destination, byte: 2, count: 4) == destination + 2)
                    let constant = UnsafeRawPointer(destination)
                    #expect(unsafe Memory.find(in: constant, byte: 2, count: 4) == constant + 2)
                    #expect(unsafe Memory.find(in: constant, byte: 9, count: 4) == nil)
                    unsafe Memory.fill(destination, with: 9, count: 2)
                    #expect(unsafe Array(to) == [9, 9, 2, 3])
                }
            }
        }
    }

    @Suite struct `Searching` {
        @Test func `a byte, a set of bytes and a substring are found in a constant string`() {
            unsafe withString("abcabc") { text in
                unsafe check(Search.character(in: text, byte: UInt8(ascii: "b")), text + 1)
                unsafe check(Search.lastCharacter(in: text, byte: UInt8(ascii: "b")), text + 4)
                unsafe withString("cb") { set in
                    unsafe check(Search.anyCharacter(in: text, from: set), text + 1)
                    #expect(unsafe Search.complementSpan(in: text, reject: set) == 1)
                    #expect(unsafe Search.span(in: text, accept: set) == 0)
                }
                unsafe withString("ca") { needle in
                    unsafe check(Search.substring(in: text, find: needle), text + 2)
                }
            }
        }

        @Test func `the same are found in a mutable string`() {
            unsafe withMutableString("abcabc") { text in
                unsafe check(Search.character(in: text, byte: UInt8(ascii: "b")), text + 1)
                unsafe check(Search.lastCharacter(in: text, byte: UInt8(ascii: "b")), text + 4)
                unsafe withString("cb") { set in
                    unsafe check(Search.anyCharacter(in: text, from: set), text + 1)
                }
                unsafe withString("ca") { needle in
                    unsafe check(Search.substring(in: text, find: needle), text + 2)
                }
            }
        }
    }

    @Suite struct `Owned strings` {
        @Test func `an owned string is read and changed through its bytes`() {
            unsafe withString("hi") { source in
                var string = unsafe ISO.`9899`.String(copying: source)
                unsafe string.withUnsafeMutablePointer { pointer in unsafe pointer[0] = UInt8(ascii: "H") }
                let span = string.span
                #expect(span.count == 2)
                #expect(span[0] == UInt8(ascii: "H"))
            }
        }
    }
}

private func withString(_ text: Swift.String, _ body: (UnsafePointer<Char>) -> Void) {
    unsafe withMutableString(text) { pointer in unsafe body(UnsafePointer(pointer)) }
}

private func withMutableString(_ text: Swift.String, _ body: (UnsafeMutablePointer<Char>) -> Void) {
    var bytes = Array(text.utf8) + [0]
    bytes.withUnsafeMutableBufferPointer { buffer in unsafe body(buffer.baseAddress!) }
}

private func check(_ found: UnsafePointer<Char>?, _ expected: UnsafePointer<Char>) {
    let same = unsafe found == expected
    #expect(same)
}
