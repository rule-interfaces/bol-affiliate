import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductCategoryTree: Hashable, Sendable, JSON.Coded {
        @Named("categoryId")
        public var categoryId: String
        @Named("categoryName")
        public var categoryName: String
        public var subcategories: [Bol.Affiliate.ProductCategoryTree]
        @Named("productCount")
        public var productCount: Int64?

        public init(categoryId: String, categoryName: String, subcategories: [Bol.Affiliate.ProductCategoryTree], productCount: Int64? = nil) {
            self.categoryId = categoryId
            self.categoryName = categoryName
            self.subcategories = subcategories
            self.productCount = productCount
        }
    }
}
