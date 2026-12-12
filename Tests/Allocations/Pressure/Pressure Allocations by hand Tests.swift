#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Pressure
    import Testing

    extension Allocations {
        @Test
        func `A pressure in pascals`() {
            Self.record("Pressure.pascals(_:)", expected: 0) { Benchmark.consume(Pressure.pascals(2.0)) }
        }

        @Test
        func `A pressure times an area is a force`() {
            let pressure = Pressure.pascals(2.0)
            let area = Space::Space.Area<Space.Physical>.amount(3.0)
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) { Benchmark.consume(pressure * area) }
        }

        @Test
        func `A force over an area is a pressure`() {
            let force = Force.amount(6.0)
            let area = Space::Space.Area<Space.Physical>.amount(3.0)
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) { Benchmark.consume(force / area) }
        }
    }
#endif
