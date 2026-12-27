public import Bol_Affiliate_Types
public import Coder
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_Form
import GS1_General_Specifications_Standard_JSON
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolAffiliateContracts.API.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Media: Media.Interface, Sendable {
        public protocol Interface {
            func get(ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>) async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.ProductMediaResponse
        }
    }
}

extension BolAffiliateContracts.API.Products.Media: HTTP.Interface {}

extension BolAffiliateContracts.API.Products.Media.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "marketing/catalog/v1/products"
        HTTP.Segment.form(Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>.self)
        "media"
    }
}
