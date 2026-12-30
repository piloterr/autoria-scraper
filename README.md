<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autoria-scraper"><img src="images/banner.png" alt="AUTO.RIA Scraper API by Piloterr – scrape AUTO.RIA data as JSON" width="100%"></a>
</p>

# AUTO.RIA Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autoria-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr AUTO.RIA Scraper API** lets you extract public data from AUTO.RIA as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **AUTO.RIA Ad API** — Read one AUTO.RIA used-car ad: price, year, mileage, fuel, gearbox, city, seller name and description.
- **AUTO.RIA Search API** — Search AUTO.RIA used cars by brand or results URL and get price, year, mileage, fuel, engine size, gearbox and city for the Ukrainian car market.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [AUTO.RIA Ad API](#autoria-ad-api) | `/v2/autoria/ad` | 200 | Read one AUTO.RIA used-car ad |
| [AUTO.RIA Search API](#autoria-search-api) | `/v2/autoria/search` | 200 | Search AUTO.RIA used cars by brand or results URL and get price, year, mileage, fuel, engine size, gearbox and city for the Ukrainian car market. |

## Table of contents

- [How it works](#how-it-works)
- [AUTO.RIA Ad API](#autoria-ad-api)
- [AUTO.RIA Search API](#autoria-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autoria-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## AUTO.RIA Ad API

Read one AUTO.RIA used-car ad: price, year, mileage, fuel, gearbox, city, seller name and description.

`GET | POST https://api.piloterr.com/v2/autoria/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a used-car ad on auto.ria.com. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autoria/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://auto.ria.com/uk/auto_skoda_octavia_40598356.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutoRiaAd = {
  id?: string;
  url?: string;
  body?: string;
  fuel?: string;
  name?: string;
  year?: number;
  color?: string;
  image?: string;
  price?: number;
  mileage?: number;
  location?: string;
  description?: string;
  seller_name?: string;
  transmission?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://auto.ria.com/uk/auto_skoda_octavia_40598356.html",
});

const response = await fetch(`https://api.piloterr.com/v2/autoria/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutoRiaAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/autoria/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://auto.ria.com/uk/auto_skoda_octavia_40598356.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "40598356",
  "url": "https://auto.ria.com/uk/auto_skoda_octavia_40598356.html",
  "body": "Легкові",
  "fuel": "Дизель",
  "name": "Skoda Octavia 2022",
  "year": 2022,
  "color": "Чорний",
  "image": "https://cdn3.riastatic.com/photosnew/auto/photo/skoda_octavia__662241858fx.webp",
  "price": 15900,
  "mileage": 176000,
  "location": "Рівне",
  "description": "Автомобіль розмитнений зроблений сертифікат та готовий до постановки на облік Рік виготовлення авто 2022 #Авто має прозору сервісну істор…",
  "seller_name": "example",
  "transmission": "Ручна / Механіка",
  "price_display": "15 900 $"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad identifier. |
| `url` | string | Ad URL. |
| `body` | string | Body type. |
| `fuel` | string | Fuel type. |
| `name` | string | Make, model and year. |
| `year` | integer | Production year. |
| `color` | string | Colour. |
| `image` | string | Photo URL, or null. |
| `price` | integer | Asking price. |
| `mileage` | integer | Mileage in kilometres. |
| `location` | string | City. |
| `description` | string | Seller description, with VIN and plate removed. |
| `seller_name` | string | Seller name shown on the ad. |
| `transmission` | string | Gearbox. |
| `price_display` | string | Price with its currency symbol. |

## AUTO.RIA Search API

Search AUTO.RIA used cars by brand or results URL and get price, year, mileage, fuel, engine size, gearbox and city for the Ukrainian car market.

`GET | POST https://api.piloterr.com/v2/autoria/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A car brand in Latin letters, or the URL of an AUTO.RIA results page on auto.ria.com (an ad URL is refused). 400 characters at most. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/autoria/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "bmw",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AutoRiaSearch = {
  results?: {
    id?: string;
    url?: string;
    fuel?: string;
    name?: string;
    year?: number;
    image?: string;
    price?: number;
    mileage?: number;
    location?: string;
    engine_cc?: number;
    transmission?: string;
    price_display?: string;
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
  "query": "bmw",
});

const response = await fetch(`https://api.piloterr.com/v2/autoria/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AutoRiaSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/autoria/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "bmw"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "40718412",
      "url": "https://auto.ria.com/uk/auto_bmw_5-series_40718412.html",
      "fuel": "Бензин",
      "name": "BMW 5 Series 2016",
      "year": 2016,
      "image": "https://cdn0.riastatic.com/photosnew/auto/photo/bmw_5-series__665535140fx.webp",
      "price": 15999,
      "mileage": 107000,
      "location": "Одеса",
      "engine_cc": 2000,
      "transmission": "Автомат",
      "price_display": "15 999 $"
    },
    {
      "id": "40235259",
      "url": "https://auto.ria.com/uk/auto_bmw_x3_40235259.html",
      "fuel": "Бензин",
      "name": "BMW X3 2012",
      "year": 2012,
      "image": "https://cdn0.riastatic.com/photosnew/auto/photo/bmw_x3__652335155fx.webp",
      "price": 11600,
      "mileage": 280000,
      "location": "Київ",
      "engine_cc": 2000,
      "transmission": "Автомат",
      "price_display": "11 600 $"
    }
  ],
  "pagination": {
    "next": "https://auto.ria.com/uk/car/bmw/?page=2",
    "page": 1,
    "per_page": 20,
    "total_pages": 1127,
    "total_results": 22526
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page: id, name, url, price, price_display, year, mileage (km), fuel, engine_cc, transmission, location and image. Fuel, engine_cc and transmission ma |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].fuel` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].mileage` | integer |  |
| `results[].location` | string |  |
| `results[].engine_cc` | integer |  |
| `results[].transmission` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page (ads returned), total_results announced by the site, total_pages (20 ads per page) and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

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
- **One API key, hundreds of sources** — AUTO.RIA plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=autoria-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape AUTO.RIA?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/autoria/ad` **200**, `/v2/autoria/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=autoria-scraper) for plans.

### What data does the AUTO.RIA API return?

Each endpoint returns structured JSON: **AUTO.RIA Ad** — `id`, `url`, `body`, `fuel`, `name`, `year`; **AUTO.RIA Search** — `results[]`, `results[].id`, `results[].url`, `results[].fuel`, `results[].name`, `results[].year`.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=autoria-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=autoria-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autoria-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=autoria-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>AUTO.RIA is a trademark of its respective owner. This repository is not affiliated with or endorsed by AUTO.RIA. Examples are released under the MIT license.</sub>
