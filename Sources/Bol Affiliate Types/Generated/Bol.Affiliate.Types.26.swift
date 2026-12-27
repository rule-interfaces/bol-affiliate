public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductSpecificationGroup: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var specifications: [Bol.Affiliate.ProductSpecification]

        public init(title: String, specifications: [Bol.Affiliate.ProductSpecification]) {
            self.title = title
            self.specifications = specifications
        }
    }
}
