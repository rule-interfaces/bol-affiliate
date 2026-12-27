public import Bol_Affiliate_Types
public import Coder
public import GS1_General_Specifications_Standard

extension Bol.Affiliate.Path.Product {
    public struct Offers: Sendable {
        package let contract: BolAffiliateContracts.API
        package let ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
    }
}

extension Bol.Affiliate.Path.Product {
    public var offers: Bol.Affiliate.Path.Product.Offers { .init(contract: contract, ean: ean) }
}
