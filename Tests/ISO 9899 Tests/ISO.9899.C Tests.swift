import Testing

@testable import ISO_9899

enum `ISO.9899.C Tests` {}

extension `ISO.9899.C Tests` {
    @Suite struct `Double precision` {
        @Test func `powers, roots and absolute values`() {
            #expect(Double(2).c.pow(10) == 1024)
            #expect(Double(16).c.sqrt == 4)
            #expect(isClose(Double(27).c.cbrt, 3))
            #expect(Double(-2).c.abs == 2)
            #expect(Double(3).c.hypot(4) == 5)
        }

        @Test func `the trigonometric functions invert each other at known angles`() {
            #expect(isClose((Double.pi / 2).c.sin, 1))
            #expect(isClose(Double(0).c.cos, 1))
            #expect(isClose((Double.pi / 4).c.tan, 1))
            #expect(isClose(Double(1).c.asin, Double.pi / 2))
            #expect(isClose(Double(0).c.acos, Double.pi / 2))
            #expect(isClose(Double(1).c.atan, Double.pi / 4))
            #expect(isClose(Double(1).c.atan2(-1), 3 * Double.pi / 4))
        }

        @Test func `the exponentials and logarithms take known values`() {
            #expect(isClose(Double(1).c.exp, 2.718281828459045))
            #expect(isClose(Double(3).c.exp2, 8))
            #expect(isClose(Double(2.718281828459045).c.log, 1))
            #expect(isClose(Double(8).c.log2, 3))
            #expect(isClose(Double(1000).c.log10, 3))
            #expect(isClose(Double(1).c.expm1, 1.718281828459045))
            #expect(isClose(Double(1).c.log1p, 0.6931471805599453))
        }

        @Test func `the hyperbolic functions take known values`() {
            #expect(isClose(Double(1).c.sinh, 1.1752011936438014))
            #expect(isClose(Double(1).c.cosh, 1.5430806348152437))
            #expect(isClose(Double(1).c.tanh, 0.7615941559557649))
            #expect(isClose(Double(1).c.asinh, 0.881373587019543))
            #expect(isClose(Double(2).c.acosh, 1.3169578969248166))
            #expect(isClose(Double(0.5).c.atanh, 0.5493061443340549))
        }

        @Test func `the error and gamma functions take known values`() {
            #expect(isClose(Double(1).c.erf, 0.8427007929497149))
            #expect(isClose(Double(1).c.erfc, 0.15729920705028513))
            #expect(isClose(Double(5).c.tgamma, 24))
            #expect(isClose(Double(5).c.lgamma, 3.1780538303479458))
        }

        @Test func `each way of rounding treats halves as C says`() {
            #expect(Double(1.25).c.ceil == 2)
            #expect(Double(-1.25).c.floor == -2)
            #expect(Double(2.5).c.round == 3)
            #expect(Double(-2.75).c.trunc == -2)
            #expect(Double(2.5).c.rint == 2)
            #expect(Double(3.5).c.nearbyint == 4)
            #expect(Double(2.5).c.roundedToInt() == 2)
            #expect(Double(3.5).c.roundedToInt64() == 4)
            #expect(Double(2.5).c.roundToInt() == 3)
            #expect(Double(-2.5).c.roundToInt64() == -3)
        }

        @Test func `remainders keep the sign or take the nearest quotient`() {
            #expect(Double(-7).c.mod(3) == -1)
            #expect(Double(7).c.remainder(4) == -1)
            var quotient: Int32 = 0
            let rest = unsafe Double(7).c.remquo(4, &quotient)
            #expect(rest == -1)
            #expect(quotient == 2)
        }

        @Test func `signs and neighbouring values are handled bit by bit`() {
            #expect(Double.c.self == Double.C.self)
            #expect(Double.C.nan().isNaN)
            #expect(Double(2).c.withSign(of: -1) == -2)
            #expect(Double(1).c.nextRepresentable(toward: 2) == Double(1).nextUp)
            #expect(Double(1).c.nextRepresentableExtended(toward: 0) == Double(1).nextDown)
        }

        @Test func `a value is classified by what it is`() {
            #expect(Double(1).c.classification == .normal)
            #expect(Double(0).c.classification == .zero)
            #expect(Double.leastNonzeroMagnitude.c.classification == .subnormal)
            #expect(Double.infinity.c.classification == .infinite)
            #expect(Double(1).c.isFinite && !Double.infinity.c.isFinite)
            #expect(Double.infinity.c.isInfinite && !Double(1).c.isInfinite)
            #expect(Double.nan.c.isNaN && !Double(1).c.isNaN)
            #expect(Double(1).c.isNormal && !Double(0).c.isNormal)
            #expect(Double(-0.0).c.hasNegativeSign && !Double(0).c.hasNegativeSign)
        }

