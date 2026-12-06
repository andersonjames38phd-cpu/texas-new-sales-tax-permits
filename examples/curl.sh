#!/usr/bin/env bash
# Texas New Businesses - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~texas-new-sales-tax-permits"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New businesses in Austin in the last 7 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "issuedWithinDays": 7,
    "cities": [
      "Austin"
    ],
    "maxResults": 500
  }'

# 2. New restaurants and bars, registered entities only (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "issuedWithinDays": 14,
    "naicsCodes": [
      "722"
    ],
    "excludeSoleProprietors": true,
    "maxResults": 500
  }'

# 3. New salons in Houston ZIP codes (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "issuedWithinDays": 30,
    "naicsCodes": [
      "8121"
    ],
    "zipCodes": [
      "770"
    ],
    "maxResults": 200
  }'
