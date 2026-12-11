public import ISO_9899_Stdlib_Shims

extension ISO.`9899`.Stdlib {

    @frozen public enum Random {}
}

extension ISO.`9899`.Stdlib.Random {

    @inline(always)
    public static func seed(_ seed: UInt32) {
        iso9899_srand(seed)
    }

    @inline(always)
    public static func next() -> Int32 {
        iso9899_rand()
    }
}
