---
name: indexing-issue-audit
description: "Find out why pages are missing from Google and in what order to fix them, using Search Console exports, sitemap, robots, canonical, status codes and page quality. Use for Discovered or Crawled currently not indexed, duplicates, soft 404 and sudden drops."
---

# Indexing issue audit

Not every page should be indexed. The goal is that the pages that matter are, and that the rest stop getting in the way.

## Limits
- Diagnosis and proposal. Changing robots, redirects, canonicals or deleting pages needs approval.
- Crawl only sites the user controls, slowly, and never open URLs that change data.
- Nobody can guarantee indexing. A status in Search Console says what happened, not why.

## Ask for
1. The "Page indexing" export from Search Console, with examples for each reason.
2. The sitemap address.
3. The page types that bring customers.

Without the export, do the technical checks and say that the real status is unknown.

## Steps

### 1. Sort before fixing
Put each affected URL in one group:

| Group | Action |
|---|---|
| Should be indexed | Investigate |
| Should not be (filters, login, thank-you page) | Confirm it is out on purpose, then ignore it |
| Should not exist | 404, 410 or redirect |

Most "problems" end here.

### 2. Read the reason
| Search Console says | Check first |
|---|---|
| Discovered, currently not indexed | Internal links to the page, server speed, too many weak URLs |
| Crawled, currently not indexed | Thin or repeated content, empty page before JavaScript |
| Duplicate, Google chose a different canonical | Near-identical pages, conflicting canonical, links or sitemap |
| Alternate page with proper canonical | Usually correct |
| Excluded by noindex | Whether the tag is intentional, in the HTML and in the header |
| Blocked by robots.txt | Whether the rule catches more than intended |
| Soft 404 | "Not found" or empty page that answers 200 |
| Page with redirect | Old URL in the sitemap or in internal links |
| Server error (5xx) | Logs from the same date |

### 3. Test one page of each type
```bash
URL="https://example.com/page"
curl -sSIL "$URL" | grep -iE '^HTTP|^location|^x-robots-tag'
curl -sS "$URL" | grep -oiE '<title>[^<]*|<link[^>]*canonical[^>]*>|<meta[^>]*robots[^>]*>'
curl -sS "https://example.com/this-page-does-not-exist" -o /dev/null -w '%{http_code}\n'
```
The last command should print 404. Many single-page apps print 200, and every wrong address becomes a soft 404.

For JavaScript sites, compare the raw HTML with the rendered page. Main text, title, canonical and links should not depend on a click or on login. Confirm with the URL inspection tool, which shows what Google received.

### 4. Check the sitemap
- Only final URLs that answer 200, are canonical and can be indexed.
- `lastmod` changes only when the content changes.
- Every important page is there **and** receives at least one internal link.

### 5. Check the quality
Take ten pages of the affected type. For each one: what does it have that no other page on the site has? If only the name changes, merge, enrich or remove them. No technical fix solves this.

### 6. Fix in this order
1. Server errors and accidental blocks.
2. Wrong `noindex` or canonical.
3. Real 404 for pages that do not exist.
4. Sitemap and internal links.
5. Content of the pages that matter.
6. Merging or removing the weak ones.

## Common mistakes
- Blocking a page in robots.txt to remove it from Google. Blocked, it cannot show its `noindex`. Allow crawling until it leaves.
- Redirecting every removed page to the home page. It becomes a soft 404.
- Asking for indexing page by page without fixing the cause.
- Changing everything at once, so nobody knows what worked.

## Deliver
| # | Reason | Pages | Evidence | Likely cause | Fix | Priority | Confidence |
|---|---|---:|---|---|---|---|---|

Mark each cause as **confirmed** or **hypothesis**. End with the first three actions, how to validate them in Search Console and the date to look again: two to four weeks later.

## Sources
- https://support.google.com/webmasters/answer/7440203
- https://developers.google.com/search/docs/crawling-indexing/robots/intro

---
Adapted from [indexing-issue-auditor](https://github.com/sickn33/agentic-awesome-skills/tree/c0e36876e87bf399b51a19adbfd9fb903f864b9d/skills/indexing-issue-auditor) by WHOISABHISHEKADHIKARI, published in Agentic Awesome Skills, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Changes: rewritten around sorting pages first, table of Search Console reasons, commands, single-page app checks, fix order and confidence column. This adaptation is also under CC BY 4.0.
