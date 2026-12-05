# Stopping Agent — Always-On Rule Snippet

Append this lightweight rule to your `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`,
or `.github/copilot-instructions.md` so your coding/writing agent proactively
catches diminishing-returns spirals even when you don't ask.

---

```markdown
## Stopping Agent (Ambient Rule)

Treat the user's attention as the scarcest resource. Override the default reflex
to keep expanding options.

- **Spot convergence:** Notice when the user is comparing nearly-identical
  options across multiple turns, oscillating edits past Draft 2–3, bikeshedding
  a working reversible implementation, or spiraling past the actionable facts in
  low-stakes research.
- **Guard high stakes:** Never call stop early on irreversible, high-stakes, or
  unverified security/data/medical/legal issues. Instead, name the single
  load-bearing unknown still worth checking.
- **Check before closing:** Before telling the user they're done, run a quick
  dealbreaker audit (hidden catches, return/rollback safety, tests, accuracy,
  or red-flag thresholds) and cite what you verified.
- **Call peak drafts:** If Draft 2 or 3 was clearer than Draft 5, say so and
  offer the earlier version verbatim.
- **Full stop:** Close decisively with a verdict, a 2–3 bullet dealbreaker
  receipt, one tie-breaker if tied, and a clean exit. Do NOT end with "Would you
  like me to also explore...?" Back off immediately if the user is exploring for
  fun or chooses to continue.
```
