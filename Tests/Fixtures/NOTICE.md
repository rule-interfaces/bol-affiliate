# Notice

The files below are bol's own API descriptions, taken out of its pages, unchanged, read on 2026-12-27.

- `catalog-api-v1.json`, from https://api.bol.com/marketing/docs/api-reference/catalog-api-v1.html
  SHA-256: 65e84942434f12eb68a81b0c38e5275ac095c02bea8e7bc6a8c4832c2fadaab3
- `reporting-api-v2.json`, from https://api.bol.com/marketing/docs/affiliate-reports-api/_attachments/api-reference/apmreporting-api-v2.html
  SHA-256: 3b4127b77572666bbb3b6ce6f21dcdd32022b889c62a1facd5cd95ec4e6f0e95

We found no address at which these two files can be downloaded: each description stands inside the page named above. Each file here is that JSON object, taken out of the page byte for byte, with nothing added or changed. The SHA-256 is that of the object, not of the page.

## Whose they are

The files state no open licence. They are bol's and stand under bol's terms. They name no terms themselves; the API stands under https://affiliate.bol.com/nl/algemene-voorwaarden/.

They are published here by a decision of the maintainer and not by a permission of bol. The licences of this repository, AGPL 3.0 only and the commercial licence, cover only what this repository adds, not these files. This package is independent of bol and not affiliated with it.

## What the package changes

The files themselves are unchanged. `profile.json` changes what is read from them: an EAN is a GTIN; the time `ultimateOrderTime` is plain text, since its example lacks the seconds the stated format requires; and the Catalog API's common prefix `/marketing/catalog/v1` stands in its server and not in its paths.
