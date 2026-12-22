---
name: programmatic-seo-planner
description: "Decide whether to create many search pages from one template and data, such as city pages, comparisons or directories, and plan them without thin content. Use before generating location, category, integration or versus pages."
---

# Programmatic SEO planner

The first answer may be "do not do it". A hundred weak pages can hurt the good ones.

This skill plans. It creates pages only when asked.

## 1. Four questions that stop the project
Answer with evidence. One "no" stops the plan until it is solved.
1. **Do people search for this pattern?** Show real queries, from Search Console or a keyword tool.
2. **Does each page have data of its own?** Swapping the city name does not count.
3. **Can the data be kept up to date?** Name the source and who maintains it.
4. **Would you publish one of these pages by hand?** If not, the template will not save it.

If it stops here, suggest the alternative: one strong page, a filterable list or a guide.

## 2. Score the opportunity
| Criterion | Points |
|---|---:|
| Unique information per page | 30 |
| Data quality and updating | 20 |
| Proven demand for the pattern | 20 |
| Fit between the search and the page | 15 |
| Realistic competition | 10 |
| Maintenance cost | 5 |

- 75 or more: go ahead with a pilot.
- 50 to 74: reduce the scope to the pages with the best data.
- Below 50: do not build.

This is a decision aid, not a Google metric. Write "unknown" for missing data and give it zero points.

## 3. Write the page rule
```text
Pattern: [category] in [district]
Address: /places/district/[district]/[category]
Exists when: 3 or more active places
Indexed when: it exists and has [unique data]
Otherwise: noindex, outside the sitemap
Leaves when: below the minimum for 60 days
```
The "exists when" line matters most. Without it, the site fills with empty combinations.

## 4. Design the template
- **Direct answer** in the first lines, taken from the data.
- **Unique block:** list, price, map, comparison or number that only this page has.
- **Conditional blocks:** they disappear when the data is missing. Never "No results".
- **Useful links:** the parent page and 3 to 6 real neighbors.
- **Title and description** with a real data point, no repeated formula with a swapped word.
- **Date and source** of the data when it changes over time.

## 5. Pilot
1. Publish 20 to 50 pages: the best ones, plus some average ones.
2. Wait four to eight weeks.
3. Compare indexed pages, impressions, clicks and actions on the site.
4. Expand only the types that worked.

## 6. When to stop
- Fewer than half of the pilot pages indexed after eight weeks.
- Impressions without clicks across the whole pattern.
- Pages competing with each other for the same search.
- Outdated data that nobody corrects.

These limits are starting points. Adjust them to the size of the site.

## Before publishing
- Two random pages, side by side, look clearly different.
- Canonical, status 200 and sitemap are correct.
- No page was generated from an empty field.
- Reviews, prices and numbers are real.

## Deliver
1. Verdict and score, with the evidence.
2. Page rule and number of pages that pass it.
3. Template with fixed, unique and conditional blocks.
4. Pilot list.
5. Risks and stop conditions.

To investigate pages already published, use [indexing-issue-audit](../indexing-issue-audit/SKILL.md).

---
Adapted from [programmatic-seo](https://github.com/coreyhaines31/marketingskills) by Corey Haines, [MIT](LICENSE), through the edition in [Agentic Awesome Skills](https://github.com/sickn33/agentic-awesome-skills/tree/c0e36876e87bf399b51a19adbfd9fb903f864b9d/skills/programmatic-seo). Changes: stop questions, new weights, page existence rule, conditional template, pilot and stop conditions.
