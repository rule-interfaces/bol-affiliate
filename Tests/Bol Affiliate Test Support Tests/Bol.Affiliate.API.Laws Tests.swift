import Bol_Affiliate
import Bol_Affiliate_Test_Support
import Testing

@Suite struct `Bol.Affiliate.API.Laws Tests` {}

extension `Bol.Affiliate.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Bol.Affiliate.API.Call = .products(.media(.get(.init(ean: .init(text: "0842776106209")))))
        let api = Bol.Affiliate.API(sending: { request in
            guard request.target.reference == "/marketing/catalog/v1/products/0842776106209/media" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"ean":"0842776106209"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Bol.Affiliate.API.router.request(for: call).target.reference == "/marketing/catalog/v1/products/0842776106209/media")
        #expect(try Bol.Affiliate.API.Laws.reads(call))
        #expect(try await Bol.Affiliate.Path(api).product(.init(text: "0842776106209")).media.get().images == nil)
    }
}
