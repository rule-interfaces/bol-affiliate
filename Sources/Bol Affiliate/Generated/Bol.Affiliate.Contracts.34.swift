public import Bol_Affiliate_Types

extension Bol.Affiliate.Path.BolProduct {
    public struct ToEan: Sendable {
        package let contract: BolAffiliateContracts.API
        package let bolProductId: String
    }
}

extension Bol.Affiliate.Path.BolProduct {
    public var toEan: Bol.Affiliate.Path.BolProduct.ToEan { .init(contract: contract, bolProductId: bolProductId) }
}

extension Bol.Affiliate.Path.BolProduct.ToEan {
    public func get() async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.ConverterResponse { try await self.contract.products.toEan.get(bolProductId: self.bolProductId) }
}
