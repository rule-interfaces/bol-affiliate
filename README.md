# bol-affiliate

An unofficial interface for the bol API. Not affiliated with or endorsed by bol.

bol's affiliate APIs as Swift contracts and types. Independent of bol.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/bol-affiliate", branch: "main")`
- `.product(name: "Bol Affiliate", package: "bol-affiliate")`
- `.product(name: "Bol Affiliate HTTP Client", package: "bol-affiliate")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Bol Affiliate Test Support", package: "bol-affiliate")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Bol Affiliate` (library)
- `Bol Affiliate HTTP Client` (library)
- `Bol Affiliate Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Bol_Affiliate

- `Bol.Affiliate.API` (typealias)
- `Bol.Affiliate.Path` (struct)
- `Bol.Affiliate.Path.BolProduct` (struct)
- `Bol.Affiliate.Path.BolProduct.ToEan` (struct)
- `Bol.Affiliate.Path.CommissionReport` (struct)
- `Bol.Affiliate.Path.OrderReport` (struct)
- `Bol.Affiliate.Path.Product` (struct)
- `Bol.Affiliate.Path.Product.Categories` (struct)
- `Bol.Affiliate.Path.Product.Media` (struct)
- `Bol.Affiliate.Path.Product.Offers` (struct)
- `Bol.Affiliate.Path.Product.Offers.Best` (struct)
- `Bol.Affiliate.Path.Product.Ratings` (struct)
- `Bol.Affiliate.Path.Product.Recommendations` (struct)
- `Bol.Affiliate.Path.Product.Variants` (struct)
- `Bol.Affiliate.Path.Products` (struct)
- `Bol.Affiliate.Path.Products.Lists` (struct)
- `Bol.Affiliate.Path.Products.Lists.Popular` (struct)
- `Bol.Affiliate.Path.Products.Search` (struct)
- `Bol.Affiliate.Path.PromotionReport` (struct)
- `BolAffiliateContracts` (enum)
- `BolAffiliateContracts.API` (struct)
- `BolAffiliateContracts.API.CommissionReport` (struct)
- `BolAffiliateContracts.API.CommissionReport.Interface` (protocol)
- `BolAffiliateContracts.API.CommissionReport.Request` (enum)
- `BolAffiliateContracts.API.CommissionReport.Request.GetQuery` (struct)
- `BolAffiliateContracts.API.Interface` (protocol)
- `BolAffiliateContracts.API.OrderReport` (struct)
- `BolAffiliateContracts.API.OrderReport.Interface` (protocol)
- `BolAffiliateContracts.API.OrderReport.Request` (enum)
- `BolAffiliateContracts.API.OrderReport.Request.GetQuery` (struct)
- `BolAffiliateContracts.API.Products` (struct)
- `BolAffiliateContracts.API.Products.Categories` (struct)
- `BolAffiliateContracts.API.Products.Categories.Interface` (protocol)
- `BolAffiliateContracts.API.Products.Categories.Reply` (enum)
- `BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Categories.Reply.GetHeaders.Values.ContentLanguage` (enum)
- `BolAffiliateContracts.API.Products.Categories.Request` (enum)
- `BolAffiliateContracts.API.Products.Categories.Request.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Categories.Request.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Categories.Request.GetHeaders.Values.AcceptLanguage` (enum)
- `BolAffiliateContracts.API.Products.Interface` (protocol)
- `BolAffiliateContracts.API.Products.Lists` (struct)
- `BolAffiliateContracts.API.Products.Lists.Interface` (protocol)
- `BolAffiliateContracts.API.Products.Lists.Popular` (struct)
- `BolAffiliateContracts.API.Products.Lists.Popular.Interface` (protocol)
- `BolAffiliateContracts.API.Products.Lists.Popular.Reply` (enum)
- `BolAffiliateContracts.API.Products.Lists.Popular.Reply.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Lists.Popular.Reply.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Lists.Popular.Reply.GetHeaders.Values.ContentLanguage` (enum)
- `BolAffiliateContracts.API.Products.Lists.Popular.Request` (enum)
- `BolAffiliateContracts.API.Products.Lists.Popular.Request.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Lists.Popular.Request.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Lists.Popular.Request.GetHeaders.Values.AcceptLanguage` (enum)
- `BolAffiliateContracts.API.Products.Lists.Popular.Request.GetQuery` (struct)
- `BolAffiliateContracts.API.Products.Lists.Popular.Request.GetQuery.CountryCode` (enum)
- `BolAffiliateContracts.API.Products.Media` (struct)
- `BolAffiliateContracts.API.Products.Media.Interface` (protocol)
- `BolAffiliateContracts.API.Products.Offers` (struct)
- `BolAffiliateContracts.API.Products.Offers.Best` (struct)
- `BolAffiliateContracts.API.Products.Offers.Best.Interface` (protocol)
- `BolAffiliateContracts.API.Products.Offers.Best.Reply` (enum)
- `BolAffiliateContracts.API.Products.Offers.Best.Reply.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Offers.Best.Reply.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Offers.Best.Reply.GetHeaders.Values.ContentLanguage` (enum)
- `BolAffiliateContracts.API.Products.Offers.Best.Request` (enum)
- `BolAffiliateContracts.API.Products.Offers.Best.Request.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Offers.Best.Request.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Offers.Best.Request.GetHeaders.Values.AcceptLanguage` (enum)
- `BolAffiliateContracts.API.Products.Offers.Best.Request.GetQuery` (struct)
- `BolAffiliateContracts.API.Products.Offers.Best.Request.GetQuery.CountryCode` (enum)
- `BolAffiliateContracts.API.Products.Offers.Interface` (protocol)
- `BolAffiliateContracts.API.Products.Ratings` (struct)
- `BolAffiliateContracts.API.Products.Ratings.Interface` (protocol)
- `BolAffiliateContracts.API.Products.Ratings.Reply` (enum)
- `BolAffiliateContracts.API.Products.Ratings.Reply.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Ratings.Reply.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Recommendations` (struct)
- `BolAffiliateContracts.API.Products.Recommendations.Interface` (protocol)
- `BolAffiliateContracts.API.Products.Recommendations.Reply` (enum)
- `BolAffiliateContracts.API.Products.Recommendations.Reply.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Recommendations.Reply.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Recommendations.Reply.GetHeaders.Values.ContentLanguage` (enum)
- `BolAffiliateContracts.API.Products.Reply` (enum)
- `BolAffiliateContracts.API.Products.Reply.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Reply.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Reply.GetHeaders.Values.ContentLanguage` (enum)
- `BolAffiliateContracts.API.Products.Request` (enum)
- `BolAffiliateContracts.API.Products.Request.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Request.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Request.GetHeaders.Values.AcceptLanguage` (enum)
- `BolAffiliateContracts.API.Products.Request.GetQuery` (struct)
- `BolAffiliateContracts.API.Products.Request.GetQuery.CountryCode` (enum)
- `BolAffiliateContracts.API.Products.Search` (struct)
- `BolAffiliateContracts.API.Products.Search.Interface` (protocol)
- `BolAffiliateContracts.API.Products.Search.Reply` (enum)
- `BolAffiliateContracts.API.Products.Search.Reply.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Search.Reply.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Search.Reply.GetHeaders.Values.ContentLanguage` (enum)
- `BolAffiliateContracts.API.Products.Search.Request` (enum)
- `BolAffiliateContracts.API.Products.Search.Request.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Search.Request.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Search.Request.GetHeaders.Values.AcceptLanguage` (enum)
- `BolAffiliateContracts.API.Products.Search.Request.GetQuery` (struct)
- `BolAffiliateContracts.API.Products.Search.Request.GetQuery.CountryCode` (enum)
- `BolAffiliateContracts.API.Products.Search.Request.GetQuery.Sort` (enum)
- `BolAffiliateContracts.API.Products.ToEan` (struct)
- `BolAffiliateContracts.API.Products.ToEan.Interface` (protocol)
- `BolAffiliateContracts.API.Products.Variants` (struct)
- `BolAffiliateContracts.API.Products.Variants.Interface` (protocol)
- `BolAffiliateContracts.API.Products.Variants.Reply` (enum)
- `BolAffiliateContracts.API.Products.Variants.Reply.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Variants.Reply.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Variants.Reply.GetHeaders.Values.ContentLanguage` (enum)
- `BolAffiliateContracts.API.Products.Variants.Request` (enum)
- `BolAffiliateContracts.API.Products.Variants.Request.GetHeaders` (struct)
- `BolAffiliateContracts.API.Products.Variants.Request.GetHeaders.Values` (struct)
- `BolAffiliateContracts.API.Products.Variants.Request.GetHeaders.Values.AcceptLanguage` (enum)
- `BolAffiliateContracts.API.Products.Variants.Request.GetQuery` (struct)
- `BolAffiliateContracts.API.Products.Variants.Request.GetQuery.CountryCode` (enum)
- `BolAffiliateContracts.API.PromotionReport` (struct)
- `BolAffiliateContracts.API.PromotionReport.Interface` (protocol)
- `BolAffiliateContracts.API.PromotionReport.Request` (enum)
- `BolAffiliateContracts.API.PromotionReport.Request.GetQuery` (struct)

### Bol_Affiliate_Test_Support

- `BolAffiliateContracts.API.Laws` (enum)

### Bol_Affiliate_Types

- `Bol.Affiliate` (enum)
- `Bol.Affiliate.CommissionReportResponseV2` (struct)
- `Bol.Affiliate.CommissionV2` (struct)
- `Bol.Affiliate.ConverterResponse` (struct)
- `Bol.Affiliate.Failure` (enum)
- `Bol.Affiliate.Failure.Explanation` (struct)
- `Bol.Affiliate.Failure.Refusal` (struct)
- `Bol.Affiliate.Failure.Refusal.Body` (typealias)
- `Bol.Affiliate.Failure.Refusal.Buffer` (typealias)
- `Bol.Affiliate.Failure.Refusal.Failure` (typealias)
- `Bol.Affiliate.Failure.Refusal.Input` (typealias)
- `Bol.Affiliate.Failure.Refusal.Output` (typealias)
- `Bol.Affiliate.Failure.Violation` (struct)
- `Bol.Affiliate.ImageRendition` (struct)
- `Bol.Affiliate.MainProductImage` (struct)
- `Bol.Affiliate.OrderItemV2` (struct)
- `Bol.Affiliate.OrderReportResponseV2` (struct)
- `Bol.Affiliate.ProductBestOfferResponse` (struct)
- `Bol.Affiliate.ProductBestOfferResponse.Condition` (enum)
- `Bol.Affiliate.ProductBestOfferResponse.CountryCode` (enum)
- `Bol.Affiliate.ProductCategoriesResponse` (struct)
- `Bol.Affiliate.ProductCategoryTree` (struct)
- `Bol.Affiliate.ProductGpc` (struct)
- `Bol.Affiliate.ProductGpc.Level` (enum)
- `Bol.Affiliate.ProductImage` (struct)
- `Bol.Affiliate.ProductListResponse` (struct)
- `Bol.Affiliate.ProductMediaResponse` (struct)
- `Bol.Affiliate.ProductOffer` (struct)
- `Bol.Affiliate.ProductRatingDistribution` (struct)
- `Bol.Affiliate.ProductRatingResponse` (struct)
- `Bol.Affiliate.ProductRecommendationsResponse` (struct)
- `Bol.Affiliate.ProductResponse` (struct)
- `Bol.Affiliate.ProductSearchResponse` (struct)
- `Bol.Affiliate.ProductSpecification` (struct)
- `Bol.Affiliate.ProductSpecificationGroup` (struct)
- `Bol.Affiliate.ProductVariant` (struct)
- `Bol.Affiliate.ProductVariantGroup` (struct)
- `Bol.Affiliate.ProductVariantsResponse` (struct)
- `Bol.Affiliate.PromotionReportResponseV2` (struct)
- `Bol.Affiliate.PromotionV2` (struct)
- `Bol.Affiliate.RangeRefinement` (struct)
- `Bol.Affiliate.Refinement` (struct)
- `Bol.Affiliate.RefinementValue` (struct)
- `Bol.Affiliate.RelevantRefinements` (struct)
- `Bol.Affiliate.Seller` (struct)

## Operations

### `BolAffiliateContracts.API.CommissionReport`

- `get(_:)`: `GET /marketing/affiliate/reports/v2/commission-report`

### `BolAffiliateContracts.API.OrderReport`

- `get(_:)`: `GET /marketing/affiliate/reports/v2/order-report`

### `BolAffiliateContracts.API.Products`

- `get(ean:_:_:)`: `GET /marketing/catalog/v1/products/{ean}`

### `BolAffiliateContracts.API.Products.Categories`

- `get(ean:_:)`: `GET /marketing/catalog/v1/products/{ean}/categories`

### `BolAffiliateContracts.API.Products.Lists.Popular`

- `get(_:_:)`: `GET /marketing/catalog/v1/products/lists/popular`

### `BolAffiliateContracts.API.Products.Media`

- `get(ean:)`: `GET /marketing/catalog/v1/products/{ean}/media`

### `BolAffiliateContracts.API.Products.Offers.Best`

- `get(ean:_:_:)`: `GET /marketing/catalog/v1/products/{ean}/offers/best`

### `BolAffiliateContracts.API.Products.Ratings`

- `get(ean:)`: `GET /marketing/catalog/v1/products/{ean}/ratings`

### `BolAffiliateContracts.API.Products.Recommendations`

- `get(ean:)`: `GET /marketing/catalog/v1/products/{ean}/recommendations`

### `BolAffiliateContracts.API.Products.Search`

- `get(_:_:)`: `GET /marketing/catalog/v1/products/search`

### `BolAffiliateContracts.API.Products.ToEan`

- `get(bolProductId:)`: `GET /marketing/catalog/v1/products/{bolProductId}/to-ean`

### `BolAffiliateContracts.API.Products.Variants`

- `get(ean:_:_:)`: `GET /marketing/catalog/v1/products/{ean}/variants`

### `BolAffiliateContracts.API.PromotionReport`

- `get(_:)`: `GET /marketing/affiliate/reports/v2/promotion-report`

## Laws

- `Bol.Affiliate.API.Laws.reads(_:)`

## Left out

- The pages of bol's documentation that the package was made from describe no demo environment, asynchronous process or signed notification, so the package has none.
- The rate limits of the Catalog API (10 requests a second, per endpoint and per user) are not enforced, and its `x-ratelimit-*` headers are not read: bol's descriptions do not state them.
- The token is asked for as OAuth 2.0 says (RFC 6749, section 4.4): `grant_type=client_credentials` in the body of the request. bol's own pages put it in the address, without a body. No call was made to bol, so this is not tried against it.
- A token that bol refuses to give is not told apart from a missing one: the call goes out without a token, and bol's answer is the failure.
- A time such as `ultimateOrderTime` (`23:59`) is a `String`: it lacks the seconds that the stated format requires.

## Notice

The package is made from the API descriptions that bol publishes at https://api.bol.com, which `Tests/Fixtures` holds unchanged: the Marketing Catalog API (10 operations) and the Affiliate Reporting API version 2 (3 operations); `Tests/Fixtures/NOTICE.md` gives their addresses and checksums. Those files are bol's and stand under bol's terms; they state no open licence. They are published here by a decision of the maintainer and not by a permission of bol. Our licences cover only what we add. This package is independent of bol.

The generated code differs from the descriptions where `Tests/Fixtures/profile.json` says so: an EAN is a GTIN, a number that is no valid GTIN stays readable as the text bol sent, and the Catalog API's common prefix `/marketing/catalog/v1` stands in its server, so the calls read `products.search`, `product(ean)` and `bolProduct(id)`. `swift run --traits Generator "Bol Affiliate Generator" generate --description Tests/Fixtures/catalog-api-v1.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
