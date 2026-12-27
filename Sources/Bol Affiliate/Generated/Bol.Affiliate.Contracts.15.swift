public import Bol_Affiliate_Types
public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_Form
import GS1_General_Specifications_Standard_JSON
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON

extension BolAffiliateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            var offers: BolAffiliateContracts.API.Products.Offers { get }
            var media: BolAffiliateContracts.API.Products.Media { get }
            var ratings: BolAffiliateContracts.API.Products.Ratings { get }
            var categories: BolAffiliateContracts.API.Products.Categories { get }
            var variants: BolAffiliateContracts.API.Products.Variants { get }
            var recommendations: BolAffiliateContracts.API.Products.Recommendations { get }
            var search: BolAffiliateContracts.API.Products.Search { get }
            var lists: BolAffiliateContracts.API.Products.Lists { get }
            var toEan: BolAffiliateContracts.API.Products.ToEan { get }
            func get(
                ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
                _ query: BolAffiliateContracts.API.Products.Request.GetQuery,
                _ headers: BolAffiliateContracts.API.Products.Request.GetHeaders
            ) async throws(Bol.Affiliate.Failure) -> HTTP.Reply.Message<BolAffiliateContracts.API.Products.Reply.GetHeaders, Bol.Affiliate.ProductResponse>
        }
    }
}

extension BolAffiliateContracts.API.Products: HTTP.Interface {}

extension BolAffiliateContracts.API.Products.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("marketing/catalog/v1/products/search")
        "marketing/catalog/v1/products"
        HTTP.Segment.form(Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>.self)
        HTTP.Query.form(BolAffiliateContracts.API.Products.Request.GetQuery.self)
        HTTP.Header.record(BolAffiliateContracts.API.Products.Request.GetHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, BolAffiliateContracts.API.Products.Reply.GetHeaders>, HTTP.Reply.JSON<Bol.Affiliate.ProductResponse.Codec>>,
            Bol.Affiliate.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(BolAffiliateContracts.API.Products.Reply.GetHeaders.self), HTTP.Reply.JSON(Bol.Affiliate.ProductResponse.coder)), or: Bol.Affiliate.Failure.refusal)
    }
}

extension BolAffiliateContracts.API.Products {
    public enum Request {}
}

extension BolAffiliateContracts.API.Products.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("country-code")
        public var countryCode: BolAffiliateContracts.API.Products.Request.GetQuery.CountryCode
        @Named("include-specifications")
        public var includeSpecifications: Bool?
        @Named("include-image")
        public var includeImage: Bool?
        @Named("include-offer")
        public var includeOffer: Bool?
        @Named("include-rating")
        public var includeRating: Bool?

        public init(
            countryCode: BolAffiliateContracts.API.Products.Request.GetQuery.CountryCode,
            includeSpecifications: Bool? = nil,
            includeImage: Bool? = nil,
            includeOffer: Bool? = nil,
            includeRating: Bool? = nil
        ) {
            self.countryCode = countryCode
            self.includeSpecifications = includeSpecifications
            self.includeImage = includeImage
            self.includeOffer = includeOffer
            self.includeRating = includeRating
        }
    }
}

extension BolAffiliateContracts.API.Products.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptLanguage: BolAffiliateContracts.API.Products.Request.GetHeaders.Values.AcceptLanguage

        public init(acceptLanguage: BolAffiliateContracts.API.Products.Request.GetHeaders.Values.AcceptLanguage) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension BolAffiliateContracts.API.Products {
    public enum Reply {}
}

extension BolAffiliateContracts.API.Products.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentLanguage: BolAffiliateContracts.API.Products.Reply.GetHeaders.Values.ContentLanguage?
        public var cacheControl: String?

        public init(contentLanguage: BolAffiliateContracts.API.Products.Reply.GetHeaders.Values.ContentLanguage? = nil, cacheControl: String? = nil) {
            self.contentLanguage = contentLanguage
            self.cacheControl = cacheControl
        }
    }
}

extension BolAffiliateContracts.API.Products.Request.GetQuery.CountryCode {
    public var description: String { rawValue }
}

extension BolAffiliateContracts.API.Products.Request.GetQuery {
    public enum CountryCode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nl = "NL"
        case be = "BE"
    }
}

extension BolAffiliateContracts.API.Products.Request.GetHeaders.Values.AcceptLanguage {
    public var description: String { rawValue }
}

extension BolAffiliateContracts.API.Products.Request.GetHeaders.Values {
    public enum AcceptLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nl
        case fr
        case nlNl = "nl-NL"
        case nlBe = "nl-BE"
        case frBe = "fr-BE"
    }
}

extension BolAffiliateContracts.API.Products.Request.GetHeaders {
    public static var names: [String] { ["Accept-Language"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptLanguage: values.acceptLanguage)
    }

    public var values: Values { .init(acceptLanguage: acceptLanguage) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BolAffiliateContracts.API.Products.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Language")
        public var acceptLanguage: BolAffiliateContracts.API.Products.Request.GetHeaders.Values.AcceptLanguage

        public init(acceptLanguage: BolAffiliateContracts.API.Products.Request.GetHeaders.Values.AcceptLanguage) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension BolAffiliateContracts.API.Products.Reply.GetHeaders.Values.ContentLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nl": .nl
            case "fr": .fr
            case "nl-NL": .nlNl
            case "nl-BE": .nlBe
            case "fr-BE": .frBe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nl: "nl"
        case .fr: "fr"
        case .nlNl: "nl-NL"
        case .nlBe: "nl-BE"
        case .frBe: "fr-BE"
        case .other(let value): value
        }
    }
}

extension BolAffiliateContracts.API.Products.Reply.GetHeaders.Values {
    public enum ContentLanguage: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case fr
        case nlNl
        case nlBe
        case frBe
        case other(String)
    }
}

extension BolAffiliateContracts.API.Products.Reply.GetHeaders {
    public static var names: [String] { ["Content-Language", "Cache-Control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentLanguage: values.contentLanguage, cacheControl: values.cacheControl)
    }

    public var values: Values { .init(contentLanguage: contentLanguage, cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BolAffiliateContracts.API.Products.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Language")
        public var contentLanguage: BolAffiliateContracts.API.Products.Reply.GetHeaders.Values.ContentLanguage?
        @Named("Cache-Control")
        public var cacheControl: String?

        public init(contentLanguage: BolAffiliateContracts.API.Products.Reply.GetHeaders.Values.ContentLanguage? = nil, cacheControl: String? = nil) {
            self.contentLanguage = contentLanguage
            self.cacheControl = cacheControl
        }
    }
}
