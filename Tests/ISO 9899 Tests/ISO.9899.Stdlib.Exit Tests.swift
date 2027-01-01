import Standard_Library_Extensions_Test_Support
import Testing

@testable import ISO_9899

#if canImport(Darwin)
    import Darwin
#elseif canImport(Glibc)
    import Glibc
#elseif canImport(Musl)
    import Musl
#elseif canImport(ucrt)
    import ucrt
#endif

enum `ISO.9899.Stdlib.Exit Tests` {}

extension `ISO.9899.Stdlib.Exit Tests` {
    @Suite
    struct Test {

        @Test
        func `atexit registers a handler`() {
            #expect(ISO.`9899`.Stdlib.atexit({}) == 0)
        }

        @Test(.hang)
        func `a registered handler runs when the process exits`() async throws {
            let result = await #expect(processExitsWith: .success, observing: [\.standardOutputContent]) {
                _ = ISO.`9899`.Stdlib.atexit {
                    let word: StaticString = "farewell"
                    word.withUTF8Buffer { bytes in
                        unsafe bytes.withMemoryRebound(to: CChar.self) { characters in
                            guard let text = characters.baseAddress else { return }
                            unsafe ISO.`9899`.Stdio.put(text, to: .output)
                        }
                    }
                }
                exit(0)
            }
            let output = try #require(result).standardOutputContent
            #expect(Swift.String(decoding: output, as: UTF8.self).contains("farewell"))
        }
    }
}
