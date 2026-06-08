# Prompt: Debug an Error

Copy everything below the line into your AI chat, then paste the error and relevant file paths.

---

I'm getting an error in my project. Debug it with minimal changes — do not refactor unrelated code.

**Error:**
```
[PASTE FULL ERROR MESSAGE / STACK TRACE HERE]
```

**Where it happens:**
- File: @[path/to/file.ts]
- Trigger: [what action caused it — page load, API call, test run, deploy]

**What I expected:**
[one sentence]

**Rules:**
1. Read the error and stack trace completely before suggesting fixes
2. Inspect the files in the stack trace — start from the deepest frame
3. Propose the smallest fix that resolves the root cause
4. Do NOT rewrite unrelated files or add new dependencies
5. Do NOT disable TypeScript/linter rules to make errors go away
6. If the fix requires a schema or env change, say so explicitly
7. Run through the fix mentally — explain why it works in 2–3 sentences

Start by telling me the most likely root cause, then show the minimal diff.
