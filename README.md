<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=facebook-scraper"><img src="images/banner.png" alt="Facebook Marketplace Scraper API by Piloterr – scrape Facebook Marketplace data as JSON" width="100%"></a>
</p>

# Facebook Marketplace Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=facebook-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Facebook Marketplace Scraper API** lets you extract public data from Facebook Marketplace as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Facebook Marketplace Item API** — Read one public Facebook Marketplace listing by URL or id: title, description, price, condition, category, location and photos.
- **Facebook Marketplace Search API** — Search Facebook Marketplace by keyword or URL: titles, prices, cities, photos and listing dates, with price, age and condition filters.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Facebook Marketplace Item API](#facebook-marketplace-item-api) | `/v2/facebook/marketplace/item` | 100 | Read one public Facebook Marketplace listing by URL or id |
| [Facebook Marketplace Search API](#facebook-marketplace-search-api) | `/v2/facebook/marketplace/search` | 100 | Search Facebook Marketplace by keyword or URL |

## Table of contents

- [How it works](#how-it-works)
- [Facebook Marketplace Item API](#facebook-marketplace-item-api)
- [Facebook Marketplace Search API](#facebook-marketplace-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=facebook-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Facebook Marketplace Item API

Read one public Facebook Marketplace listing by URL or id: title, description, price, condition, category, location and photos.

`GET | POST https://api.piloterr.com/v2/facebook/marketplace/item` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a Marketplace listing, with or without tracking parameters, or its numeric id. |
| `lang` | string | — | Language asked of Facebook for labels such as the category and the condition. The title and the description stay in the seller's language. Default en. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/facebook/marketplace/item",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.facebook.com/marketplace/item/2883532478713072/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type FacebookMarketplaceItem = {
  id?: string;
  url?: string;
  price?: number;
  title?: string;
  images?: string[];
  is_sold?: boolean;
  vehicle?: Record<string, unknown>;
  category?: string;
  currency?: string;
  latitude?: number;
  location?: string;
  condition?: string;
  longitude?: number;
  attributes?: {
    code?: string;
    name?: string;
    value?: string;
  }[];
  created_at?: string;
  is_pending?: boolean;
  category_id?: string;
  description?: string;
  seller_name?: unknown;
  category_slug?: string;
  price_display?: string;
  delivery_types?: string[];
  original_price?: number;
  shipping_offered?: boolean;
};

const params = new URLSearchParams({
  "query": "https://www.facebook.com/marketplace/item/2883532478713072/",
});

const response = await fetch(`https://api.piloterr.com/v2/facebook/marketplace/item?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as FacebookMarketplaceItem;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/facebook/marketplace/item
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.facebook.com/marketplace/item/2883532478713072/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "2883532478713072",
  "url": "https://www.facebook.com/marketplace/item/2883532478713072/",
  "price": 1,
  "title": "Appareils électroniques, télé, scan, etc accessoires et aut",
  "images": [
    "https://scontent-cdg4-2.xx.fbcdn.net/v/t39.84726-6/859582770_1380312950844504_5509824832008283365_n.jpg?stp=dst-jpg_p960x960_tt6&_nc_cat=…"
  ],
  "is_sold": false,
  "vehicle": null,
  "category": "Electronics & computers",
  "currency": "EUR",
  "latitude": 43.904113769531,
  "location": "Saint-Maime, PAC",
  "condition": "Used - Good",
  "longitude": 5.7952880859375,
  "attributes": [
    {
      "code": "used_good",
      "name": "Condition",
      "value": "Used - Good"
    }
  ],
  "created_at": "2026-10-25T14:02:31Z",
  "is_pending": false,
  "category_id": "1792291877663080",
  "description": "Je vends ce lot d'appareils vraiment pas chers du tout pour débarrasser à définir sur place ensemble, électroniques et accessoires divers…",
  "seller_name": null,
  "category_slug": "electronics",
  "price_display": "€1",
  "delivery_types": [
    "in_person"
  ],
  "original_price": 80,
  "shipping_offered": false
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Listing id. |
| `url` | string | Listing URL without tracking parameters. |
| `price` | integer | Asked price as a number. |
| `title` | string | Listing title, in the seller's language. |
| `images` | string[] | Signed photo URLs, which expire. |
| `is_sold` | boolean | Whether the listing is marked sold. |
| `vehicle` | object | For vehicles: make, model, mileage, mileage_unit, fuel_type, transmission, colors and seller_type. Otherwise null. |
| `category` | string | Category name, or null. |
| `currency` | string | Currency code of the price. |
| `latitude` | number | Approximate latitude. |
| `location` | string | Town and region shown on the listing. |
| `condition` | string | Condition of the item, or null. |
| `longitude` | number | Approximate longitude. |
| `attributes[]` | object[] | Listing attributes, each with name, value and code. |
| `attributes[].code` | string |  |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `created_at` | string | Publication time in UTC, ISO 8601. |
| `is_pending` | boolean | Whether a sale is pending. |
| `category_id` | string | Category id, or null. |
| `description` | string | Seller's text, or null. |
| `seller_name` | null | Name shown for the seller, or null. |
| `category_slug` | string | Category slug, or null. |
| `price_display` | string | Price as written on the page. |
| `delivery_types` | string[] | Delivery options, such as in_person. |

## Facebook Marketplace Search API

Search Facebook Marketplace by keyword or URL: titles, prices, cities, photos and listing dates, with price, age and condition filters.

`GET | POST https://api.piloterr.com/v2/facebook/marketplace/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword, or a full `facebook.com/marketplace` search, category, or city URL. |
| `location` | string | — | City slug or numeric location id: the part after `/marketplace/` in a Facebook URL. Ignored when `query` is a URL. Default `paris`. |
| `min_price` | number | — | Lowest price, in whole units of the local currency. |
| `max_price` | number | — | Highest price, in whole units of the local currency. |
| `sort` | string | — | `relevance`, `newest`, `price_asc`, `price_desc`, or `distance`. Default relevance. |
| `days_since_listed` | number | — | Only listings from the last `1`, `7`, or `30` days. |
| `condition` | string | — | `new`, `used_like_new`, `used_good`, `used_fair`. Comma-separated for several. |
| `radius` | number | — | Radius in km around the location, up to 500. Facebook uses 65 by default. |
| `lang` | string | — | Language asked of Facebook, such as `en`, `es`, `fr`, `de`, `it` or `pt`. Titles stay in the seller's language. Default `en`. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/facebook/marketplace/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "velo",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type FacebookMarketplaceSearch = {
  results?: {
    id?: string;
    url?: string;
    city?: string;
    image?: string;
    price?: number;
    state?: string;
    title?: string;
    is_sold?: boolean;
    currency?: string;
    subtitle?: unknown;
    created_at?: string;
    is_pending?: boolean;
    category_id?: string;
    price_display?: string;
    delivery_types?: string[];
    original_price?: unknown;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "velo",
});

const response = await fetch(`https://api.piloterr.com/v2/facebook/marketplace/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as FacebookMarketplaceSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/facebook/marketplace/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "velo"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "1483619220315888",
      "url": "https://www.facebook.com/marketplace/item/1483619220315888/",
      "city": "Toulouse",
      "image": "https://scontent-mrs2-3.xx.fbcdn.net/v/t39.84726-6/907852986_2163367040973348_8439264940633626616_n.jpg?stp=c90.0.540.540a_dst-jpg_p180x5…",
      "price": 60,
      "state": "OCC",
      "title": "Vélo b'Twin 24 pouce",
      "is_sold": false,
      "currency": "EUR",
      "subtitle": null,
      "created_at": "2026-11-15T20:43:05Z",
      "is_pending": false,
      "category_id": "1658310421102081",
      "price_display": "€60",
      "delivery_types": [
        "in_person"
      ],
      "original_price": null
    },
    {
      "id": "2170289223594354",
      "url": "https://www.facebook.com/marketplace/item/2170289223594354/",
      "city": "Toulouse",
      "image": "https://scontent-mrs2-3.xx.fbcdn.net/v/t39.84726-6/932199993_911592002011772_7168810353669285365_n.jpg?stp=c90.0.540.540a_dst-jpg_p180x54…",
      "price": 70,
      "state": "OCC",
      "title": "Vélo Poulidor taille L",
      "is_sold": false,
      "currency": "EUR",
      "subtitle": null,
      "created_at": "2026-12-14T19:33:07Z",
      "is_pending": false,
      "category_id": "1658310421102081",
      "price_display": "€70",
      "delivery_types": [
        "in_person"
      ],
      "original_price": null
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 23,
    "total_pages": 1,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings of the page: id, url, title, price, price_display, original_price, currency, city, state, subtitle, image, created_at, is_sold, is_pending, delivery_ty |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].city` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].state` | string |  |
| `results[].title` | string |  |
| `results[].is_sold` | boolean |  |
| `results[].currency` | string |  |
| `results[].subtitle` | null |  |
| `results[].created_at` | string |  |
| `results[].is_pending` | boolean |  |
| `results[].category_id` | string |  |
| `results[].price_display` | string |  |
| `results[].delivery_types` | string[] |  |
| `results[].original_price` | null |  |
| `pagination` | object | page is 1, per_page is the number of listings returned, total_pages is 1, total_results and next are null. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Item | Search |
|---|---|---|
| cURL (Bash) | [`marketplace-item`](examples/curl/marketplace_item.sh) | [`marketplace-search`](examples/curl/marketplace_search.sh) |
| PHP | [`marketplace-item`](examples/php/marketplace_item.php) | [`marketplace-search`](examples/php/marketplace_search.php) |
| C# | [`marketplace-item`](examples/csharp/MarketplaceItem.cs) | [`marketplace-search`](examples/csharp/MarketplaceSearch.cs) |
| Go | [`marketplace-item`](examples/go/marketplace_item.go) | [`marketplace-search`](examples/go/marketplace_search.go) |
| Java | [`marketplace-item`](examples/java/MarketplaceItemExample.java) | [`marketplace-search`](examples/java/MarketplaceSearchExample.java) |
| Ruby | [`marketplace-item`](examples/ruby/marketplace_item.rb) | [`marketplace-search`](examples/ruby/marketplace_search.rb) |
| Node.js | [`marketplace-item`](examples/nodejs/marketplace_item.mjs) | [`marketplace-search`](examples/nodejs/marketplace_search.mjs) |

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
- **One API key, hundreds of sources** — Facebook Marketplace plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=facebook-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Facebook Marketplace?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/facebook/marketplace/item` **100**, `/v2/facebook/marketplace/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=facebook-scraper) for plans.

### What data does the Facebook Marketplace API return?

Each endpoint returns structured JSON: **Facebook Marketplace Item** — `id`, `url`, `price`, `title`, `images`, `is_sold`; **Facebook Marketplace Search** — `results[]`, `results[].id`, `results[].url`, `results[].city`, `results[].image`, `results[].price`.

### Can I target a specific country or language?

Yes, use `lang` — see the parameter tables above for accepted values.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=facebook-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=facebook-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=facebook-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=facebook-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Facebook Marketplace is a trademark of its respective owner. This repository is not affiliated with or endorsed by Facebook Marketplace. Examples are released under the MIT license.</sub>
