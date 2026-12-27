public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommissionReportResponseV2: Hashable, Sendable, JSON.Coded {
        public var items: [Bol.Affiliate.CommissionV2]?

        public init(items: [Bol.Affiliate.CommissionV2]? = nil) {
            self.items = items
        }
    }
}
