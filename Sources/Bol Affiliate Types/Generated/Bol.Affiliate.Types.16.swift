import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommissionV2: Hashable, Sendable, JSON.Coded {
        @Named("orderDate")
        public var orderDate: String
        @Named("siteName")
        public var siteName: String
        @Named("siteCode")
        public var siteCode: String
        @Named("commissionPercentage")
        public var commissionPercentage: Double
        @Named("commissionOriginal")
        public var commissionOriginal: Double
        @Named("commissionApproved")
        public var commissionApproved: Double
        @Named("commissionOpen")
        public var commissionOpen: Double
        @Named("revenueOriginalExclVat")
        public var revenueOriginalExclVat: Double
        @Named("revenueOriginalInclVat")
        public var revenueOriginalInclVat: Double
        @Named("revenueApprovedExclVat")
        public var revenueApprovedExclVat: Double
        @Named("revenueApprovedInclVat")
        public var revenueApprovedInclVat: Double
        @Named("revenueOpenExclVat")
        public var revenueOpenExclVat: Double
        @Named("revenueOpenInclVat")
        public var revenueOpenInclVat: Double
        @Named("quantityPayable")
        public var quantityPayable: Int64
        @Named("frameType")
        public var frameType: String?
        public var name: String?
        @Named("subId")
        public var subId: String?

        public init(
            orderDate: String,
            siteName: String,
            siteCode: String,
            commissionPercentage: Double,
            commissionOriginal: Double,
            commissionApproved: Double,
            commissionOpen: Double,
            revenueOriginalExclVat: Double,
            revenueOriginalInclVat: Double,
            revenueApprovedExclVat: Double,
            revenueApprovedInclVat: Double,
            revenueOpenExclVat: Double,
            revenueOpenInclVat: Double,
            quantityPayable: Int64,
            frameType: String? = nil,
            name: String? = nil,
            subId: String? = nil
        ) {
            self.orderDate = orderDate
            self.siteName = siteName
            self.siteCode = siteCode
            self.commissionPercentage = commissionPercentage
            self.commissionOriginal = commissionOriginal
            self.commissionApproved = commissionApproved
            self.commissionOpen = commissionOpen
            self.revenueOriginalExclVat = revenueOriginalExclVat
            self.revenueOriginalInclVat = revenueOriginalInclVat
            self.revenueApprovedExclVat = revenueApprovedExclVat
            self.revenueApprovedInclVat = revenueApprovedInclVat
            self.revenueOpenExclVat = revenueOpenExclVat
            self.revenueOpenInclVat = revenueOpenInclVat
            self.quantityPayable = quantityPayable
            self.frameType = frameType
            self.name = name
            self.subId = subId
        }
    }
}
