public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderReportResponseV2: Hashable, Sendable, JSON.Coded {
        public var items: [Bol.Affiliate.OrderItemV2]?

        public init(items: [Bol.Affiliate.OrderItemV2]? = nil) {
            self.items = items
        }
    }
}
