extension ISO.`9899`.String.Comparison {

    @inlinable
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the pointer is the C function's own argument or result; this target binds ISO C, and the layers above give the safe forms.
    public static func equals(
        _ pointer: UnsafePointer<ISO.`9899`.String.Char>,
        _ literal: StaticString
    ) -> Bool {
        literal.withUTF8Buffer { buffer in
            for unsafe (offset, expected) in unsafe buffer.enumerated() {
                let byte = unsafe pointer[offset]
                guard byte != ISO.`9899`.String.terminator, byte == expected else { return false }
            }
            return unsafe pointer[buffer.count] == ISO.`9899`.String.terminator
        }
    }
}
