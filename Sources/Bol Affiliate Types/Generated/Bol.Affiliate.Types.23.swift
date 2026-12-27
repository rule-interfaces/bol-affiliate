import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MainProductImage: Hashable, Sendable, JSON.Coded {
        @Named("mimeType")
        public var mimeType: String
        public var width: Int64
        public var height: Int64
        public var url: String

        public init(mimeType: String, width: Int64, height: Int64, url: String) {
            self.mimeType = mimeType
            self.width = width
            self.height = height
            self.url = url
        }
    }
}
