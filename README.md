# bol-affiliate

An unofficial interface for the bol API. Not affiliated with or endorsed by bol.

bol's affiliate APIs as Swift contracts and types. Independent of bol.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/bol-affiliate", branch: "main")`
- `.product(name: "Bol Affiliate", package: "bol-affiliate")`
- `.product(name: "Bol Affiliate HTTP Client", package: "bol-affiliate")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Bol Affiliate Test Support", package: "bol-affiliate")`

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
