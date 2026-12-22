---
name: edge-function-access-audit
description: "Find out who can call each Supabase Edge Function and fix the open ones: verify_jwt, user and role checks, cron and webhook secrets, API keys and CORS. Use for apps built with Lovable, Bolt or Cursor, before launch or after a 401 Invalid JWT."
---

# Edge Function access audit

In many single-page apps, Edge Functions are the only server code. They hold payments, admin actions and paid AI calls, so each one needs a known caller and a check for it.

## Limits
- Reads the repository and proposes patches. It does not deploy, set secrets, rotate keys or call live endpoints.
- Never print a secret value. Name the file and the setting.
- Covers who can call a function. Table rules (RLS) need their own review.

## Steps

### 1. List what exists
```bash
find supabase/functions -mindepth 1 -maxdepth 1 -type d ! -name '_*'
grep -nE '^\[functions\.|verify_jwt' supabase/config.toml
grep -rnE 'no-verify-jwt' .github package.json scripts 2>/dev/null
grep -rnE 'getUser|getClaims|withSupabase|SERVICE_ROLE|SECRET|constructEvent|Allow-Origin' supabase/functions
```
With no entry in `config.toml`, `verify_jwt` is on. The deployed setting can differ from the file, so ask the user to confirm it in the dashboard.

### 2. Name the caller of each function
| Caller | Check required inside the function |
|---|---|
| Signed-in user | Validate the token and get the user id from it |
| Admin | The same, plus the role read from the database |
| Cron or another service | Secret in a header, compared in constant time, or a secret API key |
| Payment provider or webhook | Signature over the raw body, or a status query to the provider |
| Anyone | Written reason, rate limit and input validation |

### 3. Look for these failures
| Failure | Level |
|---|---|
| `verify_jwt = false` and no check in the code | High |
| Relying only on `verify_jwt = true` to mean "signed in". The legacy `anon` key is also a valid JWT, and it is public | High |
| User id, role, price or amount taken from the request body | High |
| Service role client used before the caller is checked | High |
| Webhook that treats any 200 or an unknown status as paid | High |
| Payment confirmed without matching it to that order and amount | High |
| Credit granted twice when two calls arrive together | High |
| Missing secret that turns the check off instead of returning an error | High |
| `Access-Control-Allow-Origin: *` in a function called only by your site | Low. CORS does not stop calls from outside a browser |
| Error message that returns internal details | Medium |

### 4. Patch

**Signed-in user, with the Supabase server package:**
```ts
import { withSupabase } from "npm:@supabase/server@1";

export default {
  fetch: withSupabase({ auth: "user" }, async (_req, ctx) => {
    // ctx.supabase follows this user's RLS. ctx.supabaseAdmin bypasses it.
    return Response.json({ id: ctx.userClaims!.id });
  }),
};
```
With this package, set `verify_jwt = false` for that function, because the check happens in the code.

**Signed-in admin, with supabase-js:**
```ts
import { createClient } from "npm:@supabase/supabase-js@2";

const cors = {
  "Access-Control-Allow-Origin": "https://your-site.com",
  "Access-Control-Allow-Headers": "authorization, apikey, content-type, x-client-info",
};
const reply = (status: number, body: unknown) => Response.json(body, { status, headers: cors });

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response(null, { headers: cors });
  const supabase = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_ANON_KEY")!, {
    global: { headers: { Authorization: req.headers.get("Authorization") ?? "" } },
  });
  const { data: { user } } = await supabase.auth.getUser();
  if (!user) return reply(401, { error: "Sign in first" });

  // Adapt the table. Users must not be able to edit their own role.
  const { data: role } = await supabase.from("user_roles").select("role").eq("user_id", user.id).eq("role", "admin").maybeSingle();
  if (!role) return reply(403, { error: "Not allowed" });

  return reply(200, { ok: true });
});
```

**Cron or internal service:**
```ts
async function sameSecret(received: string | null, expected: string | undefined) {
  if (!received || !expected) return false; // a missing secret never opens the door
  const hash = async (v: string) => new Uint8Array(await crypto.subtle.digest("SHA-256", new TextEncoder().encode(v)));
  const [a, b] = await Promise.all([hash(received), hash(expected)]);
  return a.reduce((diff, byte, i) => diff | (byte ^ b[i]), 0) === 0;
}

if (!await sameSecret(req.headers.get("x-cron-secret"), Deno.env.get("CRON_SECRET"))) {
  return new Response("Unauthorized", { status: 401 });
}
```

**Payments:** accept only the exact paid status, match provider id, order and amount, then change the order with `update ... where status = 'pending' returning id`. Deliver only when a row comes back.

**New API keys:** `sb_publishable_` and `sb_secret_` go in the `apikey` header. They are not JWTs, so sending them as `Authorization: Bearer` causes "Invalid JWT".

### 5. Verify after deploy
Give the user these tests, one per caller type:
- No token: 401.
- Only the public key: 401.
- Common user on an admin function: 403.
- Correct caller: 200.
- Same payment confirmation twice: one delivery.

Until they run, call the patches unverified.

## Deliver
| Function | Intended caller | Check found | Level | Fix |
|---|---|---|---|---|
| `send-report` | Cron | None, `verify_jwt = false` | High | Secret header |

Then the patches, highest level first, and what could not be confirmed from the repository.

## Sources
Check them before patching, since the API can change.
- https://supabase.com/docs/guides/functions/auth
- https://supabase.com/docs/guides/getting-started/migrating-to-new-api-keys

---
Adapted from [supabase-edge-function-caller-auth](https://github.com/sickn33/agentic-awesome-skills/tree/c0e36876e87bf399b51a19adbfd9fb903f864b9d/skills/supabase-edge-function-caller-auth) by getshipready, published in Agentic Awesome Skills, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Changes: rewritten steps, search commands, failure table with payments and the public key case, corrected user id field, new admin and cron examples, and post-deploy tests. This adaptation is also under CC BY 4.0.
