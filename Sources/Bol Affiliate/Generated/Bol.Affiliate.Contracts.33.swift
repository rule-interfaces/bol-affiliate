public import Bol_Affiliate_Types

extension Bol.Affiliate.Path {
    public struct BolProduct: Sendable {
        package let contract: BolAffiliateContracts.API
        package let bolProductId: String
    }
}

extension Bol.Affiliate.Path {
    public func bolProduct(_ bolProductId: String) -> Bol.Affiliate.Path.BolProduct { .init(contract: contract, bolProductId: bolProductId) }
}
