#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bol_Affiliate
    import Bol_Affiliate_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origin`() {
            Self.record("Bol.Affiliate.origin", expected: 1) { Benchmark.consume(Bol.Affiliate.origin) }
        }
    }
#endif
