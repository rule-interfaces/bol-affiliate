public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Seller: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
