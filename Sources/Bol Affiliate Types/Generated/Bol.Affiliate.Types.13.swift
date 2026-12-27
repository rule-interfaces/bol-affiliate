public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductResponse: Hashable, Sendable, JSON.Coded {
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        @Named("bolProductId")
        public var bolProductId: String
        public var url: String
        public var gpc: [Bol.Affiliate.ProductGpc]
        public var title: String?
        public var description: String?
        public var image: Bol.Affiliate.MainProductImage?
        public var rating: Double?
        public var offer: Bol.Affiliate.ProductOffer?
        @Named("specificationGroups")
        public var specificationGroups: [Bol.Affiliate.ProductSpecificationGroup]?

        public init(
            ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
            bolProductId: String,
            url: String,
            gpc: [Bol.Affiliate.ProductGpc],
            title: String? = nil,
            description: String? = nil,
            image: Bol.Affiliate.MainProductImage? = nil,
            rating: Double? = nil,
            offer: Bol.Affiliate.ProductOffer? = nil,
            specificationGroups: [Bol.Affiliate.ProductSpecificationGroup]? = nil
        ) {
            self.ean = ean
            self.bolProductId = bolProductId
            self.url = url
            self.gpc = gpc
            self.title = title
            self.description = description
            self.image = image
            self.rating = rating
            self.offer = offer
            self.specificationGroups = specificationGroups
        }
    }
}
