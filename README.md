# Texas New Businesses: Sales Tax Permit Leads by City

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/texas-new-sales-tax-permits)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20business-brightgreen)](#pricing)

**Export Texas businesses that just got a sales tax permit from the Texas Comptroller with business name, legal name, taxpayer number, organization type, outlet address, city, ZIP, county code, city limits flag, NAICS code and sector, permit issue date, first sales date, mailing address and a map link.** Filter by date, keyword, city, ZIP, NAICS code or organization type. No API key.

Texas issued 11,857 sales tax permits to new businesses in the last 30 days. Houston led with 1,106, ahead of Austin with 657 and San Antonio with 652. 1,200 were restaurants and bars.

**Try it now →** [apify.com/Turboextract/texas-new-sales-tax-permits](https://apify.com/Turboextract/texas-new-sales-tax-permits)

---

## Why this exists

- The Texas Comptroller publishes every sales tax permit holder in one file with millions of rows.
- Most rows are old businesses, so finding new ones takes date filters on two fields.
- Sorting new openings by city and industry takes manual work every week.
- Local service providers and distributors need new Texas businesses in one clean sheet.

---

## Who this is for

- **Local service providers** selling POS, payments, signage, insurance or cleaning to new shops
- **B2B distributors** finding new restaurants, stores and salons
- **Marketing agencies** reaching businesses before they open
- **Commercial real estate and banks** tracking new openings by city
- **Analysts** studying new business formation in Texas

---

## What you get

```json
{
  "businessName": "Team X-Treme LLC",
  "legalName": "Team X-Treme LLC",
  "taxpayerNumber": "32073605969",
  "organizationType": "Limited liability company",
  "address": "7090 Southwest Fwy",
  "city": "Houston",
  "zip": "77074",
  "insideCityLimits": true,
  "naicsCode": "441228",
  "sector": "Retail trade",
  "permitIssueDate": "2026-12-05",
  "firstSalesDate": "2026-09-30",
  "mapUrl": "https://www.google.com/maps/search/?api=1&query=7090%20SOUTHWEST%20FWY%2C%20HOUSTON%2C%20TX%2C%2077074"
}
```

The sample is shortened. Rows also include the outlet number, organization code, county code and the mailing address, city, state and ZIP.

---

## How it works

```mermaid
flowchart LR
    A[Date range and filters] --> B[Texas Comptroller open data] --> C[New businesses only] --> D[Newest permits first] --> E[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Issued within days**, like 7.
3. Add **Cities**, like `Houston`, or **NAICS codes**, like `722` for restaurants.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~texas-new-sales-tax-permits/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"issuedWithinDays": 7, "cities": ["Austin"], "maxResults": 500}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/texas-new-sales-tax-permits").call(run_input={"naicsCodes": ["722"], "excludeSoleProprietors": True, "issuedWithinDays": 14})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["businessName"], row["city"], row["permitIssueDate"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `issuedWithinDays` | 7 | Permits issued in the last N days |
| `keywords` | – | Words in the business or legal name |
| `cities` | – | Outlet cities |
| `zipCodes` | – | ZIP codes or prefixes |
| `naicsCodes` | – | NAICS code prefixes |
| `organizationTypes` | – | llc, corporation, partnership, nonprofit, sole proprietor |
| `excludeSoleProprietors` | false | Keep only registered entities |
| `insideCityLimitsOnly` | false | Only outlets inside city limits |
| `newBusinessesOnly` | true | Skip old businesses with a new permit |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per business delivered.** 1,000 businesses cost $2.

| Option | 1,000 businesses |
|---|---|
| **Texas New Businesses** | **$2** |
| Paid new business lead lists | $100s per month |
| Downloading and filtering the state file by hand | hours every week |

---

## Common use cases

- **Sales prospecting**: new stores, restaurants and salons that need suppliers and services
- **Opening alerts**: new businesses in your ZIP codes every week
- **Territory planning**: new businesses by city and sector
- **Direct mail**: welcome offers to new business owners
- **Datasets**: Texas business formation data for analysis or AI

---

## Tips for best results

- Schedule a weekly run with **Issued within days** at 7.
- Use **NAICS codes** `722` for restaurants, `44` and `45` for retail or `8121` for salons and spas.
- Turn on **Exclude sole proprietors** for registered companies only.

---

## Pairs well with

- [New Business Registrations](https://apify.com/Turboextract/new-business-registrations): new LLCs and corporations in five states
- [US City New Businesses](https://apify.com/Turboextract/us-city-new-businesses): new businesses in Chicago, LA and SF
- [Building Permit Leads](https://apify.com/Turboextract/building-permit-leads): new building permits

---

## FAQ

**Do I need a key?** No. The actor uses the Texas Comptroller open data on data.texas.gov.

**How fresh is the data?** The Comptroller updates the file daily.

**Is every row a brand new business?** With New businesses only on, rows are limited to businesses whose first sales date is recent or not set yet. Turn it off to include existing businesses that opened another outlet.

**Are phone numbers or emails included?** No. The state file does not publish them.

**Why do some rows show a person as the legal name?** Sole proprietors hold permits in their own name. Turn on Exclude sole proprietors to skip them.

---

## SEO keywords

Texas new business list, Texas sales tax permit data, new businesses Texas, Texas Comptroller open data, new restaurant openings Texas, Houston new businesses, Austin new business leads, Texas new LLC list

---

## Support

- Actor page: https://apify.com/Turboextract/texas-new-sales-tax-permits
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