        @Test func `the quiet comparisons are false for a NaN`() {
            let one = Double(1).c
            #expect(one.isGreater(than: 0) && !one.isGreater(than: 1))
            #expect(one.isGreaterOrEqual(to: 1) && !one.isGreaterOrEqual(to: 2))
            #expect(one.isLess(than: 2) && !one.isLess(than: .nan))
            #expect(one.isLessOrEqual(to: 1) && !one.isLessOrEqual(to: 0))
            #expect(one.isNotEqual(to: 2) && !one.isNotEqual(to: 1))
            #expect(one.isUnordered(with: .nan) && !one.isUnordered(with: 1))
        }

        @Test func `differences, extremes and a fused product`() {
            #expect(Double(5).c.positiveDifference(from: 3) == 2)
            #expect(Double(3).c.positiveDifference(from: 5) == 0)
            #expect(Double(3).c.max(5) == 5)
            #expect(Double(3).c.min(5) == 3)
            #expect(Double(2).c.fma(3, 4) == 10)
        }
    }

    @Suite struct `Single precision` {
        @Test func `powers, roots and absolute values`() {
            #expect(Float(2).c.pow(10) == 1024)
            #expect(Float(16).c.sqrt == 4)
            #expect(isClose(Float(27).c.cbrt, 3))
            #expect(Float(-2).c.abs == 2)
            #expect(Float(3).c.hypot(4) == 5)
        }

        @Test func `the trigonometric functions invert each other at known angles`() {
            #expect(isClose((Float.pi / 2).c.sin, 1))
            #expect(isClose(Float(0).c.cos, 1))
            #expect(isClose((Float.pi / 4).c.tan, 1))
            #expect(isClose(Float(1).c.asin, Float.pi / 2))
            #expect(isClose(Float(0).c.acos, Float.pi / 2))
            #expect(isClose(Float(1).c.atan, Float.pi / 4))
            #expect(isClose(Float(1).c.atan2(-1), 3 * Float.pi / 4))
        }

        @Test func `the exponentials and logarithms take known values`() {
            #expect(isClose(Float(1).c.exp, 2.718281828459045))
            #expect(isClose(Float(3).c.exp2, 8))
            #expect(isClose(Float(2.718281828459045).c.log, 1))
            #expect(isClose(Float(8).c.log2, 3))
            #expect(isClose(Float(1000).c.log10, 3))
            #expect(isClose(Float(1).c.expm1, 1.718281828459045))
            #expect(isClose(Float(1).c.log1p, 0.6931471805599453))
        }

        @Test func `the hyperbolic functions take known values`() {
            #expect(isClose(Float(1).c.sinh, 1.1752011936438014))
            #expect(isClose(Float(1).c.cosh, 1.5430806348152437))
            #expect(isClose(Float(1).c.tanh, 0.7615941559557649))
            #expect(isClose(Float(1).c.asinh, 0.881373587019543))
            #expect(isClose(Float(2).c.acosh, 1.3169578969248166))
            #expect(isClose(Float(0.5).c.atanh, 0.5493061443340549))
        }

        @Test func `the error and gamma functions take known values`() {
            #expect(isClose(Float(1).c.erf, 0.8427007929497149))
            #expect(isClose(Float(1).c.erfc, 0.15729920705028513))
            #expect(isClose(Float(5).c.tgamma, 24))
            #expect(isClose(Float(5).c.lgamma, 3.1780538303479458))
        }

        @Test func `each way of rounding treats halves as C says`() {
            #expect(Float(1.25).c.ceil == 2)
            #expect(Float(-1.25).c.floor == -2)
            #expect(Float(2.5).c.round == 3)
            #expect(Float(-2.75).c.trunc == -2)
            #expect(Float(2.5).c.rint == 2)
            #expect(Float(3.5).c.nearbyint == 4)
            #expect(Float(2.5).c.roundedToInt() == 2)
            #expect(Float(3.5).c.roundedToInt64() == 4)
            #expect(Float(2.5).c.roundToInt() == 3)
            #expect(Float(-2.5).c.roundToInt64() == -3)
        }

