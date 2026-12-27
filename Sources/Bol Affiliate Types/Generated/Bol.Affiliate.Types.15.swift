import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItemV2: Hashable, Sendable, JSON.Coded {
        @Named("orderDate")
        public var orderDate: String
        @Named("orderDateTime")
        public var orderDateTime: String
        @Named("orderId")
        public var orderId: String
        @Named("orderItemId")
        public var orderItemId: String
        @Named("productTitle")
        public var productTitle: String
        @Named("productId")
        public var productId: String
        public var quantity: Int64
        @Named("siteName")
        public var siteName: String
        @Named("siteCode")
        public var siteCode: String
        @Named("priceExclVat")
        public var priceExclVat: Double
        @Named("priceInclVat")
        public var priceInclVat: Double
        @Named("commissionPercentage")
        public var commissionPercentage: Double
        public var commission: Double
        public var status: String
        @Named("statusFinal")
        public var statusFinal: Bool
        @Named("approvedForPayment")
        public var approvedForPayment: Bool
        @Named("chunkName")
        public var chunkName: String?
        @Named("frameType")
        public var frameType: String?
        public var name: String?
        @Named("subId")
        public var subId: String?

        public init(
            orderDate: String,
            orderDateTime: String,
            orderId: String,
            orderItemId: String,
            productTitle: String,
            productId: String,
            quantity: Int64,
            siteName: String,
            siteCode: String,
            priceExclVat: Double,
            priceInclVat: Double,
            commissionPercentage: Double,
            commission: Double,
            status: String,
            statusFinal: Bool,
            approvedForPayment: Bool,
            chunkName: String? = nil,
            frameType: String? = nil,
            name: String? = nil,
            subId: String? = nil
        ) {
            self.orderDate = orderDate
            self.orderDateTime = orderDateTime
            self.orderId = orderId
            self.orderItemId = orderItemId
            self.productTitle = productTitle
            self.productId = productId
            self.quantity = quantity
            self.siteName = siteName
            self.siteCode = siteCode
            self.priceExclVat = priceExclVat
            self.priceInclVat = priceInclVat
            self.commissionPercentage = commissionPercentage
            self.commission = commission
            self.status = status
            self.statusFinal = statusFinal
            self.approvedForPayment = approvedForPayment
            self.chunkName = chunkName
            self.frameType = frameType
            self.name = name
            self.subId = subId
        }
    }
}
