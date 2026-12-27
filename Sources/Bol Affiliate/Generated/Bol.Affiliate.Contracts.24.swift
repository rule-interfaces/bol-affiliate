public import Bol_Affiliate_Types
public import HTTP
public import HTTP_Router_Reply

extension Bol.Affiliate.Path.Products.Lists {
    public struct Popular: Sendable {
        package let contract: BolAffiliateContracts.API
    }
}

extension Bol.Affiliate.Path.Products.Lists {
    public var popular: Bol.Affiliate.Path.Products.Lists.Popular { .init(contract: contract) }
}

extension Bol.Affiliate.Path.Products.Lists.Popular {
    public func get(
        _ query: BolAffiliateContracts.API.Products.Lists.Popular.Request.GetQuery,
        _ headers: BolAffiliateContracts.API.Products.Lists.Popular.Request.GetHeaders
    ) async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.ProductListResponse {
        try await self.contract.products.lists.popular.get(query, headers).body
    }

    public func getReply(
        _ query: BolAffiliateContracts.API.Products.Lists.Popular.Request.GetQuery,
        _ headers: BolAffiliateContracts.API.Products.Lists.Popular.Request.GetHeaders
    ) async throws(Bol.Affiliate.Failure) -> HTTP.Reply.Message<BolAffiliateContracts.API.Products.Lists.Popular.Reply.GetHeaders, Bol.Affiliate.ProductListResponse> {
        try await self.contract.products.lists.popular.get(query, headers)
    }
}
