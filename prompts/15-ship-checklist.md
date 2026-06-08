# Prompt: Ship Checklist

Copy everything below the line before every deploy or merge to main.

---

Run through a pre-ship checklist for my changes. Be strict — catch what I'd miss at 11pm.

**Changes summary:**
[what you're about to ship]

**Files changed:**
@[attach diff or list files]

**Verify each item — mark ✅ pass, ❌ fail, or ⚠️ needs attention:**

## Code quality
- [ ] Lint passes (`npm run lint` / `ruff check`)
- [ ] Typecheck passes (`npm run typecheck` / `mypy`)
- [ ] Tests pass (`npm run test` / `pytest`)
- [ ] No `console.log` / debug code left in diff
- [ ] No `@ts-ignore` / `# type: ignore` added without reason
- [ ] No commented-out code blocks

## Security
- [ ] No secrets, API keys, or tokens in diff
- [ ] Auth checks on new protected routes
- [ ] Input validation on new endpoints/forms
- [ ] No sensitive data in logs

## Database (if applicable)
- [ ] Migration file included for schema changes
- [ ] Migration is reversible or rollback plan noted
- [ ] No destructive changes without backup plan

## Frontend (if applicable)
- [ ] Works on mobile (375px width)
- [ ] Loading and error states handled
- [ ] No layout shift from missing dimensions

## SaaS (if applicable)
- [ ] Subscription checks server-side
- [ ] Stripe webhooks idempotent
- [ ] Tenant scoping on new queries

## Deploy
- [ ] Env vars documented if new ones added
- [ ] Feature flags set correctly for prod
- [ ] Rollback plan if high-risk change

**Output:**
List each item with ✅/❌/⚠️ and specific action needed for any failures.
Do NOT fix code — checklist only. I'll address failures separately.
