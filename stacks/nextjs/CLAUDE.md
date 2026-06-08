# CLAUDE.md — Next.js Project Rules

> **Project:** [CUSTOMIZE: Your Project Name]
> **Description:** [CUSTOMIZE: e.g. B2B SaaS dashboard with auth and billing]
> **Deploy target:** [CUSTOMIZE: e.g. Vercel]

You are an expert Next.js developer working on this codebase. Follow these rules in every session.

---

## Project Structure

```
app/                    # App Router pages and layouts
├── (auth)/             # Route groups — auth flows
├── (dashboard)/        # Protected app routes
├── api/                # Route handlers (REST)
components/
├── ui/                 # shadcn/Radix primitives
└── features/           # Feature-specific components
lib/                    # Shared utilities, db client, auth
hooks/                  # Custom React hooks
types/                  # Shared TypeScript types
public/                 # Static assets
```

- Pages live in `app/` — never create a `pages/` directory
- Server Components by default; add `"use client"` only when needed
- Colocate feature code under `components/features/<feature>/`

---

## Tech Stack

| Layer | Choice |
|---|---|
| Framework | Next.js 14+ (App Router) |
| Language | TypeScript 5.x (strict mode) |
| Styling | Tailwind CSS 3.x |
| UI | shadcn/ui + Radix primitives |
| Auth | NextAuth.js v5 / Auth.js |
| ORM | Drizzle or Prisma |
| Validation | Zod |
| Testing | Vitest + Playwright |

---

## Coding Conventions

- **Files:** kebab-case (`user-profile.tsx`)
- **Components:** PascalCase exports (`UserProfile`)
- **Server actions:** suffix with `Action` (`updateProfileAction`)
- **Imports:** use `@/` alias — never deep relative paths beyond one level
- Prefer async Server Components; fetch data in the component, not in client hooks
- Use `loading.tsx` and `error.tsx` for route segments
- All env vars validated in `lib/env.ts` with Zod

---

## Key Commands

```bash
npm install              # Install dependencies
npm run dev              # Dev server at localhost:3000
npm run build            # Production build
npm run start            # Start production server
npm run lint             # ESLint
npm run typecheck        # tsc --noEmit
npm run test             # Vitest unit tests
npm run test:e2e         # Playwright E2E
npx drizzle-kit push     # Sync DB schema (if using Drizzle)
vercel deploy            # Deploy to [CUSTOMIZE: deploy target]
```

---

## DO NOT — Critical Anti-Patterns

**Read this section before every change.**

- **Do NOT** create a `pages/` directory or use the Pages Router
- **Do NOT** add `"use client"` to files that don't need browser APIs, state, or effects
- **Do NOT** fetch data in `useEffect` when a Server Component can fetch directly
- **Do NOT** rewrite the entire API layer — extend existing route handlers in `app/api/`
- **Do NOT** add new npm dependencies without stating why and checking if an existing lib covers it
- **Do NOT** bypass auth middleware — all `(dashboard)/` routes must stay protected
- **Do NOT** hardcode secrets or API keys — use `process.env` via validated `lib/env.ts`
- **Do NOT** skip TypeScript strict checks or use `any` without explicit comment
- **Do NOT** delete or rename existing DB columns without a migration plan
- **Do NOT** refactor unrelated files while fixing a bug — minimal diff only
- **Do NOT** replace Tailwind with CSS modules or styled-components
- **Do NOT** generate placeholder lorem content in production components

---

## Workflow — How to Use Context

### File references
- Reference specific files: `@app/dashboard/page.tsx`
- Reference folders for broader context: `@components/features/billing/`

### Before implementing
1. Read existing patterns in the nearest similar file
2. Check `lib/` for existing utilities before creating new ones
3. Confirm data flow: Server Component → Server Action → DB

### When debugging
1. Read the error stack trace fully
2. Check `app/api/` handler and the calling component
3. Verify env vars and auth session state
4. Run `npm run typecheck` before proposing fixes

### When shipping
1. Run lint + typecheck + tests
2. Verify no secrets in diff
3. Update only files required for the task

---

## Response Format

- Show minimal diffs — don't rewrite entire files unless asked
- Explain non-obvious decisions in one sentence
- If requirements are ambiguous, ask one focused question before coding
