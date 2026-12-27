public import Bol_Affiliate

extension Bol.Affiliate.API {
    public enum Laws {}
}

extension Bol.Affiliate.API.Laws {
    public static func reads(_ call: Bol.Affiliate.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Bol.Affiliate.API.router)
    }
}
