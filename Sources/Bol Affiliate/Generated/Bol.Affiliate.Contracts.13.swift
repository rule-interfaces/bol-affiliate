public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolAffiliateContracts.API.Products {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            var popular: BolAffiliateContracts.API.Products.Lists.Popular { get }
        }
    }
}

extension BolAffiliateContracts.API.Products.Lists: HTTP.Interface {}
