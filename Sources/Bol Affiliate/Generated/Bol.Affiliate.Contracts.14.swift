public import Bol_Affiliate_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolAffiliateContracts.API.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ToEan: ToEan.Interface, Sendable {
        public protocol Interface {
            func get(bolProductId: String) async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.ConverterResponse
        }
    }
}

extension BolAffiliateContracts.API.Products.ToEan: HTTP.Interface {}

extension BolAffiliateContracts.API.Products.ToEan.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "marketing/catalog/v1/products"
        \.bolProductId
        "to-ean"
    }
}
