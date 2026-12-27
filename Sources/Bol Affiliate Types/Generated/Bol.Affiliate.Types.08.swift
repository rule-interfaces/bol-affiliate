import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductVariantsResponse: Hashable, Sendable, JSON.Coded {
        @Named("variantGroups")
        public var variantGroups: [Bol.Affiliate.ProductVariantGroup]

        public init(variantGroups: [Bol.Affiliate.ProductVariantGroup]) {
            self.variantGroups = variantGroups
        }
    }
}
