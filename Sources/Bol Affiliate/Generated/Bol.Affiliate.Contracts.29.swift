public import Bol_Affiliate_Types
public import Coder
public import GS1_General_Specifications_Standard
public import HTTP
public import HTTP_Router_Reply

extension Bol.Affiliate.Path.Product {
    public struct Ratings: Sendable {
        package let contract: BolAffiliateContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Affiliate.Path.Product {
    public var ratings: Bol.Affiliate.Path.Product.Ratings { .init(contract: contract, ean: ean) }
}

extension Bol.Affiliate.Path.Product.Ratings {
    public func get() async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.ProductRatingResponse { try await self.contract.products.ratings.get(ean: self.ean).body }

    public func getReply() async throws(Bol.Affiliate.Failure) -> HTTP.Reply.Message<BolAffiliateContracts.API.Products.Ratings.Reply.GetHeaders, Bol.Affiliate.ProductRatingResponse> {
        try await self.contract.products.ratings.get(ean: self.ean)
    }
}
