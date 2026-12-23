# Unposted Jobs test feed — walkthrough

Paradox TEST reads your jobs from a **public link** to an XML file on GitHub—not from a file on your computer. Each person uses **their own repo** and **their own link**.

Example template (copy from here; do not use this link in Paradox):  
https://github.com/meaganschilling/unposted-jobs-testing

---

## Step 1 — Get your repo and feed file

Open Cursor and send:

```text
Set up a Paradox TEST XML job feed for Unposted Jobs:
- Create a new public GitHub repo for me.
- Add coffee_shop_test_feed.xml by copying it from https://github.com/meaganschilling/unposted-jobs-testing
- Give me my Job Scrape feed URL.
```

You should end up with a repo that contains `coffee_shop_test_feed.xml`.

---

## Step 2 — Add your feed URL in Paradox TEST

Your link looks like this (Cursor will fill in your username and repo name):

```text
https://raw.githubusercontent.com/YOUR_GITHUB_USERNAME/YOUR_REPO_NAME/main/coffee_shop_test_feed.xml
```

1. Open **Paradox TEST** → **Job Scrape** (or your XML import URL setting).
2. Paste **your** raw URL above. Save.
3. Run a scrape. Confirm jobs like `COFFEE-UJ-TEST-001` appear.

**About the URL:** It stays the same. When you update the XML on GitHub, that same link serves the new content. After every publish, run Job Scrape again—you do **not** change the URL in Paradox.

Use `raw.githubusercontent.com`, not a `github.com/.../blob/...` page link.

---

## Step 3 — What’s in the XML

Template file for reference:  
https://github.com/meaganschilling/unposted-jobs-testing/blob/main/coffee_shop_test_feed.xml

Each job is inside `<job>...</job>`. For Unposted Jobs tests, the important field is:

```xml
<unposted_job>True</unposted_job>
```

Use `True` or `False` per job. The template includes six test jobs: `COFFEE-UJ-TEST-001` through `COFFEE-UJ-TEST-006`.

---

## Step 4 — Change scenarios and publish

Open Cursor with your repo and send:

```text
Update coffee_shop_test_feed.xml [describe what you want, e.g. only COFFEE-UJ-TEST-002 and 004 unposted, rest posted], then publish to GitHub.
```

When publish finishes, run **Job Scrape** again in Paradox TEST.