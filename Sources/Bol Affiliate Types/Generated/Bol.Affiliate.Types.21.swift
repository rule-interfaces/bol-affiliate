public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductVariantGroup: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var variants: [Bol.Affiliate.ProductVariant]

        public init(key: String, name: String, variants: [Bol.Affiliate.ProductVariant]) {
            self.key = key
            self.name = name
            self.variants = variants
        }
    }
}
