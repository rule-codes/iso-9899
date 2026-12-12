#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO_9899
    import Testing

    extension Allocations {
        @Test
        func `Float C pow`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.pow(_:)", expected: 0) { Benchmark.consume(value.c.pow(other)) }
        }

        @Test
        func `Float C sqrt`() {
            let value: Float = 0.75
            Self.record("Float.C.sqrt", expected: 0) { Benchmark.consume(value.c.sqrt) }
        }

        @Test
        func `Float C sin`() {
            let value: Float = 0.75
            Self.record("Float.C.sin", expected: 0) { Benchmark.consume(value.c.sin) }
        }

        @Test
        func `Float C cos`() {
            let value: Float = 0.75
            Self.record("Float.C.cos", expected: 0) { Benchmark.consume(value.c.cos) }
        }

        @Test
        func `Float C tan`() {
            let value: Float = 0.75
            Self.record("Float.C.tan", expected: 0) { Benchmark.consume(value.c.tan) }
        }

        @Test
        func `Float C asin`() {
            let value: Float = 0.75
            Self.record("Float.C.asin", expected: 0) { Benchmark.consume(value.c.asin) }
        }

        @Test
        func `Float C acos`() {
            let value: Float = 0.75
            Self.record("Float.C.acos", expected: 0) { Benchmark.consume(value.c.acos) }
        }

        @Test
        func `Float C atan`() {
            let value: Float = 0.75
            Self.record("Float.C.atan", expected: 0) { Benchmark.consume(value.c.atan) }
        }

        @Test
        func `Float C atan2`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.atan2(_:)", expected: 0) { Benchmark.consume(value.c.atan2(other)) }
        }

        @Test
        func `Float C exp`() {
            let value: Float = 0.75
            Self.record("Float.C.exp", expected: 0) { Benchmark.consume(value.c.exp) }
        }

        @Test
        func `Float C exp2`() {
            let value: Float = 0.75
            Self.record("Float.C.exp2", expected: 0) { Benchmark.consume(value.c.exp2) }
        }

        @Test
        func `Float C log`() {
            let value: Float = 0.75
            Self.record("Float.C.log", expected: 0) { Benchmark.consume(value.c.log) }
        }

        @Test
        func `Float C log2`() {
            let value: Float = 0.75
            Self.record("Float.C.log2", expected: 0) { Benchmark.consume(value.c.log2) }
        }

        @Test
        func `Float C log10`() {
            let value: Float = 0.75
            Self.record("Float.C.log10", expected: 0) { Benchmark.consume(value.c.log10) }
        }

        @Test
        func `Float C abs`() {
            let value: Float = 0.75
            Self.record("Float.C.abs", expected: 0) { Benchmark.consume(value.c.abs) }
        }

        @Test
        func `Float C hypot`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.hypot(_:)", expected: 0) { Benchmark.consume(value.c.hypot(other)) }
        }

        @Test
        func `Float C cbrt`() {
            let value: Float = 0.75
            Self.record("Float.C.cbrt", expected: 0) { Benchmark.consume(value.c.cbrt) }
        }

        @Test
        func `Float C ceil`() {
            let value: Float = 0.75
            Self.record("Float.C.ceil", expected: 0) { Benchmark.consume(value.c.ceil) }
        }

        @Test
        func `Float C floor`() {
            let value: Float = 0.75
            Self.record("Float.C.floor", expected: 0) { Benchmark.consume(value.c.floor) }
        }

        @Test
        func `Float C round`() {
            let value: Float = 0.75
            Self.record("Float.C.round", expected: 0) { Benchmark.consume(value.c.round) }
        }

        @Test
        func `Float C trunc`() {
            let value: Float = 0.75
            Self.record("Float.C.trunc", expected: 0) { Benchmark.consume(value.c.trunc) }
        }

        @Test
        func `Float C sinh`() {
            let value: Float = 0.75
            Self.record("Float.C.sinh", expected: 0) { Benchmark.consume(value.c.sinh) }
        }

        @Test
        func `Float C cosh`() {
            let value: Float = 0.75
            Self.record("Float.C.cosh", expected: 0) { Benchmark.consume(value.c.cosh) }
        }

        @Test
        func `Float C tanh`() {
            let value: Float = 0.75
            Self.record("Float.C.tanh", expected: 0) { Benchmark.consume(value.c.tanh) }
        }

        @Test
        func `Float C asinh`() {
            let value: Float = 0.75
            Self.record("Float.C.asinh", expected: 0) { Benchmark.consume(value.c.asinh) }
        }

        @Test
        func `Float C acosh`() {
            let value: Float = 0.75
            Self.record("Float.C.acosh", expected: 0) { Benchmark.consume(value.c.acosh) }
        }

        @Test
        func `Float C atanh`() {
            let value: Float = 0.75
            Self.record("Float.C.atanh", expected: 0) { Benchmark.consume(value.c.atanh) }
        }

        @Test
        func `Float C expm1`() {
            let value: Float = 0.75
            Self.record("Float.C.expm1", expected: 0) { Benchmark.consume(value.c.expm1) }
        }

        @Test
        func `Float C log1p`() {
            let value: Float = 0.75
            Self.record("Float.C.log1p", expected: 0) { Benchmark.consume(value.c.log1p) }
        }

        @Test
        func `Float C erf`() {
            let value: Float = 0.75
            Self.record("Float.C.erf", expected: 0) { Benchmark.consume(value.c.erf) }
        }

        @Test
        func `Float C erfc`() {
            let value: Float = 0.75
            Self.record("Float.C.erfc", expected: 0) { Benchmark.consume(value.c.erfc) }
        }

        @Test
        func `Float C tgamma`() {
            let value: Float = 0.75
            Self.record("Float.C.tgamma", expected: 0) { Benchmark.consume(value.c.tgamma) }
        }

        @Test
        func `Float C lgamma`() {
            let value: Float = 0.75
            Self.record("Float.C.lgamma", expected: 0) { Benchmark.consume(value.c.lgamma) }
        }

        @Test
        func `Float C rint`() {
            let value: Float = 0.75
            Self.record("Float.C.rint", expected: 0) { Benchmark.consume(value.c.rint) }
        }

        @Test
        func `Float C nearbyint`() {
            let value: Float = 0.75
            Self.record("Float.C.nearbyint", expected: 0) { Benchmark.consume(value.c.nearbyint) }
        }

        @Test
        func `Float C roundedToInt`() {
            let value: Float = 0.75
            Self.record("Float.C.roundedToInt()", expected: 0) { Benchmark.consume(value.c.roundedToInt()) }
        }

        @Test
        func `Float C roundedToInt64`() {
            let value: Float = 0.75
            Self.record("Float.C.roundedToInt64()", expected: 0) { Benchmark.consume(value.c.roundedToInt64()) }
        }

        @Test
        func `Float C roundToInt`() {
            let value: Float = 0.75
            Self.record("Float.C.roundToInt()", expected: 0) { Benchmark.consume(value.c.roundToInt()) }
        }

        @Test
        func `Float C roundToInt64`() {
            let value: Float = 0.75
            Self.record("Float.C.roundToInt64()", expected: 0) { Benchmark.consume(value.c.roundToInt64()) }
        }

        @Test
        func `Float C mod`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.mod(_:)", expected: 0) { Benchmark.consume(value.c.mod(other)) }
        }

        @Test
        func `Float C remainder`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.remainder(_:)", expected: 0) { Benchmark.consume(value.c.remainder(other)) }
        }

        @Test
        func `Float C remquo`() {
            let value: Float = 0.75
            let other: Float = 0.25
            var quotient: Int32 = 0
            Self.record("Float.C.remquo(_:_:)", expected: 0) {
                Benchmark.consume(withUnsafeMutablePointer(to: &quotient) { value.c.remquo(other, $0) })
            }
        }

        @Test
        func `Float C withSign`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.withSign(of:)", expected: 0) { Benchmark.consume(value.c.withSign(of: other)) }
        }

        @Test
        func `Float C nextRepresentable`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.nextRepresentable(toward:)", expected: 0) { Benchmark.consume(value.c.nextRepresentable(toward: other)) }
        }

        @Test
        func `Float C nextRepresentableExtended`() {
            let value: Float = 0.75
            let wide: Double = 0.25
            Self.record("Float.C.nextRepresentableExtended(toward:)", expected: 0) { Benchmark.consume(value.c.nextRepresentableExtended(toward: wide)) }
        }

        @Test
        func `Float C classification`() {
            let value: Float = 0.75
            Self.record("Float.C.classification", expected: 0) { Benchmark.consume(value.c.classification) }
        }

        @Test
        func `Float C isFinite`() {
            let value: Float = 0.75
            Self.record("Float.C.isFinite", expected: 0) { Benchmark.consume(value.c.isFinite) }
        }

        @Test
        func `Float C isInfinite`() {
            let value: Float = 0.75
            Self.record("Float.C.isInfinite", expected: 0) { Benchmark.consume(value.c.isInfinite) }
        }

        @Test
        func `Float C isNaN`() {
            let value: Float = 0.75
            Self.record("Float.C.isNaN", expected: 0) { Benchmark.consume(value.c.isNaN) }
        }

        @Test
        func `Float C isNormal`() {
            let value: Float = 0.75
            Self.record("Float.C.isNormal", expected: 0) { Benchmark.consume(value.c.isNormal) }
        }

        @Test
        func `Float C hasNegativeSign`() {
            let value: Float = 0.75
            Self.record("Float.C.hasNegativeSign", expected: 0) { Benchmark.consume(value.c.hasNegativeSign) }
        }

        @Test
        func `Float C isGreater`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.isGreater(than:)", expected: 0) { Benchmark.consume(value.c.isGreater(than: other)) }
        }

        @Test
        func `Float C isGreaterOrEqual`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.isGreaterOrEqual(to:)", expected: 0) { Benchmark.consume(value.c.isGreaterOrEqual(to: other)) }
        }

        @Test
        func `Float C isLess`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.isLess(than:)", expected: 0) { Benchmark.consume(value.c.isLess(than: other)) }
        }

        @Test
        func `Float C isLessOrEqual`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.isLessOrEqual(to:)", expected: 0) { Benchmark.consume(value.c.isLessOrEqual(to: other)) }
        }

        @Test
        func `Float C isNotEqual`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.isNotEqual(to:)", expected: 0) { Benchmark.consume(value.c.isNotEqual(to: other)) }
        }

        @Test
        func `Float C isUnordered`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.isUnordered(with:)", expected: 0) { Benchmark.consume(value.c.isUnordered(with: other)) }
        }

        @Test
        func `Float C positiveDifference`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.positiveDifference(from:)", expected: 0) { Benchmark.consume(value.c.positiveDifference(from: other)) }
        }

        @Test
        func `Float C max`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.max(_:)", expected: 0) { Benchmark.consume(value.c.max(other)) }
        }

        @Test
        func `Float C min`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.min(_:)", expected: 0) { Benchmark.consume(value.c.min(other)) }
        }

        @Test
        func `Float C fma`() {
            let value: Float = 0.75
            let other: Float = 0.25
            Self.record("Float.C.fma(_:_:)", expected: 0) { Benchmark.consume(value.c.fma(other, other)) }
        }
    }
#endif
