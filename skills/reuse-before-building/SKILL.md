---
name: reuse-before-building
description: "Use before planning or creating a page, site, app, component, layout, automation or script. Searches the user's existing repositories first and asks whether to reuse what is there."
---

# Reuse before building

Stops the agent from building a worse version of something you already have sitting in another repository. The search comes before any plan.

## When to use
- A request for a new page, site, app, component, layout, automation, script or template.
- A request to redo or redesign something from the ground up.
- Skip it for small changes to something that already exists.

## Steps
1. Sum up what is needed in one line: type, function, style.
2. List the repositories the connection can reach. Include idle, finished and archived ones: little use does not mean low quality.
3. In each candidate, read the README, CLAUDE.md, the route list and the page and component folders first. Open full files only in the best three.
4. Search by terms in every language the user works in. For a sales page: sales, landing, checkout, pricing, offer, hero, faq, testimonials.
5. Check branches and history too, since the code may have been removed.
6. If you can reach the computer, look in the local projects folder.
7. Show up to three candidates: repository, path, what fits, what is missing.
8. Ask, with the recommended option first:
   1. Reuse the best candidate (recommended)
   2. Use it only as a reference
   3. Build from scratch
9. Plan only after the answer.

## If something fails
- Repository out of reach: name it and ask whether to grant access or go on without it. Never treat it as nonexistent.
- Nothing found: say in one line where you looked, then continue.

## Limits
- The search is read-only. Do not change the source repository.
- Reusing structure and code does not clear the text, artwork, testimonials or data of one brand or client for another project.
- Purchased or third-party template: check the license first.
- Never copy keys, passwords or .env files.
- Social proof, countdowns and limited spots only with real data.
- Copying between different versions of the same framework takes adapting. Say so first.

## Personalize
Fill this in to speed up the search. Treat it as a starting point and check it live.

- Default stack: <e.g. TypeScript, React, Tailwind>
- Local projects folder: <path>

| I need | Repository and path | Watch out for |
|---|---|---|
| Sales page | <repository> `src/pages/...` | <e.g. leave the testimonials behind> |
| Authentication | <repository> `src/...` | <e.g. bring the migrations along> |
