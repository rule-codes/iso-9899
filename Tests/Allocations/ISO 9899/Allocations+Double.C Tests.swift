#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO_9899
    import Testing

    extension Allocations {
        @Test
        func `Double C pow`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.pow(_:)", expected: 0) { Benchmark.consume(value.c.pow(other)) }
        }

        @Test
        func `Double C sqrt`() {
            let value: Double = 0.75
            Self.record("Double.C.sqrt", expected: 0) { Benchmark.consume(value.c.sqrt) }
        }

        @Test
        func `Double C sin`() {
            let value: Double = 0.75
            Self.record("Double.C.sin", expected: 0) { Benchmark.consume(value.c.sin) }
        }

        @Test
        func `Double C cos`() {
            let value: Double = 0.75
            Self.record("Double.C.cos", expected: 0) { Benchmark.consume(value.c.cos) }
        }

        @Test
        func `Double C tan`() {
            let value: Double = 0.75
            Self.record("Double.C.tan", expected: 0) { Benchmark.consume(value.c.tan) }
        }

        @Test
        func `Double C asin`() {
            let value: Double = 0.75
            Self.record("Double.C.asin", expected: 0) { Benchmark.consume(value.c.asin) }
        }

        @Test
        func `Double C acos`() {
            let value: Double = 0.75
            Self.record("Double.C.acos", expected: 0) { Benchmark.consume(value.c.acos) }
        }

        @Test
        func `Double C atan`() {
            let value: Double = 0.75
            Self.record("Double.C.atan", expected: 0) { Benchmark.consume(value.c.atan) }
        }

        @Test
        func `Double C atan2`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.atan2(_:)", expected: 0) { Benchmark.consume(value.c.atan2(other)) }
        }

        @Test
        func `Double C exp`() {
            let value: Double = 0.75
            Self.record("Double.C.exp", expected: 0) { Benchmark.consume(value.c.exp) }
        }

        @Test
        func `Double C exp2`() {
            let value: Double = 0.75
            Self.record("Double.C.exp2", expected: 0) { Benchmark.consume(value.c.exp2) }
        }

        @Test
        func `Double C log`() {
            let value: Double = 0.75
            Self.record("Double.C.log", expected: 0) { Benchmark.consume(value.c.log) }
        }

        @Test
        func `Double C log2`() {
            let value: Double = 0.75
            Self.record("Double.C.log2", expected: 0) { Benchmark.consume(value.c.log2) }
        }

        @Test
        func `Double C log10`() {
            let value: Double = 0.75
            Self.record("Double.C.log10", expected: 0) { Benchmark.consume(value.c.log10) }
        }

        @Test
        func `Double C abs`() {
            let value: Double = 0.75
            Self.record("Double.C.abs", expected: 0) { Benchmark.consume(value.c.abs) }
        }

        @Test
        func `Double C hypot`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.hypot(_:)", expected: 0) { Benchmark.consume(value.c.hypot(other)) }
        }

        @Test
        func `Double C cbrt`() {
            let value: Double = 0.75
            Self.record("Double.C.cbrt", expected: 0) { Benchmark.consume(value.c.cbrt) }
        }

        @Test
        func `Double C ceil`() {
            let value: Double = 0.75
            Self.record("Double.C.ceil", expected: 0) { Benchmark.consume(value.c.ceil) }
        }

        @Test
        func `Double C floor`() {
            let value: Double = 0.75
            Self.record("Double.C.floor", expected: 0) { Benchmark.consume(value.c.floor) }
        }

        @Test
        func `Double C round`() {
            let value: Double = 0.75
            Self.record("Double.C.round", expected: 0) { Benchmark.consume(value.c.round) }
        }

        @Test
        func `Double C trunc`() {
            let value: Double = 0.75
            Self.record("Double.C.trunc", expected: 0) { Benchmark.consume(value.c.trunc) }
        }

        @Test
        func `Double C sinh`() {
            let value: Double = 0.75
            Self.record("Double.C.sinh", expected: 0) { Benchmark.consume(value.c.sinh) }
        }

        @Test
        func `Double C cosh`() {
            let value: Double = 0.75
            Self.record("Double.C.cosh", expected: 0) { Benchmark.consume(value.c.cosh) }
        }

        @Test
        func `Double C tanh`() {
            let value: Double = 0.75
            Self.record("Double.C.tanh", expected: 0) { Benchmark.consume(value.c.tanh) }
        }

        @Test
        func `Double C asinh`() {
            let value: Double = 0.75
            Self.record("Double.C.asinh", expected: 0) { Benchmark.consume(value.c.asinh) }
        }

        @Test
        func `Double C acosh`() {
            let value: Double = 0.75
            Self.record("Double.C.acosh", expected: 0) { Benchmark.consume(value.c.acosh) }
        }

        @Test
        func `Double C atanh`() {
            let value: Double = 0.75
            Self.record("Double.C.atanh", expected: 0) { Benchmark.consume(value.c.atanh) }
        }

        @Test
        func `Double C expm1`() {
            let value: Double = 0.75
            Self.record("Double.C.expm1", expected: 0) { Benchmark.consume(value.c.expm1) }
        }

        @Test
        func `Double C log1p`() {
            let value: Double = 0.75
            Self.record("Double.C.log1p", expected: 0) { Benchmark.consume(value.c.log1p) }
        }

        @Test
        func `Double C erf`() {
            let value: Double = 0.75
            Self.record("Double.C.erf", expected: 0) { Benchmark.consume(value.c.erf) }
        }

        @Test
        func `Double C erfc`() {
            let value: Double = 0.75
            Self.record("Double.C.erfc", expected: 0) { Benchmark.consume(value.c.erfc) }
        }

        @Test
        func `Double C tgamma`() {
            let value: Double = 0.75
            Self.record("Double.C.tgamma", expected: 0) { Benchmark.consume(value.c.tgamma) }
        }

        @Test
        func `Double C lgamma`() {
            let value: Double = 0.75
            Self.record("Double.C.lgamma", expected: 0) { Benchmark.consume(value.c.lgamma) }
        }

        @Test
        func `Double C rint`() {
            let value: Double = 0.75
            Self.record("Double.C.rint", expected: 0) { Benchmark.consume(value.c.rint) }
        }

        @Test
        func `Double C nearbyint`() {
            let value: Double = 0.75
            Self.record("Double.C.nearbyint", expected: 0) { Benchmark.consume(value.c.nearbyint) }
        }

        @Test
        func `Double C roundedToInt`() {
            let value: Double = 0.75
            Self.record("Double.C.roundedToInt()", expected: 0) { Benchmark.consume(value.c.roundedToInt()) }
        }

        @Test
        func `Double C roundedToInt64`() {
            let value: Double = 0.75
            Self.record("Double.C.roundedToInt64()", expected: 0) { Benchmark.consume(value.c.roundedToInt64()) }
        }

        @Test
        func `Double C roundToInt`() {
            let value: Double = 0.75
            Self.record("Double.C.roundToInt()", expected: 0) { Benchmark.consume(value.c.roundToInt()) }
        }

        @Test
        func `Double C roundToInt64`() {
            let value: Double = 0.75
            Self.record("Double.C.roundToInt64()", expected: 0) { Benchmark.consume(value.c.roundToInt64()) }
        }

        @Test
        func `Double C mod`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.mod(_:)", expected: 0) { Benchmark.consume(value.c.mod(other)) }
        }

        @Test
        func `Double C remainder`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.remainder(_:)", expected: 0) { Benchmark.consume(value.c.remainder(other)) }
        }

        @Test
        func `Double C remquo`() {
            let value: Double = 0.75
            let other: Double = 0.25
            var quotient: Int32 = 0
            Self.record("Double.C.remquo(_:_:)", expected: 0) {
                Benchmark.consume(withUnsafeMutablePointer(to: &quotient) { value.c.remquo(other, $0) })
            }
        }

        @Test
        func `Double C withSign`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.withSign(of:)", expected: 0) { Benchmark.consume(value.c.withSign(of: other)) }
        }

        @Test
        func `Double C nextRepresentable`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.nextRepresentable(toward:)", expected: 0) { Benchmark.consume(value.c.nextRepresentable(toward: other)) }
        }

        @Test
        func `Double C nextRepresentableExtended`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.nextRepresentableExtended(toward:)", expected: 0) { Benchmark.consume(value.c.nextRepresentableExtended(toward: other)) }
        }

        @Test
        func `Double C classification`() {
            let value: Double = 0.75
            Self.record("Double.C.classification", expected: 0) { Benchmark.consume(value.c.classification) }
        }

        @Test
        func `Double C isFinite`() {
            let value: Double = 0.75
            Self.record("Double.C.isFinite", expected: 0) { Benchmark.consume(value.c.isFinite) }
        }

        @Test
        func `Double C isInfinite`() {
            let value: Double = 0.75
            Self.record("Double.C.isInfinite", expected: 0) { Benchmark.consume(value.c.isInfinite) }
        }

        @Test
        func `Double C isNaN`() {
            let value: Double = 0.75
            Self.record("Double.C.isNaN", expected: 0) { Benchmark.consume(value.c.isNaN) }
        }

        @Test
        func `Double C isNormal`() {
            let value: Double = 0.75
            Self.record("Double.C.isNormal", expected: 0) { Benchmark.consume(value.c.isNormal) }
        }

        @Test
        func `Double C hasNegativeSign`() {
            let value: Double = 0.75
            Self.record("Double.C.hasNegativeSign", expected: 0) { Benchmark.consume(value.c.hasNegativeSign) }
        }

        @Test
        func `Double C isGreater`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.isGreater(than:)", expected: 0) { Benchmark.consume(value.c.isGreater(than: other)) }
        }

        @Test
        func `Double C isGreaterOrEqual`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.isGreaterOrEqual(to:)", expected: 0) { Benchmark.consume(value.c.isGreaterOrEqual(to: other)) }
        }

        @Test
        func `Double C isLess`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.isLess(than:)", expected: 0) { Benchmark.consume(value.c.isLess(than: other)) }
        }

        @Test
        func `Double C isLessOrEqual`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.isLessOrEqual(to:)", expected: 0) { Benchmark.consume(value.c.isLessOrEqual(to: other)) }
        }

        @Test
        func `Double C isNotEqual`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.isNotEqual(to:)", expected: 0) { Benchmark.consume(value.c.isNotEqual(to: other)) }
        }

        @Test
        func `Double C isUnordered`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.isUnordered(with:)", expected: 0) { Benchmark.consume(value.c.isUnordered(with: other)) }
        }

        @Test
        func `Double C positiveDifference`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.positiveDifference(from:)", expected: 0) { Benchmark.consume(value.c.positiveDifference(from: other)) }
        }

        @Test
        func `Double C max`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.max(_:)", expected: 0) { Benchmark.consume(value.c.max(other)) }
        }

        @Test
        func `Double C min`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.min(_:)", expected: 0) { Benchmark.consume(value.c.min(other)) }
        }

        @Test
        func `Double C fma`() {
            let value: Double = 0.75
            let other: Double = 0.25
            Self.record("Double.C.fma(_:_:)", expected: 0) { Benchmark.consume(value.c.fma(other, other)) }
        }
    }
#endif
