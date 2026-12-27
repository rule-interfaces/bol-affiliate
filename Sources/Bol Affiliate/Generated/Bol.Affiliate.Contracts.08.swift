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

extension BolAffiliateContracts.API.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            func get(
                ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
                _ headers: BolAffiliateContracts.API.Products.Categories.Request.GetHeaders
            ) async throws(Bol.Affiliate.Failure) -> HTTP.Reply.Message<BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders, Bol.Affiliate.ProductCategoriesResponse>
        }
    }
}

extension BolAffiliateContracts.API.Products.Categories: HTTP.Interface {}

extension BolAffiliateContracts.API.Products.Categories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "marketing/catalog/v1/products"
        HTTP.Segment.form(Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>.self)
        "categories"
        HTTP.Header.record(BolAffiliateContracts.API.Products.Categories.Request.GetHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders>, HTTP.Reply.JSON<Bol.Affiliate.ProductCategoriesResponse.Codec>>,
            Bol.Affiliate.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders.self), HTTP.Reply.JSON(Bol.Affiliate.ProductCategoriesResponse.coder)),
            or: Bol.Affiliate.Failure.refusal
        )
    }
}

extension BolAffiliateContracts.API.Products.Categories {
    public enum Request {}
}

extension BolAffiliateContracts.API.Products.Categories.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var acceptLanguage: BolAffiliateContracts.API.Products.Categories.Request.GetHeaders.Values.AcceptLanguage

        public init(acceptLanguage: BolAffiliateContracts.API.Products.Categories.Request.GetHeaders.Values.AcceptLanguage) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension BolAffiliateContracts.API.Products.Categories {
    public enum Reply {}
}

extension BolAffiliateContracts.API.Products.Categories.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentLanguage: BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders.Values.ContentLanguage?

        public init(contentLanguage: BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders.Values.ContentLanguage? = nil) {
            self.contentLanguage = contentLanguage
        }
    }
}

extension BolAffiliateContracts.API.Products.Categories.Request.GetHeaders.Values.AcceptLanguage {
    public var description: String { rawValue }
}

extension BolAffiliateContracts.API.Products.Categories.Request.GetHeaders.Values {
    public enum AcceptLanguage: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nl
        case fr
        case nlNl = "nl-NL"
        case nlBe = "nl-BE"
        case frBe = "fr-BE"
    }
}

extension BolAffiliateContracts.API.Products.Categories.Request.GetHeaders {
    public static var names: [String] { ["Accept-Language"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(acceptLanguage: values.acceptLanguage)
    }

    public var values: Values { .init(acceptLanguage: acceptLanguage) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BolAffiliateContracts.API.Products.Categories.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Accept-Language")
        public var acceptLanguage: BolAffiliateContracts.API.Products.Categories.Request.GetHeaders.Values.AcceptLanguage

        public init(acceptLanguage: BolAffiliateContracts.API.Products.Categories.Request.GetHeaders.Values.AcceptLanguage) {
            self.acceptLanguage = acceptLanguage
        }
    }
}

extension BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders.Values.ContentLanguage {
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

extension BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders.Values {
    public enum ContentLanguage: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case fr
        case nlNl
        case nlBe
        case frBe
        case other(String)
    }
}

extension BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders {
    public static var names: [String] { ["Content-Language"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentLanguage: values.contentLanguage)
    }

    public var values: Values { .init(contentLanguage: contentLanguage) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Language")
        public var contentLanguage: BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders.Values.ContentLanguage?

        public init(contentLanguage: BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders.Values.ContentLanguage? = nil) {
            self.contentLanguage = contentLanguage
        }
    }
}
