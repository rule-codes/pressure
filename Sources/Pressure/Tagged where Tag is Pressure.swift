public import Quantity

extension Tagged::Tagged where Tag == Pressure, Underlying: Numeric {
    @inlinable
    public static func * (lhs: Self, rhs: Space::Space.Area<Space.Physical>.Value<Underlying>) -> Force.Value<Underlying> {
        Force.amount(lhs.underlying * rhs.underlying)
    }
}
