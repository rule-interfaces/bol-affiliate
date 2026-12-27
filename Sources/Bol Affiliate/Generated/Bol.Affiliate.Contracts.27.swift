public import Bol_Affiliate_Types
public import Coder
public import GS1_General_Specifications_Standard
public import HTTP
public import HTTP_Router_Reply

extension Bol.Affiliate.Path.Product.Offers {
    public struct Best: Sendable {
        package let contract: BolAffiliateContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Affiliate.Path.Product.Offers {
    public var best: Bol.Affiliate.Path.Product.Offers.Best { .init(contract: contract, ean: ean) }
}

extension Bol.Affiliate.Path.Product.Offers.Best {
    public func get(
        _ query: BolAffiliateContracts.API.Products.Offers.Best.Request.GetQuery,
        _ headers: BolAffiliateContracts.API.Products.Offers.Best.Request.GetHeaders
    ) async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.ProductBestOfferResponse {
        try await self.contract.products.offers.best.get(ean: self.ean, query, headers).body
    }

    public func getReply(
        _ query: BolAffiliateContracts.API.Products.Offers.Best.Request.GetQuery,
        _ headers: BolAffiliateContracts.API.Products.Offers.Best.Request.GetHeaders
    ) async throws(Bol.Affiliate.Failure) -> HTTP.Reply.Message<BolAffiliateContracts.API.Products.Offers.Best.Reply.GetHeaders, Bol.Affiliate.ProductBestOfferResponse> {
        try await self.contract.products.offers.best.get(ean: self.ean, query, headers)
    }
}
