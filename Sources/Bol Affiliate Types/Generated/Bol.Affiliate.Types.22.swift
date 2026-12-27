import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelevantRefinements: Hashable, Sendable, JSON.Coded {
        public var refinements: [Bol.Affiliate.Refinement]
        @Named("rangeRefinements")
        public var rangeRefinements: [Bol.Affiliate.RangeRefinement]

        public init(refinements: [Bol.Affiliate.Refinement], rangeRefinements: [Bol.Affiliate.RangeRefinement]) {
            self.refinements = refinements
            self.rangeRefinements = rangeRefinements
        }
    }
}