        @Test func `remainders keep the sign or take the nearest quotient`() {
            #expect(Float(-7).c.mod(3) == -1)
            #expect(Float(7).c.remainder(4) == -1)
            var quotient: Int32 = 0
            let rest = unsafe Float(7).c.remquo(4, &quotient)
            #expect(rest == -1)
            #expect(quotient == 2)
        }

        @Test func `signs and neighbouring values are handled bit by bit`() {
            #expect(Float.c.self == Float.C.self)
            #expect(Float.C.nan().isNaN)
            #expect(Float(2).c.withSign(of: -1) == -2)
            #expect(Float(1).c.nextRepresentable(toward: 2) == Float(1).nextUp)
            #expect(Float(1).c.nextRepresentableExtended(toward: 0) == Float(1).nextDown)
        }

        @Test func `a value is classified by what it is`() {
            #expect(Float(1).c.classification == .normal)
            #expect(Float(0).c.classification == .zero)
            #expect(Float.leastNonzeroMagnitude.c.classification == .subnormal)
            #expect(Float.nan.c.classification == .nan)
            #expect(Float.infinity.c.classification == .infinite)
            #expect(Float(1).c.isFinite && !Float.infinity.c.isFinite)
            #expect(Float.infinity.c.isInfinite && !Float(1).c.isInfinite)
            #expect(Float.nan.c.isNaN && !Float(1).c.isNaN)
            #expect(Float(1).c.isNormal && !Float(0).c.isNormal)
            #expect(Float(-0.0).c.hasNegativeSign && !Float(0).c.hasNegativeSign)
        }

        @Test func `the quiet comparisons are false for a NaN`() {
            let one = Float(1).c
            #expect(one.isGreater(than: 0) && !one.isGreater(than: 1))
            #expect(one.isGreaterOrEqual(to: 1) && !one.isGreaterOrEqual(to: 2))
            #expect(one.isLess(than: 2) && !one.isLess(than: .nan))
            #expect(one.isLessOrEqual(to: 1) && !one.isLessOrEqual(to: 0))
            #expect(one.isNotEqual(to: 2) && !one.isNotEqual(to: 1))
            #expect(one.isUnordered(with: .nan) && !one.isUnordered(with: 1))
        }

        @Test func `differences, extremes and a fused product`() {
            #expect(Float(5).c.positiveDifference(from: 3) == 2)
            #expect(Float(3).c.positiveDifference(from: 5) == 0)
            #expect(Float(3).c.max(5) == 5)
            #expect(Float(3).c.min(5) == 3)
            #expect(Float(2).c.fma(3, 4) == 10)
        }
    }

    @Suite struct `Constants` {
        @Test func `each constant agrees with the functions that define it`() {
            typealias Constants = ISO.`9899`.Math.Constants
            typealias Math = ISO.`9899`.Math
            let pairs: [(Swift.Double, Swift.Double)] = [
                (Constants.pi, 4 * Math.atan(1.0)),
                (Constants.e, Math.exp(1.0)),
                (Constants.tau, 2 * Constants.pi),
                (Constants.twoPi, 2 * Constants.pi),
                (Constants.sqrt2, Math.sqrt(2.0)),
                (Constants.sqrt3, Math.sqrt(3.0)),
                (Constants.sqrt5, Math.sqrt(5.0)),
                (Constants.oneOverSqrt2, 1 / Math.sqrt(2.0)),
                (Constants.ln2, Math.log(2.0)),
                (Constants.ln10, Math.log(10.0)),
                (Constants.log2e, Math.log2(Math.exp(1.0))),
                (Constants.log10e, Math.log10(Math.exp(1.0))),
                (Constants.log210, Math.log2(10.0)),
                (Constants.phi, (1 + Math.sqrt(5.0)) / 2),
                (Constants.degreesToRadians, Constants.pi / 180),
                (Constants.radiansToDegrees, 180 / Constants.pi),
                (Constants.piOver2, Constants.pi / 2),
                (Constants.piOver3, Constants.pi / 3),
                (Constants.piOver4, Constants.pi / 4),
                (Constants.piOver6, Constants.pi / 6),
                (Constants.eulerMascheroni, 0.5772156649015329),
            ]
            for (constant, expected) in pairs {
                #expect(isClose(constant, expected), "\(constant) \(expected)")
            }
        }
    }
}

private func isClose<Value: BinaryFloatingPoint>(_ value: Value, _ expected: Value) -> Bool {
    (value - expected).magnitude <= Value.ulpOfOne.squareRoot() * Swift.max(1, expected.magnitude)
}
