public import Quantity

extension Tagged::Tagged where Tag == Force, Underlying: FloatingPoint {
    @inlinable
    public static func / (lhs: Self, rhs: Space::Space.Area<Space.Physical>.Value<Underlying>) -> Pressure.Value<Underlying> {
        Pressure.amount(lhs.underlying / rhs.underlying)
    }
}
