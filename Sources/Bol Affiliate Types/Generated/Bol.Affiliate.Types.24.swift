import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductOffer: Hashable, Sendable, JSON.Coded {
        public var price: Double
        @Named("strikethroughPrice")
        public var strikethroughPrice: Double?
        @Named("deliveryDescription")
        public var deliveryDescription: String?

        public init(price: Double, strikethroughPrice: Double? = nil, deliveryDescription: String? = nil) {
            self.price = price
            self.strikethroughPrice = strikethroughPrice
            self.deliveryDescription = deliveryDescription
        }
    }
}
