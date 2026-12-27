public import Coder
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductMediaResponse: Hashable, Sendable, JSON.Coded {
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        public var images: [Bol.Affiliate.ProductImage]?

        public init(ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>, images: [Bol.Affiliate.ProductImage]? = nil) {
            self.ean = ean
            self.images = images
        }
    }
}
