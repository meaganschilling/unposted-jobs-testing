# Unposted Jobs test feed — walkthrough

Paradox TEST reads your jobs from a **public link** to an XML file on GitHub—not from a file on your computer. Each person uses **their own repo** and **their own link**.

Example template (copy from here; do not use this link in Paradox):  
[https://github.com/meaganschilling/unposted-jobs-testing](https://github.com/meaganschilling/unposted-jobs-testing)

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
[https://github.com/meaganschilling/unposted-jobs-testing/blob/main/coffee_shop_test_feed.xml](https://github.com/meaganschilling/unposted-jobs-testing/blob/main/coffee_shop_test_feed.xml)

Each job is inside `<job>...</job>`. For Unposted Jobs tests, the important field is:

```xml
<unposted_job>True</unposted_job>
```

Use `True` or `False` per job. The template includes six test jobs: `COFFEE-UJ-TEST-001` through `COFFEE-UJ-TEST-006`.

---



## Step 4 — Change scenarios and publish

You can update the feed **either way**:

**Option A — Ask Cursor to change it**

Open Cursor with your repo and describe what you want, for example:

```text
In coffee_shop_test_feed.xml, set COFFEE-UJ-TEST-002 to unposted and the rest to posted, then publish the test feed.
```

You can say things like “change the unposted_job value for job 003 to True” without editing the file yourself.

**Option B — Edit the XML yourself**

1. Open `coffee_shop_test_feed.xml` in Cursor.
2. Find the job you need (e.g. change `<unposted_job>True</unposted_job>` or `<unposted_job>False</unposted_job>`).
3. **Save** the file (Cmd+S on Mac).

Then ask Cursor to push your saved file live:

```text
Publish the test feed.
```

---



### After publish — see results in Paradox TEST

Publishing only updates GitHub. Paradox still needs to pull the new file. Do this in order:

1. **Refresh Job Scrape** in Paradox TEST (usually finishes quickly).
2. When Job Scrape is done, **refresh the Master Feed**.
3. After the Master Feed refresh, check **job sync results** for your scenario (posted vs unposted).

