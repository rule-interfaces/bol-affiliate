public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductRatingResponse: Hashable, Sendable, JSON.Coded {
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        @Named("averageRating")
        public var averageRating: Double
        public var ratings: [Bol.Affiliate.ProductRatingDistribution]

        public init(ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>, averageRating: Double, ratings: [Bol.Affiliate.ProductRatingDistribution]) {
            self.ean = ean
            self.averageRating = averageRating
            self.ratings = ratings
        }
    }
}
