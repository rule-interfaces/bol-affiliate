public import Bol_Affiliate_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension BolAffiliateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CommissionReport: CommissionReport.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolAffiliateContracts.API.CommissionReport.Request.GetQuery) async throws(Bol.Affiliate.Failure) -> Bol.Affiliate.CommissionReportResponseV2
        }
    }
}

extension BolAffiliateContracts.API.CommissionReport: HTTP.Interface {}

extension BolAffiliateContracts.API.CommissionReport.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "marketing/affiliate/reports/v2/commission-report"
        HTTP.Query.form(BolAffiliateContracts.API.CommissionReport.Request.GetQuery.self)
    }
}

extension BolAffiliateContracts.API.CommissionReport {
    public enum Request {}
}

extension BolAffiliateContracts.API.CommissionReport.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}
