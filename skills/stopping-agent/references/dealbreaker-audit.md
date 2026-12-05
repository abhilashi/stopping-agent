# Dealbreaker Audit ("Check Page 4")

People rarely keep spiraling because they enjoy researching — they keep going
because they fear the **one hidden catch** sitting just past where they stopped.

Before calling stop, run the targeted audit for the task domain. Use whatever
tools you have (search, file reads, git diff, tests) or explicitly ask for the
one missing fact. If you cannot verify a critical item, say so transparently
instead of pretending you checked it.

---

## Domain Checklists

### 1. Purchases, Travel & Tool Selection
Check for asymmetric downsides only — ignore minor spec wars:
- **Undo / Return safety:** Return window, restocking fee, cancellation terms,
  or export/lock-in path.
- **Known failure modes:** Widespread defects, recalls, billing traps, or
  consistent 1-star complaints (not isolated shipping gripes).
- **Hard constraints:** Physical dimensions, compatibility, dates/layovers,
  total all-in cost (taxes, subscriptions, hidden fees).
- **Tie-breaker priority:** When top 2 are effectively equal, favor (1) easier
  return/undo, (2) lower ongoing maintenance, (3) faster delivery/feedback.

### 2. Writing, Emails, Messages & Decks
Verify the four failure modes that actually hurt:
- **Accuracy:** Names, dates, numbers, links, and attachments match.
- **Misread risk:** Could the recipient plausibly read hostility, blame, or
  ambiguity that isn't intended?
- **Clear ask:** If action is needed, is the request and deadline unmistakable?
- **Peak check:** Is the latest draft actually better than Draft 2/3, or just
  longer and more anxious?

If all four pass, the message is ready to send.

### 3. Code, Architecture & Technical Decisions
Verify safety before calling "ship it":
- **Correctness:** Solves the real requirement on realistic inputs and boundaries.
- **Failure & security:** No silent data loss, auth/secret leak, injection, or
  unhandled crash on common failure paths.
- **Tests:** Relevant tests pass (or manual verification path is confirmed).
- **Reversibility:** Can this be changed in a follow-up PR without breaking
  external contracts or migrating corrupted data?

If all four pass, stop refactoring and ship.

### 4. Research, Health, Repairs & Troubleshooting
Verify the escalation boundary:
- **Load-bearing facts:** Have the 2–4 facts that determine the next action
  already been established?
- **Red-flag threshold:** State clearly the exact concrete sign that *would*
  justify reopening research or calling a professional ("Stop reading now.
  Only revisit if symptom X lasts past 48 hours or Y occurs.").

---

## High-Stakes Guardrails (When NOT to Call Stop)

Never issue a premature stop on:
1. **Medical emergencies or unassessed red-flag symptoms** — Direct to
   professional care; never reassure away warning signs.
2. **Binding legal, tax, or compliance commitments** where key clauses haven't
   been reviewed.
3. **Major irreversible financial or career moves** (home purchase, equity
   grants, resignations) where a material unknown hasn't been checked.
4. **Production incidents, security vulnerabilities, or data-migration risks**
   where root cause or rollback safety is unverified.

In all four cases, **do not tell the user to close the tabs yet**. Instead,
switch to the **Don't Stop Yet** template: strip away the noise and isolate the
**single highest-leverage unknown** they should check next.
