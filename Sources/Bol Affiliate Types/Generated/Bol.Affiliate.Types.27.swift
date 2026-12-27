public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageRendition: Hashable, Sendable, JSON.Coded {
        public var width: Int64
        public var height: Int64
        public var url: String

        public init(width: Int64, height: Int64, url: String) {
            self.width = width
            self.height = height
            self.url = url
        }
    }
}
