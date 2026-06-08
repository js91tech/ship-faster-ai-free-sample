# Prompt: Feature Scaffold

Copy everything below the line into your AI chat before starting a new feature.

---

Scaffold a new feature following existing project patterns exactly.

**Feature request:**
[Describe the feature in 2–4 sentences]

**Acceptance criteria:**
- [ ] [Criterion 1]
- [ ] [Criterion 2]
- [ ] [Criterion 3]

**Relevant existing code:**
- Similar feature to reference: @[path/to/similar/feature]
- UI primitives available: @components/ui/
- API patterns: @[path/to/api/or/services]

**Rules:**
1. Read the similar feature first — match its structure and naming
2. List the files you'll create/modify BEFORE writing code
3. Reuse existing ui/ components — don't create new primitives
4. Keep controllers/routes thin — logic in services
5. Include basic test for the happy path
6. Do NOT refactor unrelated code
7. Do NOT add new dependencies without justification

**Output order:**
1. File plan (create/modify list)
2. Implementation (minimal diffs)
3. Test file
4. Manual verification steps
