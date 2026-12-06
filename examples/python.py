"""Texas New Businesses - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# New businesses in Austin in the last 7 days
run = client.actor("Turboextract/texas-new-sales-tax-permits").call(run_input={
    "issuedWithinDays": 7,
    "cities": [
        "Austin"
    ],
    "maxResults": 500
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("businessName"), item.get("city"), item.get("permitIssueDate"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
