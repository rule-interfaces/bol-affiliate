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
    public struct Ratings: Ratings.Interface, Sendable {
        public protocol Interface {
            func get(
                ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
            ) async throws(Bol.Affiliate.Failure) -> HTTP.Reply.Message<BolAffiliateContracts.API.Products.Ratings.Reply.GetHeaders, Bol.Affiliate.ProductRatingResponse>
        }
    }
}

extension BolAffiliateContracts.API.Products.Ratings: HTTP.Interface {}

extension BolAffiliateContracts.API.Products.Ratings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "marketing/catalog/v1/products"
        HTTP.Segment.form(Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>.self)
        "ratings"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, BolAffiliateContracts.API.Products.Ratings.Reply.GetHeaders>, HTTP.Reply.JSON<Bol.Affiliate.ProductRatingResponse.Codec>>,
            Bol.Affiliate.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(BolAffiliateContracts.API.Products.Ratings.Reply.GetHeaders.self), HTTP.Reply.JSON(Bol.Affiliate.ProductRatingResponse.coder)),
            or: Bol.Affiliate.Failure.refusal
        )
    }
}

extension BolAffiliateContracts.API.Products.Ratings {
    public enum Reply {}
}

extension BolAffiliateContracts.API.Products.Ratings.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension BolAffiliateContracts.API.Products.Ratings.Reply.GetHeaders {
    public static var names: [String] { ["Cache-Control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl)
    }

    public var values: Values { .init(cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension BolAffiliateContracts.API.Products.Ratings.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cache-Control")
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}
