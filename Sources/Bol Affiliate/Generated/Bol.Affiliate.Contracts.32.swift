public import Bol_Affiliate_Types
public import Coder
public import GS1_General_Specifications_Standard
public import HTTP
public import HTTP_Router_Reply

extension Bol.Affiliate.Path.Product {
    public struct Recommendations: Sendable {
        package let contract: BolAffiliateContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Affiliate.Path.Product {
    public var recommendations: Bol.Affiliate.Path.Product.Recommendations { .init(contract: contract, ean: ean) }
}

extension Bol.Affiliate.Path.Product.Recommendations {
    public func get() async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.ProductRecommendationsResponse { try await self.contract.products.recommendations.get(ean: self.ean).body }

    public func getReply() async throws(Bol.Affiliate.Failure)
        -> HTTP.Reply.Message<BolAffiliateContracts.API.Products.Recommendations.Reply.GetHeaders, Bol.Affiliate.ProductRecommendationsResponse>
    {
        try await self.contract.products.recommendations.get(ean: self.ean)
    }
}
