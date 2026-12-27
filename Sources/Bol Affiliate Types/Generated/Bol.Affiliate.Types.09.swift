public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductRecommendationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("recommendedProducts")
        public var recommendedProducts: [Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>]

        public init(recommendedProducts: [Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>]) {
            self.recommendedProducts = recommendedProducts
        }
    }
}
