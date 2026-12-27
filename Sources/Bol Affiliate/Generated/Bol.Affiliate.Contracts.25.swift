public import Bol_Affiliate_Types
public import Coder
public import GS1_General_Specifications_Standard
public import HTTP
public import HTTP_Router_Reply

extension Bol.Affiliate.Path {
    public struct Product: Sendable {
        package let contract: BolAffiliateContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Affiliate.Path {
    public func product(_ ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>) -> Bol.Affiliate.Path.Product { .init(contract: contract, ean: ean) }
}

extension Bol.Affiliate.Path.Product {
    public func get(
        _ query: BolAffiliateContracts.API.Products.Request.GetQuery,
        _ headers: BolAffiliateContracts.API.Products.Request.GetHeaders
    ) async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.ProductResponse {
        try await self.contract.products.get(ean: self.ean, query, headers).body
    }

    public func getReply(
        _ query: BolAffiliateContracts.API.Products.Request.GetQuery,
        _ headers: BolAffiliateContracts.API.Products.Request.GetHeaders
    ) async throws(Bol.Affiliate.Failure) -> HTTP.Reply.Message<BolAffiliateContracts.API.Products.Reply.GetHeaders, Bol.Affiliate.ProductResponse> {
        try await self.contract.products.get(ean: self.ean, query, headers)
    }
}
