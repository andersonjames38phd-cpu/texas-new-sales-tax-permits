// Texas New Businesses - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New restaurants and bars, registered entities only
const run = await client.actor('Turboextract/texas-new-sales-tax-permits').call({
    "issuedWithinDays": 14,
    "naicsCodes": [
        "722"
    ],
    "excludeSoleProprietors": true,
    "maxResults": 500
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.businessName, item.city, item.permitIssueDate);
}
