---
name: postgres-review
description: "Review or write Postgres and Supabase SQL safely: tables, migrations, indexes, RLS policies, slow queries, locks, connections and pagination. Use before changing a database or when a query is slow or shows rows to the wrong user."
---

# Postgres review

Thirty short references with wrong and right SQL, and a route to the one you need. Read two or three, not all.

## Safety first
- SQL in the references is an example. Do not run it on a live database without approval.
- `EXPLAIN ANALYZE` **executes** the statement. For INSERT, UPDATE or DELETE, wrap it in `BEGIN; ... ROLLBACK;` on a test database.
- Before a migration, say: which table, how many rows, which lock, how to undo it.
- The speed gains quoted in the references are examples, not promises.

## Go to the right reference
| Symptom or task | Read |
|---|---|
| Slow query | [explain](references/monitor-explain-analyze.md), [missing indexes](references/query-missing-indexes.md) |
| Which queries cost the most | [pg_stat_statements](references/monitor-pg-stat-statements.md) |
| Filter by several columns | [composite](references/query-composite-indexes.md), [covering](references/query-covering-indexes.md) |
| Filter only active rows | [partial indexes](references/query-partial-indexes.md) |
| Which kind of index | [index types](references/query-index-types.md), [JSONB](references/advanced-jsonb-indexing.md), [text search](references/advanced-full-text-search.md) |
| One user sees another's rows | [RLS basics](references/security-rls-basics.md), [privileges](references/security-privileges.md) |
| Slow after turning on RLS | [RLS performance](references/security-rls-performance.md) |
| Too many connections | [pooling](references/conn-pooling.md), [limits](references/conn-limits.md), [idle timeout](references/conn-idle-timeout.md) |
| Prepared statement error with a pooler | [prepared statements](references/conn-prepared-statements.md) |
| Stuck or deadlocked | [short transactions](references/lock-short-transactions.md), [deadlocks](references/lock-deadlock-prevention.md) |
| Queue with several workers | [skip locked](references/lock-skip-locked.md), [advisory locks](references/lock-advisory.md) |
| New table | [data types](references/schema-data-types.md), [primary keys](references/schema-primary-keys.md), [constraints](references/schema-constraints.md), [foreign key indexes](references/schema-foreign-key-indexes.md), [names](references/schema-lowercase-identifiers.md) |
| Very large table | [partitioning](references/schema-partitioning.md), [vacuum](references/monitor-vacuum-analyze.md) |
| Page 500 is slow | [pagination](references/data-pagination.md) |
| Many calls in a loop | [N+1](references/data-n-plus-one.md), [batch insert](references/data-batch-inserts.md), [upsert](references/data-upsert.md) |

## Review steps
1. **Understand:** read the schema, policies, existing indexes and the query with real parameters.
2. **Measure:** get the plan and the time before suggesting anything. Without access, say that the advice is based on the code.
3. **Change one thing.** An index speeds up reading and slows down writing, so justify each one.
4. **Measure again** with the same data.
5. **Check access** as anonymous, as the owner and as another user. Admin tests do not prove RLS.

## Checks for Supabase projects
- RLS is on for every table in an exposed schema, with a policy for each operation used.
- An UPDATE policy limits which rows. It does not limit **which columns**: use column privileges or a trigger for fields such as role, score or balance.
- A `SECURITY DEFINER` function skips RLS. Fix its `search_path`, check the caller at the start and revoke EXECUTE from `PUBLIC`. Revoking only from `anon` leaves it open.
- Limits checked in the app and saved later can be passed by two calls at once. Check and save in the same transaction.
- A view can bypass RLS. Use `security_invoker = true` when it should follow the reader's rules.

## Deliver
| # | Problem | Evidence | Risk | Change | How to undo | Tested? |
|---|---|---|---|---|---|---|

Order by risk: exposed data, lost data, blocking, then speed.

---
Adapted from [supabase-postgres-best-practices](https://github.com/supabase/agent-skills/tree/c9be0e931b7930f7d02126d04774d904c381e7d7/skills/supabase-postgres-best-practices) by Supabase, [MIT](LICENSE). Changes: new guide by symptom, safety rules, review steps and access checks. The files in `references/` are Supabase's originals. This edition is independent and is not endorsed by Supabase.
