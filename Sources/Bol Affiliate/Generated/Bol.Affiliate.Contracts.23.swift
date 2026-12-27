public import Bol_Affiliate_Types

extension Bol.Affiliate.Path.Products {
    public struct Lists: Sendable {
        package let contract: BolAffiliateContracts.API
    }
}

extension Bol.Affiliate.Path.Products {
    public var lists: Bol.Affiliate.Path.Products.Lists { .init(contract: contract) }
}
