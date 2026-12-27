public import Bol_Affiliate_Types
public import Coder
public import IETF_RFC_3339

extension Bol.Affiliate.Path {
    public struct PromotionReport: Sendable {
        package let contract: BolAffiliateContracts.API
    }
}

extension Bol.Affiliate.Path {
    public var promotionReport: Bol.Affiliate.Path.PromotionReport { .init(contract: contract) }
}

extension Bol.Affiliate.Path.PromotionReport {
    public func get(
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
    ) async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.PromotionReportResponseV2 {
        try await self.contract.promotionReport.get(BolAffiliateContracts.API.PromotionReport.Request.GetQuery(startDate: startDate, endDate: endDate))
    }
}
