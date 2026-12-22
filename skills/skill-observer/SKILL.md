---
name: skill-observer
description: "Use when the user corrects the method, repeats a workflow, a failure happens again, a task ends with something learned, or the user asks to review their skills."
---

# Skill observer

Logs what was learned on the spot and changes a skill only with approval.

## When to log
- The user corrects a method, format or rule.
- A failure, a block or a workaround that worked.
- A manual workflow repeated without a skill.
- Real cost (credits, tokens) that differs from the estimate.

A one-off preference for a single delivery does not count.

## How to log
One line in `skill-observations.md`, in memory or in the project folder:
`- [open] YYYY-MM-DD | target skill or NEW | what happened | evidence | suggested change | occurrences: N`

- Read the file first. If the same line exists, raise its count instead of duplicating it.
- Record only facts the user stated or the task showed. No sensitive data, passwords or keys.
- Logging is not acting: do not edit a skill in this step.

## When to propose a change
- Explicit correction from the user, or second occurrence: propose it at the end of the task.
- Everything else: collect it until the user asks for a review.
- Rule broken for the second time: propose an objective check (a required step or a script), not one more reminder.

## Review
1. Read the open lines and group them by skill.
2. Read the current SKILL.md before proposing.
3. Propose at most three changes at a time, one line each.
4. Mark the line as [proposed]. It becomes [applied] or [declined] only when the user says so.

---
Adapted from [task-observer](https://github.com/rebelytics/one-skill-to-rule-them-all) by Eoghan Henn (rebelytics.com), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Changes: shorter version, one-line log format and a proposal rule on the second occurrence. This adaptation is also under CC BY 4.0.
