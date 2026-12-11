public enum Pressure {}

extension Pressure: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -1, mass: 1, time: -2) }
}

extension Pressure {
    public typealias Value<Scalar> = Tagged<Pressure, Scalar>

    @inlinable
    public static func pascals<Scalar>(_ scalar: Scalar) -> Value<Scalar> {
        amount(scalar)
    }
}
