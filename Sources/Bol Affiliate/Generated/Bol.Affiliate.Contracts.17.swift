public import Bol_Affiliate_Types

extension Bol.Affiliate {
    public struct Path: Sendable {
        package let contract: BolAffiliateContracts.API

        public init(_ api: BolAffiliateContracts.API) { contract = api }
    }
}
