import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Affiliate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductSearchResponse: Hashable, Sendable, JSON.Coded {
        public var page: Int64
        @Named("resultsPerPage")
        public var resultsPerPage: Int64
        @Named("totalPages")
        public var totalPages: Int64
        @Named("totalResults")
        public var totalResults: Int64
        public var results: [Bol.Affiliate.ProductResponse]
        @Named("allRelevantCategories")
        public var allRelevantCategories: [Bol.Affiliate.ProductCategoryTree]?
        @Named("allRelevantRefinements")
        public var allRelevantRefinements: Bol.Affiliate.RelevantRefinements?

        public init(
            page: Int64,
            resultsPerPage: Int64,
            totalPages: Int64,
            totalResults: Int64,
            results: [Bol.Affiliate.ProductResponse],
            allRelevantCategories: [Bol.Affiliate.ProductCategoryTree]? = nil,
            allRelevantRefinements: Bol.Affiliate.RelevantRefinements? = nil
        ) {
            self.page = page
            self.resultsPerPage = resultsPerPage
            self.totalPages = totalPages
            self.totalResults = totalResults
            self.results = results
            self.allRelevantCategories = allRelevantCategories
            self.allRelevantRefinements = allRelevantRefinements
        }
    }
}
