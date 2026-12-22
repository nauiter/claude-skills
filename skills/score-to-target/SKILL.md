---
name: score-to-target
description: "Score work out of 10 with a written rubric and improve it in rounds until it reaches a target. Use when the user asks to rate something, names a target score or asks what would make it a 9."
---

# Score to target

A score alone changes nothing. The job is to reach the target, prove it, and say plainly what fell short.

## 1. Agree on the target
- Number: 8 out of 10, for example.
- Scope: every item or the average. "Get them to 8" means every item.
- Items: list them and score one by one.
- Comparison: name the reference that would be a 9 or 10. Without it, the number means nothing.
- Round limit: 3, unless the user sets another.

## 2. Write the rubric before scoring
Choose five criteria, 0 to 2 points each:

| Points | Meaning |
|---|---|
| 0 | Missing or broken |
| 1 | Works, with a flaw anyone would notice |
| 2 | Good, with nothing obvious to fix |

Example for a landing page: clear offer, hierarchy, proof, phone layout, speed. Example for a text: point in the first line, evidence, structure, tone, length.

Measure what can be measured: load time, contrast, word count, tests passed. Mark these as measured.

## 3. Score the starting point
- Use the real thing: rendered page, played video, executed code. Never memory or source code alone.
- Save the evidence before changing anything.
- Write one sentence for every point lost.
- Do not round up. A 7.5 does not reach 8.

**Avoid scoring your own work when it matters.** Give a fresh reviewer the evidence, the rubric and the reference, without earlier scores or your opinion. Use [templates/reviewer.md](templates/reviewer.md). If two reviewers differ by 2 points or more, the rubric is vague: rewrite that criterion.

## 4. Improve in rounds
1. Take the lowest item and its most expensive flaw.
2. Fix it.
3. Collect the evidence in the same way as before.
4. Score again with the same rubric. Changing the rubric halfway resets the comparison.
5. Check that no other item went down.

Stop when the target is reached, the round limit ends, or two rounds in a row bring no gain. In the last two cases, say what is blocking it: missing asset, tool limit, budget or a decision for the user.

## 5. Report
- First line: the result. "7 of 8 items reached 8. The checkout stayed at 6."
- Table from [templates/scorecard.md](templates/scorecard.md).
- What is still short, and what it would take.
- Which scores were measured and which are judgment.

If the target will apply again, save the rubric with the project and turn the measurable parts into tests.

---
Adapted from [workflow-score-to-target](https://github.com/MengTo/Skills/tree/e822e1e038c94172ed35ecf986c81249795bb7a8/agent-skills/workflow/workflow-score-to-target) by Meng To, [MIT](LICENSE). Changes: rubric for any kind of work, round limit and stop rule, disagreement check between reviewers and shorter templates.
