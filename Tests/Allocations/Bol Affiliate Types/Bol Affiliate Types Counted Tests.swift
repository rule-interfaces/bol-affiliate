#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bol_Affiliate_Types
    import Coder
    import GS1_General_Specifications_Standard
    import GS1_General_Specifications_Standard_JSON
    import Testing

    extension Allocations {
        @Test
        func `A category, its tree and the categories of a product`() {
            let tree = Bol.Affiliate.ProductCategoryTree(categoryId: "4770", categoryName: "Laptops", subcategories: [])
            let trees = [tree]
            Self.record("Bol.Affiliate.ProductCategoryTree.init(categoryId:categoryName:subcategories:productCount:)", expected: 0) {
                Benchmark.consume(Bol.Affiliate.ProductCategoryTree(categoryId: "4770", categoryName: "Laptops", subcategories: trees))
            }
            Self.record("Bol.Affiliate.ProductCategoriesResponse.init(ean:categories:)", expected: 0) {
                Benchmark.consume(Bol.Affiliate.ProductCategoriesResponse(ean: .init(text: "0842776106209"), categories: trees))
            }
        }

        @Test
        func `The recommended products`() {
            let eans = [Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>]()
            Self.record("Bol.Affiliate.ProductRecommendationsResponse.init(recommendedProducts:)", expected: 0) {
                Benchmark.consume(Bol.Affiliate.ProductRecommendationsResponse(recommendedProducts: eans))
            }
        }
    }
#endif
