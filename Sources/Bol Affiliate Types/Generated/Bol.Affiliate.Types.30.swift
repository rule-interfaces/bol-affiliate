public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RangeRefinement: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var min: Double
        public var max: Double
        public var unit: String

        public init(id: String, name: String, min: Double, max: Double, unit: String) {
            self.id = id
            self.name = name
            self.min = min
            self.max = max
            self.unit = unit
        }
    }
}
