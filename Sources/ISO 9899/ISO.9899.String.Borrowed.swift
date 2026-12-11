public import Ownership

extension ISO.`9899`.String: Ownership.Borrow.`Protocol` {}

#if os(Windows)

    extension ISO.`9899`.String {

        @safe @frozen public struct Borrowed: ~Copyable, ~Escapable {

            // swift-linter:disable:next unsafe pointer in public signature
            // REASON: a borrowed C string is a terminated pointer that a C call takes; span gives the safe form.
            @unsafe public let pointer: UnsafePointer<Char>

            public let count: Int

            @inlinable
            @_lifetime(borrow pointer)
            // swift-linter:disable:next unsafe pointer in public signature
            // REASON: a borrowed C string is a terminated pointer that a C call takes; span gives the safe form.
            public init(_ pointer: UnsafePointer<ISO.`9899`.String.Char>, count: Cardinal) {
                let count = Int(bitPattern: count)
                precondition(
                    unsafe (count >= 0 && pointer[count] == ISO.`9899`.String.terminator),
                    "ISO.9899.String.Borrowed: pointer[count] must be the null terminator"
                )
                unsafe self.pointer = pointer
                self.count = count
            }
        }
    }

    extension ISO.`9899`.String.Borrowed {

        @inlinable
        @_lifetime(borrow pointer)
        // swift-linter:disable:next unsafe pointer in public signature
        // REASON: a borrowed C string is a terminated pointer that a C call takes; span gives the safe form.
        public init(_ pointer: UnsafePointer<ISO.`9899`.String.Char>) {
            #if DEBUG
                unsafe Self.debugValidateTermination(pointer)
            #endif
            let count = unsafe ISO.`9899`.String.Length.strlen(pointer)
            unsafe self.init(pointer, count: count)
        }
    }

    #if DEBUG
        extension ISO.`9899`.String.Borrowed {

            @usableFromInline
            internal static let maxDebugScanLength = 16 * 1024 * 1024

            @usableFromInline
            internal static func debugValidateTermination(
                _ pointer: UnsafePointer<ISO.`9899`.String.Char>
            ) {
                var current = unsafe pointer
                var scanned = 0
                while scanned < maxDebugScanLength {
                    if unsafe (current.pointee == ISO.`9899`.String.terminator) {
                        return
                    }
                    unsafe current = current.successor()
                    scanned += 1
                }
                assertionFailure(
                    "ISO.9899.String.Borrowed: pointer does not appear to be null-terminated within \(maxDebugScanLength) bytes"
                )
            }
        }
    #endif

    extension ISO.`9899`.String.Borrowed {

        @inlinable
        // swift-linter:disable:next unsafe pointer in public signature
        // REASON: a borrowed C string is a terminated pointer that a C call takes; span gives the safe form.
        public borrowing func withUnsafePointer<R: ~Copyable, E: Swift::Error>(
            _ body: (UnsafePointer<ISO.`9899`.String.Char>) throws(E) -> R
        ) throws(E) -> R {
            try unsafe body(pointer)
        }

        @inlinable
        public var length: Int {
            count
        }

        @inlinable
        public var span: Swift::Span<ISO.`9899`.String.Char> {
            @_lifetime(copy self) borrowing get {
                let span = unsafe Span(_unsafeStart: pointer, count: count)
                return unsafe _overrideLifetime(span, copying: self)
            }
        }
    }

    extension ISO.`9899`.String.Borrowed {

        @available(*, deprecated, message: "rewrite: Borrowed.init($0, count: Cardinal(UInt($1)))")
        @_disfavoredOverload
        @inlinable
        @_lifetime(borrow pointer)
        public init<Integer: BinaryInteger>(_ pointer: UnsafePointer<ISO.`9899`.String.Char>, count: Integer) {
            unsafe self.init(pointer, count: Cardinal(UInt(count)))
        }
    }

#else

    public import String

    extension ISO.`9899`.String {

        public typealias Borrowed = String::String.Borrowed
    }

#endif
