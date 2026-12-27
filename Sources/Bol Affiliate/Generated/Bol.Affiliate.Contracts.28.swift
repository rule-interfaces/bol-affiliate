public import Bol_Affiliate_Types
public import Coder
public import GS1_General_Specifications_Standard

extension Bol.Affiliate.Path.Product {
    public struct Media: Sendable {
        package let contract: BolAffiliateContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Affiliate.Path.Product {
    public var media: Bol.Affiliate.Path.Product.Media { .init(contract: contract, ean: ean) }
}

extension Bol.Affiliate.Path.Product.Media {
    public func get() async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.ProductMediaResponse { try await self.contract.products.media.get(ean: self.ean) }
}
