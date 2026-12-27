#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bol_Affiliate
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("BolAffiliateContracts.API.PromotionReport.Get.route", expected: 3) { Benchmark.consume(BolAffiliateContracts.API.PromotionReport.Get.route) }
            Self.record("BolAffiliateContracts.API.OrderReport.Get.route", expected: 2) { Benchmark.consume(BolAffiliateContracts.API.OrderReport.Get.route) }
            Self.record("BolAffiliateContracts.API.CommissionReport.Get.route", expected: 3) { Benchmark.consume(BolAffiliateContracts.API.CommissionReport.Get.route) }
            Self.record("BolAffiliateContracts.API.Products.Offers.Best.Get.route", expected: 3) { Benchmark.consume(BolAffiliateContracts.API.Products.Offers.Best.Get.route) }
            Self.record("BolAffiliateContracts.API.Products.Media.Get.route", expected: 3) { Benchmark.consume(BolAffiliateContracts.API.Products.Media.Get.route) }
            Self.record("BolAffiliateContracts.API.Products.Ratings.Get.route", expected: 3) { Benchmark.consume(BolAffiliateContracts.API.Products.Ratings.Get.route) }
            Self.record("BolAffiliateContracts.API.Products.Categories.Get.route", expected: 3) { Benchmark.consume(BolAffiliateContracts.API.Products.Categories.Get.route) }
            Self.record("BolAffiliateContracts.API.Products.Variants.Get.route", expected: 3) { Benchmark.consume(BolAffiliateContracts.API.Products.Variants.Get.route) }
            Self.record("BolAffiliateContracts.API.Products.Recommendations.Get.route", expected: 3) { Benchmark.consume(BolAffiliateContracts.API.Products.Recommendations.Get.route) }
            Self.record("BolAffiliateContracts.API.Products.Search.Get.route", expected: 2) { Benchmark.consume(BolAffiliateContracts.API.Products.Search.Get.route) }
            Self.record("BolAffiliateContracts.API.Products.Lists.Popular.Get.route", expected: 2) { Benchmark.consume(BolAffiliateContracts.API.Products.Lists.Popular.Get.route) }
            Self.record("BolAffiliateContracts.API.Products.ToEan.Get.route", expected: 3) { Benchmark.consume(BolAffiliateContracts.API.Products.ToEan.Get.route) }
            Self.record("BolAffiliateContracts.API.Products.Get.route", expected: 3) { Benchmark.consume(BolAffiliateContracts.API.Products.Get.route) }
        }
    }
#endif
