public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionReportResponseV2: Hashable, Sendable, JSON.Coded {
        public var items: [Bol.Affiliate.PromotionV2]?

        public init(items: [Bol.Affiliate.PromotionV2]? = nil) {
            self.items = items
        }
    }
}
