import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductImage: Hashable, Sendable, JSON.Coded {
        public var order: Int64
        @Named("mimeType")
        public var mimeType: String
        public var renditions: [Bol.Affiliate.ImageRendition]

        public init(order: Int64, mimeType: String, renditions: [Bol.Affiliate.ImageRendition]) {
            self.order = order
            self.mimeType = mimeType
            self.renditions = renditions
        }
    }
}
