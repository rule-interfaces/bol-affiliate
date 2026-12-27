public import Bol_Affiliate_Types
public import Coder
public import GS1_General_Specifications_Standard
public import HTTP
public import HTTP_Router_Reply

extension Bol.Affiliate.Path.Product {
    public struct Categories: Sendable {
        package let contract: BolAffiliateContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Affiliate.Path.Product {
    public var categories: Bol.Affiliate.Path.Product.Categories { .init(contract: contract, ean: ean) }
}

extension Bol.Affiliate.Path.Product.Categories {
    public func get(
        acceptLanguage: BolAffiliateContracts.API.Products.Categories.Request.GetHeaders.Values.AcceptLanguage
    ) async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.ProductCategoriesResponse {
        try await self.contract.products.categories.get(ean: self.ean, BolAffiliateContracts.API.Products.Categories.Request.GetHeaders(acceptLanguage: acceptLanguage)).body
    }

    public func getReply(
        acceptLanguage: BolAffiliateContracts.API.Products.Categories.Request.GetHeaders.Values.AcceptLanguage
    ) async throws(Bol.Affiliate.Failure) -> HTTP.Reply.Message<BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders, Bol.Affiliate.ProductCategoriesResponse> {
        try await self.contract.products.categories.get(ean: self.ean, BolAffiliateContracts.API.Products.Categories.Request.GetHeaders(acceptLanguage: acceptLanguage))
    }
}
