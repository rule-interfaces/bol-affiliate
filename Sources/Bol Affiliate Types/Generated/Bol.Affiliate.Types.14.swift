import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionV2: Hashable, Sendable, JSON.Coded {
        public var date: String
        @Named("siteName")
        public var siteName: String
        @Named("siteCode")
        public var siteCode: String
        public var clicks: Int64
        public var impressions: Int64
        @Named("clickThroughRate")
        public var clickThroughRate: Double
        public var commission: Double
        @Named("earningsPerClick")
        public var earningsPerClick: Double
        @Named("earningsPerMille")
        public var earningsPerMille: Double
        public var orders: Int64
        public var conversion: Double
        @Named("revenueExclVat")
        public var revenueExclVat: Double
        @Named("revenueInclVat")
        public var revenueInclVat: Double
        @Named("averageOrderValue")
        public var averageOrderValue: Double
        @Named("frameType")
        public var frameType: String?
        public var name: String?
        @Named("subId")
        public var subId: String?

        public init(
            date: String,
            siteName: String,
            siteCode: String,
            clicks: Int64,
            impressions: Int64,
            clickThroughRate: Double,
            commission: Double,
            earningsPerClick: Double,
            earningsPerMille: Double,
            orders: Int64,
            conversion: Double,
            revenueExclVat: Double,
            revenueInclVat: Double,
            averageOrderValue: Double,
            frameType: String? = nil,
            name: String? = nil,
            subId: String? = nil
        ) {
            self.date = date
            self.siteName = siteName
            self.siteCode = siteCode
            self.clicks = clicks
            self.impressions = impressions
            self.clickThroughRate = clickThroughRate
            self.commission = commission
            self.earningsPerClick = earningsPerClick
            self.earningsPerMille = earningsPerMille
            self.orders = orders
            self.conversion = conversion
            self.revenueExclVat = revenueExclVat
            self.revenueInclVat = revenueInclVat
            self.averageOrderValue = averageOrderValue
            self.frameType = frameType
            self.name = name
            self.subId = subId
        }
    }
}
