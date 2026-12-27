public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductGpc: Hashable, Sendable, JSON.Coded {
        public var level: Bol.Affiliate.ProductGpc.Level
        public var name: String

        public init(level: Bol.Affiliate.ProductGpc.Level, name: String) {
            self.level = level
            self.name = name
        }
    }
}

extension Bol.Affiliate.ProductGpc.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEGMENT": .segment
            case "CHUNK": .chunk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .segment: "SEGMENT"
        case .chunk: "CHUNK"
        case .other(let value): value
        }
    }
}

extension Bol.Affiliate.ProductGpc {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case segment
        case chunk
        case other(String)
    }
}
