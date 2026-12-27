# What bol's documentation adds

What the API descriptions leave out, in our own words, read on 2026-12-27. Pages are named relative to https://api.bol.com/marketing/docs/.

## Token

Pages: `catalog-api/authentication.html`, `affiliate-reports-api/authentication.html`

- `POST https://login.bol.com/token?grant_type=client_credentials`, without a body, with `Authorization: Basic`, the Base64 of client id, colon, client secret, and `Accept: application/json`. The credentials are made in the account of the affiliate programme.
- An empty body needs HTTP/2 or `Content-Length: 0`, else 411.
- The answer holds `access_token` (a JWT), `token_type` `Bearer`, `expires_in` and `scope`. The example says 299 seconds; read `expires_in`, do not assume it.
- Keep a token until it ends. Asking for one per request can get the IP address blocked. A 404 from the token address can mean that it is.
- The description of the Catalog API names no security scheme, though every call needs `Authorization: Bearer <token>`.

## Rate limits

Page: `catalog-api/ratelimits.html`

- Catalog API: 10 requests a second, per endpoint and per user. The pages of the Reporting API that we read name no number.
- Every answer carries `x-ratelimit-limit`, `x-ratelimit-remaining` and `x-ratelimit-reset`. Over the limit: status 429.
- `cache-control` says how long an answer may be kept.

## Language and country

Page: `catalog-api/conventions.html`

- Where text depends on the language, `Accept-Language` is required: `nl`, `fr`, `nl-NL`, `nl-BE` or `fr-BE`. Any other value gives 406.
- Where the country matters, the query parameter `country-code` is required: `NL` or `BE`. Any other value gives 400.

## Demo environment, asynchronous processes, notifications

- The pages describe none of the three. Every call is a `GET` that answers at once.
