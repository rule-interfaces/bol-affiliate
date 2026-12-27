public import Bol_Affiliate_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON

extension BolAffiliateContracts.API.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: BolAffiliateContracts.API.Products.Search.Request.GetQuery,
                _ headers: BolAffiliateContracts.API.Products.Search.Request.GetHeaders
            ) async throws(Bol.Affiliate.Failure) -> HTTP.Reply.Message<BolAffiliateContracts.API.Products.Search.Reply.GetHeaders, Bol.Affiliate.ProductSearchResponse>
        }
    }
}

extension BolAffiliateContracts.API.Products.Search: HTTP.Interface {}

extension BolAffiliateContracts.API.Products.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "marketing/catalog/v1/products/search"
        HTTP.Query.form(BolAffiliateContracts.API.Products.Search.Request.GetQuery.self)
        HTTP.Header.record(BolAffiliateContracts.API.Products.Search.Request.GetHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, BolAffiliateContracts.API.Products.Search.Reply.GetHeaders>, HTTP.Reply.JSON<Bol.Affiliate.ProductSearchResponse.Codec>>,
            Bol.Affiliate.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(BolAffiliateContracts.API.Products.Search.Reply.GetHeaders.self), HTTP.Reply.JSON(Bol.Affiliate.ProductSearchResponse.coder)),
            or: Bol.Affiliate.Failure.refusal
        )
    }
}

extension BolAffiliateContracts.API.Products.Search {
    public enum Request {}
}

extension BolAffiliateContracts.API.Products.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("search-term")
        public var searchTerm: String
        @Named("country-code")
        public var countryCode: BolAffiliateContracts.API.Products.Search.Request.GetQuery.CountryCode
        @Named("category-id")
        public var categoryId: String?
        public var refinement: [String]?
        @Named("range-refinement")
        public var rangeRefinement: [String]?
        public var page: Int64?
        @Named("page-size")
        public var pageSize: Int64?
        public var sort: BolAffiliateContracts.API.Products.Search.Request.GetQuery.Sort?
        @Named("include-relevant-categories")
        public var includeRelevantCategories: Bool?
        @Named("include-relevant-refinements")
        public var includeRelevantRefinements: Bool?
        @Named("include-image")
        public var includeImage: Bool?
        @Named("include-offer")
        public var includeOffer: Bool?
        @Named("include-rating")
        public var includeRating: Bool?

        public init(
            searchTerm: String,
            countryCode: BolAffiliateContracts.API.Products.Search.Request.GetQuery.CountryCode,
            categoryId: String? = nil,
            refinement: [String]? = nil,
            rangeRefinement: [String]? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            sort: BolAffiliateContracts.API.Products.Search.Request.GetQuery.Sort? = nil,
            includeRelevantCategories: Bool? = nil,
            includeRelevantRefinements: Bool? = nil,
            includeImage: Bool? = nil,
            includeOffer: Bool? = nil,
            includeRating: Bool? = nil
        ) {
            self.searchTerm = searchTerm
            self.countryCode = countryCode
            self.categoryId = categoryId
            self.refinement = refinement
            self.rangeRefinement = rangeRefinement
            self.page = page
            self.pageSize = pageSize
            self.sort = sort
            self.includeRelevantCategories = includeRelevantCategories
            self.includeRelevantRefinements = includeRelevantRefinements
            self.includeImage = includeImage
            self.includeOffer = includeOffer
            self.includeRating = includeRating
        }
    }
}

extension BolAffiliateContracts.API.Products.Search.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptLanguage: BolAffiliateContracts.API.Products.Search.Request.GetHeaders.Values.AcceptLanguage

        public init(acceptLanguage: BolAffiliateContracts.API.Products.Search.Request.GetHeaders.Values.AcceptLanguage) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension BolAffiliateContracts.API.Products.Search {
    public enum Reply {}
}

extension BolAffiliateContracts.API.Products.Search.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentLanguage: BolAffiliateContracts.API.Products.Search.Reply.GetHeaders.Values.ContentLanguage?
        public var cacheControl: String?

        public init(contentLanguage: BolAffiliateContracts.API.Products.Search.Reply.GetHeaders.Values.ContentLanguage? = nil, cacheControl: String? = nil) {
            self.contentLanguage = contentLanguage
            self.cacheControl = cacheControl
        }
    }
}

extension BolAffiliateContracts.API.Products.Search.Request.GetQuery.CountryCode {
    public var description: String { rawValue }
}

extension BolAffiliateContracts.API.Products.Search.Request.GetQuery.Sort {
    public var description: String { rawValue }
}

extension BolAffiliateContracts.API.Products.Search.Request.GetQuery {
    public enum CountryCode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nl = "NL"
        case be = "BE"
    }
}

extension BolAffiliateContracts.API.Products.Search.Request.GetQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case relevance = "RELEVANCE"
        case popularity = "POPULARITY"
        case priceAsc = "PRICE_ASC"
        case priceDesc = "PRICE_DESC"
        case releaseDate = "RELEASE_DATE"
        case rating = "RATING"
    }
}

extension BolAffiliateContracts.API.Products.Search.Request.GetHeaders.Values.AcceptLanguage {
    public var description: String { rawValue }
}

extension BolAffiliateContracts.API.Products.Search.Request.GetHeaders.Values {
    public enum AcceptLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nl
        case fr
        case nlNl = "nl-NL"
        case nlBe = "nl-BE"
        case frBe = "fr-BE"
    }
}

extension BolAffiliateContracts.API.Products.Search.Request.GetHeaders {
    public static var names: [String] { ["Accept-Language"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptLanguage: values.acceptLanguage)
    }

    public var values: Values { .init(acceptLanguage: acceptLanguage) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BolAffiliateContracts.API.Products.Search.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Language")
        public var acceptLanguage: BolAffiliateContracts.API.Products.Search.Request.GetHeaders.Values.AcceptLanguage

        public init(acceptLanguage: BolAffiliateContracts.API.Products.Search.Request.GetHeaders.Values.AcceptLanguage) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension BolAffiliateContracts.API.Products.Search.Reply.GetHeaders.Values.ContentLanguage {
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

extension BolAffiliateContracts.API.Products.Search.Reply.GetHeaders.Values {
    public enum ContentLanguage: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case fr
        case nlNl
        case nlBe
        case frBe
        case other(String)
    }
}

extension BolAffiliateContracts.API.Products.Search.Reply.GetHeaders {
    public static var names: [String] { ["Content-Language", "Cache-Control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentLanguage: values.contentLanguage, cacheControl: values.cacheControl)
    }

    public var values: Values { .init(contentLanguage: contentLanguage, cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BolAffiliateContracts.API.Products.Search.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Language")
        public var contentLanguage: BolAffiliateContracts.API.Products.Search.Reply.GetHeaders.Values.ContentLanguage?
        @Named("Cache-Control")
        public var cacheControl: String?

        public init(contentLanguage: BolAffiliateContracts.API.Products.Search.Reply.GetHeaders.Values.ContentLanguage? = nil, cacheControl: String? = nil) {
            self.contentLanguage = contentLanguage
            self.cacheControl = cacheControl
        }
    }
}
