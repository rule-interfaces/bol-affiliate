public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolAffiliateContracts.API.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Offers: Offers.Interface, Sendable {
        public protocol Interface {
            var best: BolAffiliateContracts.API.Products.Offers.Best { get }
        }
    }
}

extension BolAffiliateContracts.API.Products.Offers: HTTP.Interface {}
