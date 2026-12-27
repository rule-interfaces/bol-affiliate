public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductSpecification: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var values: [String]

        public init(key: String, name: String, values: [String]) {
            self.key = key
            self.name = name
            self.values = values
        }
    }
}
