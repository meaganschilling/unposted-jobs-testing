# Unposted Jobs Testing

Test XML feed for Paradox **Unposted Jobs** validation in TEST.

## Edit the feed

Open **`coffee_shop_test_feed.xml`** in Cursor, change `<unposted_job>` values (and anything else you need), then save.

## Publish updates to the live URL

Paradox reads the feed from a fixed web address. After you save changes locally, run:

```bash
./scripts/publish-feed.sh
```

Or ask in Cursor chat: **“Publish my test feed.”**

Publishing uploads your saved file so the same URL serves the latest XML (usually within a few seconds).

## Feed URL for Paradox Job Scrape

Use this URL in Paradox TEST (set once; it does not change):

`https://raw.githubusercontent.com/meaganschilling/unposted-jobs-testing/main/coffee_shop_test_feed.xml`

## Test jobs

| Job ID | Title |
|--------|--------|
| COFFEE-UJ-TEST-001 | Barista |
| COFFEE-UJ-TEST-002 | Shift Supervisor |
| COFFEE-UJ-TEST-003 | Coffee Shop Manager |
| COFFEE-UJ-TEST-004 | Bakery Associate |
| COFFEE-UJ-TEST-005 | Cafe Team Member |