#if HTTPClient
    import Bol_Affiliate
    import Bol_Affiliate_HTTP_Client
    import Byte
    import Clock_Concurrency
    import HTTP
    import HTTP_Client
    import IETF_RFC_6749
    import IETF_RFC_9110
    import Testing
    import Time

    @Suite struct `Bol.Affiliate.Client Tests` {}

    extension `Bol.Affiliate.Client Tests` {
        actor Desk {
            private(set) var tokens = 0
            private(set) var asked: [(address: Swift.String, authorization: [Swift.String], body: Swift.String)] = []

            func answer(_ request: IETF.RFC.`9110`.Message.Request<[Byte]>) -> IETF.RFC.`9110`.Message.Response<[Byte]> {
                let address = request.target.reference ?? ""
                let body = Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                asked.append((address, request.headers[.authorization].map(\.text), body))
                let reply: Swift.String
                if address.hasPrefix("https://login.bol.com/token") {
                    tokens += 1
                    reply = #"{"access_token":"token\#(tokens)","token_type":"Bearer","expires_in":299,"scope":"affiliate"}"#
                } else {
                    reply = #"{"ean":"0842776106209"}"#
                }
                return .init(status: .ok, content: reply.utf8.map(Byte.init(bitPattern:)))
            }
        }

        static func client(_ desk: Desk, wall: Clock.Wall) throws -> Bol.Affiliate.Path {
            let network = HTTP.Client.answered { request in await desk.answer(request) }
            let login = try Bol.OAuth(
                as: try .init("client"),
                secret: OAuth.Hidden(try .init("secret")),
                over: network,
                wall: wall
            )
            return Bol.Affiliate.Path(Bol.Affiliate.API(over: login.client(at: Bol.Affiliate.origin)))
        }

        @Test
        func `calls that wait together ask for one token and send it`() async throws {
            let desk = Desk()
            let api = try Self.client(desk, wall: Clock.Wall(fixed: Time.Instant(secondsSinceUnixEpoch: 0)))

            try await withThrowingTaskGroup(of: Void.self) { group in
                for _ in 0..<8 {
                    group.addTask { _ = try await api.product(.init(text: "0842776106209")).media.get() }
                }
                try await group.waitForAll()
            }

            let asked = await desk.asked
            let token = asked.filter { $0.address.hasPrefix("https://login.bol.com/token") }
            #expect(token.count == 1)
            #expect(token.first?.body == "grant_type=client_credentials")
            #expect(token.first?.authorization == ["Basic Y2xpZW50OnNlY3JldA=="])
            let calls = asked.filter { !$0.address.hasPrefix("https://login.bol.com/") }
            #expect(calls.count == 8)
            #expect(calls.allSatisfy { $0.authorization == ["Bearer token1"] })
            #expect(calls.allSatisfy { $0.address.hasSuffix("/marketing/catalog/v1/products/0842776106209/media") })
        }

        @Test
        func `a token near its end is asked for again`() async throws {
            let desk = Desk()
            let clock = Clock.Test()
            let api = try Self.client(desk, wall: Clock.Wall { clock.now.underlying })

            _ = try await api.product(.init(text: "0842776106209")).media.get()
            await clock.advance(by: .seconds(200))
            _ = try await api.product(.init(text: "0842776106209")).media.get()
            #expect(await desk.tokens == 1)

            await clock.advance(by: .seconds(50))
            _ = try await api.product(.init(text: "0842776106209")).media.get()
            #expect(await desk.tokens == 2)
        }
    }
#endif
