import Bol_Affiliate
import Byte
import GS1_General_Specifications_Standard
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Bol.Affiliate.API Tests` {}

extension `Bol.Affiliate.API Tests` {
    static let ean = "0842776106209"

    static func bytes(_ text: Swift.String) -> [Byte] { text.utf8.map(Byte.init(bitPattern:)) }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Bol.Affiliate.Path {
        Bol.Affiliate.Path(
            Bol.Affiliate.API(sending: { _ in HTTP.Router.Response(status: status, headers: [], content: Self.bytes(body)) })
        )
    }

    @Test
    func `a product is asked for at its address with the language and country`() async throws {
        let api = Bol.Affiliate.Path(
            Bol.Affiliate.API(sending: { request in
                guard request.method == .get, request.content == nil,
                    request.target.reference == "/marketing/catalog/v1/products/\(Self.ean)?country-code=NL&include-offer=true",
                    request.headers[.acceptLanguage].map(\.text) == ["nl"]
                else { return HTTP.Router.Response(status: .badRequest) }
                let body =
                    #"{"ean":"\#(Self.ean)","bolProductId":"9200000099487092","url":"https://www.bol.com/nl/p/1","gpc":[{"level":"CHUNK","name":"Led-strip"}],"rating":4.55,"offer":{"price":6.99}}"#
                return HTTP.Router.Response(status: .ok, headers: [], content: Self.bytes(body))
            })
        )
        let product = try await api.product(.init(text: Self.ean)).get(
            .init(countryCode: .nl, includeOffer: true),
            .init(acceptLanguage: .nl)
        )

        #expect(product.ean.value == (try GS1.GeneralSpecificationsStandard.GTIN(Self.ean)))
        #expect(product.offer?.price == 6.99)
        #expect(product.gpc.first?.level == .chunk)
    }

    @Test
    func `an EAN that is no number stays readable as it was sent`() async throws {
        let api = Self.answering(.ok, #"{"ean":"0842776106208"}"#)
        let found = try await api.bolProduct("9200000099487092").toEan.get()

        #expect(found.ean.text == "0842776106208")
        #expect(found.ean.value == nil)
    }

    @Test
    func `an offer keeps a time without seconds as it was sent`() async throws {
        let body =
            #"{"ean":"\#(Self.ean)","countryCode":"NL","condition":"NEW","isPreOrder":false,"price":6.99,"url":"https://www.bol.com/nl/p/1","ultimateOrderTime":"23:59","maxDeliveryDate":"2023-08-18"}"#
        let offer = try await Self.answering(.ok, body).product(.init(text: Self.ean)).offers.best.get(.init(countryCode: .nl), .init(acceptLanguage: .nl))

        #expect(offer.ultimateOrderTime == "23:59")
        #expect(offer.maxDeliveryDate?.text == "2023-08-18")
    }

    static func members(_ text: Swift.String) throws -> [Swift.String: JSON] {
        let bytes = Self.bytes(text)
        return Dictionary(uniqueKeysWithValues: (try JSON.coder.parse(bytes.span).object ?? []).map { ($0.key, $0.value) })
    }

    @Test
    func `an offer with the examples of the description is written back as it was read`() throws {
        let example =
            #"{"ean":"0842776106209","countryCode":"NL","condition":"NEW","isPreOrder":false,"price":6.99,"strikethroughPrice":9.45,"ultimateOrderTime":"23:59","minDeliveryDate":"2023-08-17","maxDeliveryDate":"2023-08-18","deliveryDescription":"Op voorraad. Voor 23:59 besteld, morgen in huis","url":"https://www.bol.com/nl/p/1","releaseDate":"2023-10-28","seller":{"name":"bol"}}"#
        let offer = try Bol.Affiliate.ProductBestOfferResponse.coder.parse(json: try JSON.coder.parse(Self.bytes(example).span))
        let written = try Bol.Affiliate.ProductBestOfferResponse.coder.json(offer)

        #expect(written.object.map { Dictionary(uniqueKeysWithValues: $0.map { ($0.key, $0.value) }) } == (try Self.members(example)))
    }

    @Test
    func `the orders report is asked for between two days`() async throws {
        let api = Bol.Affiliate.Path(
            Bol.Affiliate.API(sending: { request in
                guard request.target.reference == "/marketing/affiliate/reports/v2/order-report?startDate=2022-10-10&endDate=2022-10-11" else {
                    return HTTP.Router.Response(status: .badRequest)
                }
                return HTTP.Router.Response(status: .ok, headers: [], content: Self.bytes(#"{"items":[]}"#))
            })
        )
        let report = try await api.orderReport.get(startDate: .init(text: "2022-10-10"), endDate: .init(text: "2022-10-11"))

        #expect(report.items?.isEmpty == true)
    }

    @Test
    func `a refusal gives bol's title, detail and violations`() async {
        let body =
            #"{"type":"/problems/validation-failed","title":"Your request parameters didn't validate.","status":400,"detail":"The EAN is not in the correct format.","violations":[{"name":"ean","reason":"The EAN must contain 13 characters."}]}"#
        let api = Self.answering(.badRequest, body)

        await #expect(
            throws: Bol.Affiliate.Failure.refused(
                .badRequest,
                title: "Your request parameters didn't validate.",
                detail: "The EAN is not in the correct format.",
                violations: [.init(name: "ean", reason: "The EAN must contain 13 characters.")]
            )
        ) {
            _ = try await api.product(.init(text: Self.ean)).media.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Bol.Affiliate.Failure.refused(.forbidden, title: "Forbidden", detail: nil, violations: [])
        var response = HTTP.Router.Response(status: .ok)
        try Bol.Affiliate.Failure.refusal.serialize(failure, into: &response)

        #expect(try Bol.Affiliate.Failure.refusal.parse(&response) == failure)
    }
}
