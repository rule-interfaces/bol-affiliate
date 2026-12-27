public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolAffiliateContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var promotionReport: BolAffiliateContracts.API.PromotionReport { get }
            var orderReport: BolAffiliateContracts.API.OrderReport { get }
            var commissionReport: BolAffiliateContracts.API.CommissionReport { get }
            var products: BolAffiliateContracts.API.Products { get }
        }
    }
}

extension BolAffiliateContracts.API: HTTP.Interface {}
