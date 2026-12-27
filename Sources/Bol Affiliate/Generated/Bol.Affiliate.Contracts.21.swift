public import Bol_Affiliate_Types

extension Bol.Affiliate.Path {
    public struct Products: Sendable {
        package let contract: BolAffiliateContracts.API
    }
}

extension Bol.Affiliate.Path {
    public var products: Bol.Affiliate.Path.Products { .init(contract: contract) }
}
