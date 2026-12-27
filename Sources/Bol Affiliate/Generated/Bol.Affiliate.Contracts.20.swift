public import Bol_Affiliate_Types
public import Coder
public import IETF_RFC_3339

extension Bol.Affiliate.Path {
    public struct CommissionReport: Sendable {
        package let contract: BolAffiliateContracts.API
    }
}

extension Bol.Affiliate.Path {
    public var commissionReport: Bol.Affiliate.Path.CommissionReport { .init(contract: contract) }
}

extension Bol.Affiliate.Path.CommissionReport {
    public func get(
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
    ) async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.CommissionReportResponseV2 {
        try await self.contract.commissionReport.get(BolAffiliateContracts.API.CommissionReport.Request.GetQuery(startDate: startDate, endDate: endDate))
    }
}
