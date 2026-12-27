public import Bol_Affiliate_Types
public import Coder
public import GS1_General_Specifications_Standard
public import HTTP
public import HTTP_Router_Reply

extension Bol.Affiliate.Path.Product {
    public struct Variants: Sendable {
        package let contract: BolAffiliateContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Affiliate.Path.Product {
    public var variants: Bol.Affiliate.Path.Product.Variants { .init(contract: contract, ean: ean) }
}

extension Bol.Affiliate.Path.Product.Variants {
    public func get(
        _ query: BolAffiliateContracts.API.Products.Variants.Request.GetQuery,
        _ headers: BolAffiliateContracts.API.Products.Variants.Request.GetHeaders
    ) async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.ProductVariantsResponse {
        try await self.contract.products.variants.get(ean: self.ean, query, headers).body
    }

    public func getReply(
        _ query: BolAffiliateContracts.API.Products.Variants.Request.GetQuery,
        _ headers: BolAffiliateContracts.API.Products.Variants.Request.GetHeaders
    ) async throws(Bol.Affiliate.Failure) -> HTTP.Reply.Message<BolAffiliateContracts.API.Products.Variants.Reply.GetHeaders, Bol.Affiliate.ProductVariantsResponse> {
        try await self.contract.products.variants.get(ean: self.ean, query, headers)
    }
}
