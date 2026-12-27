public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductBestOfferResponse: Hashable, Sendable, JSON.Coded {
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        @Named("countryCode")
        public var countryCode: Bol.Affiliate.ProductBestOfferResponse.CountryCode
        public var condition: Bol.Affiliate.ProductBestOfferResponse.Condition
        @Named("isPreOrder")
        public var isPreOrder: Bool
        public var price: Double
        public var url: String
        @Named("strikethroughPrice")
        public var strikethroughPrice: Double?
        @Named("ultimateOrderTime")
        public var ultimateOrderTime: String?
        @Named("minDeliveryDate")
        public var minDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("maxDeliveryDate")
        public var maxDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("deliveryDescription")
        public var deliveryDescription: String?
        @Named("releaseDate")
        public var releaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var seller: Bol.Affiliate.Seller?

        public init(
            ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
            countryCode: Bol.Affiliate.ProductBestOfferResponse.CountryCode,
            condition: Bol.Affiliate.ProductBestOfferResponse.Condition,
            isPreOrder: Bool,
            price: Double,
            url: String,
            strikethroughPrice: Double? = nil,
            ultimateOrderTime: String? = nil,
            minDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            maxDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            deliveryDescription: String? = nil,
            releaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            seller: Bol.Affiliate.Seller? = nil
        ) {
            self.ean = ean
            self.countryCode = countryCode
            self.condition = condition
            self.isPreOrder = isPreOrder
            self.price = price
            self.url = url
            self.strikethroughPrice = strikethroughPrice
            self.ultimateOrderTime = ultimateOrderTime
            self.minDeliveryDate = minDeliveryDate
            self.maxDeliveryDate = maxDeliveryDate
            self.deliveryDescription = deliveryDescription
            self.releaseDate = releaseDate
            self.seller = seller
        }
    }
}

extension Bol.Affiliate.ProductBestOfferResponse.CountryCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NL": .nl
            case "BE": .be
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nl: "NL"
        case .be: "BE"
        case .other(let value): value
        }
    }
}

extension Bol.Affiliate.ProductBestOfferResponse.Condition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BAD": .bad
            case "MODERATE": .moderate
            case "REASONABLE": .reasonable
            case "GOOD": .good
            case "AS_NEW": .asNew
            case "NEW": .new
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bad: "BAD"
        case .moderate: "MODERATE"
        case .reasonable: "REASONABLE"
        case .good: "GOOD"
        case .asNew: "AS_NEW"
        case .new: "NEW"
        case .other(let value): value
        }
    }
}

extension Bol.Affiliate.ProductBestOfferResponse {
    public enum CountryCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case be
        case other(String)
    }
}

extension Bol.Affiliate.ProductBestOfferResponse {
    public enum Condition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bad
        case moderate
        case reasonable
        case good
        case asNew
        case new
        case other(String)
    }
}
