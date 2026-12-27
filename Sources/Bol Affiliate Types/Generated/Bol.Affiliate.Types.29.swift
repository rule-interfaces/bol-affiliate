public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refinement: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var values: [Bol.Affiliate.RefinementValue]

        public init(name: String, values: [Bol.Affiliate.RefinementValue]) {
            self.name = name
            self.values = values
        }
    }
}
