public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductRatingDistribution: Hashable, Sendable, JSON.Coded {
        public var rating: Int64
        public var count: Int64

        public init(rating: Int64, count: Int64) {
            self.rating = rating
            self.count = count
        }
    }
}
