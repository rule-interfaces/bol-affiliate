public import Bol_Affiliate_Types
public import HTTP
public import HTTP_Router_Reply

extension Bol.Affiliate.Path.Products {
    public struct Search: Sendable {
        package let contract: BolAffiliateContracts.API
    }
}

extension Bol.Affiliate.Path.Products {
    public var search: Bol.Affiliate.Path.Products.Search { .init(contract: contract) }
}

extension Bol.Affiliate.Path.Products.Search {
    public func get(
        _ query: BolAffiliateContracts.API.Products.Search.Request.GetQuery,
        _ headers: BolAffiliateContracts.API.Products.Search.Request.GetHeaders
    ) async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.ProductSearchResponse {
        try await self.contract.products.search.get(query, headers).body
    }

    public func getReply(
        _ query: BolAffiliateContracts.API.Products.Search.Request.GetQuery,
        _ headers: BolAffiliateContracts.API.Products.Search.Request.GetHeaders
    ) async throws(Bol.Affiliate.Failure) -> HTTP.Reply.Message<BolAffiliateContracts.API.Products.Search.Reply.GetHeaders, Bol.Affiliate.ProductSearchResponse> {
        try await self.contract.products.search.get(query, headers)
    }
}
