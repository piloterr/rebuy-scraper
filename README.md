<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=rebuy-scraper"><img src="images/banner.png" alt="Rebuy Scraper API by Piloterr – scrape Rebuy data as JSON" width="100%"></a>
</p>

# Rebuy Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=rebuy-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Rebuy Scraper API** lets you extract public data from Rebuy as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Rebuy Product API** — Read one Rebuy refurbished product by URL or id: price, new price, condition, stock and rating.
- **Rebuy Search API** — Search used and refurbished products on rebuy.de by keyword or listing URL, with prices, ratings and pagination.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Rebuy Product API](#rebuy-product-api) | `/v2/rebuy/product` | 100 | Read one Rebuy refurbished product by URL or id |
| [Rebuy Search API](#rebuy-search-api) | `/v2/rebuy/search` | 100 | Search used and refurbished products on rebuy.de by keyword or listing URL, with prices, ratings and pagination. |

## Table of contents

- [How it works](#how-it-works)
- [Rebuy Product API](#rebuy-product-api)
- [Rebuy Search API](#rebuy-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=rebuy-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Rebuy Product API

Read one Rebuy refurbished product by URL or id: price, new price, condition, stock and rating.

`GET | POST https://api.piloterr.com/v2/rebuy/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Product URL on rebuy.de, or the numeric product id. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/rebuy/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.rebuy.de/i,15184338/handy/apple-iphone-15-128gb-schwarz",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type RebuyProduct = {
  id?: string;
  url?: string;
  image?: string;
  price?: number;
  title?: string;
  rating?: number;
  category?: string;
  currency?: string;
  condition?: string;
  description?: string;
  availability?: string;
  review_count?: number;
  price_display?: string;
  original_price?: number;
  original_price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.rebuy.de/i,15184338/handy/apple-iphone-15-128gb-schwarz",
});

const response = await fetch(`https://api.piloterr.com/v2/rebuy/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as RebuyProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/rebuy/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.rebuy.de/i,15184338/handy/apple-iphone-15-128gb-schwarz"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "12684558",
  "url": "https://www.rebuy.de/i,12684558/handy/apple-iphone-14-128gb-mitternacht",
  "image": "https://images.rebuy.com/350x350/rebuy.asset.akeneo.cloud/frontcover_electronics_file/media_file/frontcover_electronics_file_12684558_101…",
  "price": 374.99,
  "title": "Apple iPhone 14 128GB mitternacht",
  "rating": 4.6,
  "category": "Handy",
  "currency": "EUR",
  "condition": "Gut",
  "description": "Bei rebuy Apple iPhone 14 128GB mitternacht gebraucht kaufen und bis zu 50 % sparen gegenüber Neukauf. Geprüfte Qualität und 3 Jahre Gara…",
  "availability": "Auf Lager",
  "review_count": 46,
  "price_display": "374,99 €",
  "original_price": 549.95,
  "original_price_display": "549,95 €"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Rebuy product id. |
| `url` | string | Address of the product page that was read. |
| `image` | string | Product image URL. |
| `price` | number | Price of the offer shown. |
| `title` | string | Product name. |
| `rating` | number | Average rating. |
| `category` | string | Category taken from the product URL, null when the URL has none. |
| `currency` | string | Currency code. |
| `condition` | string | Condition grade in German. |
| `description` | string | Description of the page, in German. |
| `availability` | string | Stock text in German. |
| `review_count` | integer | Number of reviews. |
| `price_display` | string | Price as written on the page. |
| `original_price` | number | Price of a new item shown beside the offer, when present. |
| `original_price_display` | string | New price as written on the page. |

## Rebuy Search API

Search used and refurbished products on rebuy.de by keyword or listing URL, with prices, ratings and pagination.

`GET | POST https://api.piloterr.com/v2/rebuy/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a listing URL on www.rebuy.de. |
| `page` | number | — | Result page, starting at 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/rebuy/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "iphone 14",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type RebuySearch = {
  results?: {
    id?: string;
    url?: string;
    image?: string;
    price?: number;
    title?: string;
    rating?: number;
    category?: string;
    currency?: string;
    review_count?: number;
    price_display?: string;
    original_price?: number;
    original_price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "iphone 14",
});

const response = await fetch(`https://api.piloterr.com/v2/rebuy/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as RebuySearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/rebuy/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "iphone 14"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "12684558",
      "url": "https://www.rebuy.de/i,12684558/handy/apple-iphone-14-128gb-mitternacht",
      "image": "https://images.rebuy.com/350x350/rebuy.asset.akeneo.cloud/frontcover_electronics_file/media_file/frontcover_electronics_file_12684558_101…",
      "price": 374.99,
      "title": "Apple iPhone 14 128GB mitternacht",
      "rating": 4.6,
      "category": "Handy",
      "currency": "EUR",
      "review_count": 124,
      "price_display": "374,99 €",
      "original_price": 549.95,
      "original_price_display": "neu 549,95 €"
    },
    {
      "id": "12684547",
      "url": "https://www.rebuy.de/i,12684547/handy/apple-iphone-14-pro-128gb-space-schwarz",
      "image": "https://images.rebuy.com/350x350/rebuy.asset.akeneo.cloud/frontcover_electronics_file/media_file/frontcover_electronics_file_12684547_101…",
      "price": 459.99,
      "title": "Apple iPhone 14 Pro 128GB space schwarz",
      "rating": 4.3,
      "category": "Handy",
      "currency": "EUR",
      "review_count": 170,
      "price_display": "459,99 €",
      "original_price": 967,
      "original_price_display": "neu 967,00 €"
    }
  ],
  "pagination": {
    "next": "https://www.rebuy.de/kaufen/suchen?q=iphone+14&page=2",
    "page": 1,
    "per_page": 29,
    "total_pages": 8,
    "total_results": 231
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listing cards: id, title, url, image, category, price, price_display, original_price, original_price_display, rating, review_count, currency |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].title` | string |  |
| `results[].rating` | number |  |
| `results[].category` | string |  |
| `results[].currency` | string |  |
| `results[].review_count` | integer |  |
| `results[].price_display` | string |  |
| `results[].original_price` | number |  |
| `results[].original_price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages, next |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Rebuy plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=rebuy-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Rebuy?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/rebuy/product` **100**, `/v2/rebuy/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=rebuy-scraper) for plans.

### What data does the Rebuy API return?

Each endpoint returns structured JSON: **Rebuy Product** — `id`, `url`, `image`, `price`, `title`, `rating`; **Rebuy Search** — `results[]`, `results[].id`, `results[].url`, `results[].image`, `results[].price`, `results[].title`.

### How do I paginate Rebuy results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=rebuy-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=rebuy-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=rebuy-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=rebuy-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Rebuy is a trademark of its respective owner. This repository is not affiliated with or endorsed by Rebuy. Examples are released under the MIT license.</sub>
