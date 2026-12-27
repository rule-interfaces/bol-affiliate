public import Bol_Affiliate_Types
public import Coder
public import IETF_RFC_3339

extension Bol.Affiliate.Path {
    public struct OrderReport: Sendable {
        package let contract: BolAffiliateContracts.API
    }
}

extension Bol.Affiliate.Path {
    public var orderReport: Bol.Affiliate.Path.OrderReport { .init(contract: contract) }
}

extension Bol.Affiliate.Path.OrderReport {
    public func get(
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
    ) async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.OrderReportResponseV2 {
        try await self.contract.orderReport.get(BolAffiliateContracts.API.OrderReport.Request.GetQuery(startDate: startDate, endDate: endDate))
    }
}
