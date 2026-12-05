<p align="center">
  <img src="assets/logo.svg" alt="Stopping Agent logo" width="84" height="84" />
</p>

<h1 align="center">stopping-agent</h1>

<p align="center">
  <strong>Information convergence for your LLMs.</strong><br />
  An installable skill that detects when extra effort can no longer improve a decision, draft, build, or research thread, checks for hidden dealbreakers, and gives you verified permission to stop.
</p>

<p align="center">
  Works with <strong>Claude Code</strong> · <strong>Antigravity</strong> · <strong>Cursor</strong> · <strong>Codex</strong> · <strong>Gemini CLI</strong> · <strong>Windsurf</strong> · <strong>OpenCode</strong> · <strong>Claude.ai</strong> · <strong>ChatGPT</strong> · <strong>Gemini Gems</strong>
</p>

---

```bash
npx skills add abhilashi/stopping-agent
```

---

## Why This Exists

Every app, search engine, and default LLM prompt is biased toward **continuation** (*"Here are 7 more options to consider!"*). Historically, the physical world gave you natural stopping cues: the store closed, the catalog ended. Now information is infinite, so you end up with 26 tabs open comparing headphones, rewriting a 4-sentence email for the fifth time, or bikeshedding code that already passes tests.

**Stopping Agent** replaces the LLM's default option-expansion reflex with an **information-convergence protocol**:

1. **Calibrate stakes & reversibility:** Never prematurely stop high-stakes or irreversible work; aggressively stop two-way doors once extra effort stops changing the answer.
2. **Detect convergence loops:** Spots comparison spirals, oscillating edits past Draft 2–3 (*Peak-Draft Detection*), midnight research rabbit holes, and bikeshedding.
3. **Run the Dealbreaker Audit ("Check Page 4"):** Checks asymmetric downsides first (hidden fees, return policy, known defects, tests, tone hazards, red-flag escalation rules) so stopping feels like **verified closure**, not blind surrender.
4. **Enforce a full stop:** Hands you a decisive closure card and **refuses** to append *"Would you like me to also compare 5 more options?"*
5. **Respect joy:** Never interrupts genuine curiosity, play, or deliberate craft.

---

## Install on Any LLM

### Universal (Agent Skills Open Standard)
Installs into Claude Code, Antigravity, Cursor, Codex, Gemini CLI, Windsurf, OpenCode, Cline, GitHub Copilot, and any agent supporting [`SKILL.md`](https://agentskills.io):

```bash
# Project-scoped
npx skills add abhilashi/stopping-agent

# Global (available across all workspaces)
npx skills add abhilashi/stopping-agent -g
```

Target a specific agent with `-a`:

```bash
npx skills add abhilashi/stopping-agent -a claude-code
npx skills add abhilashi/stopping-agent -a cursor
npx skills add abhilashi/stopping-agent -a codex
npx skills add abhilashi/stopping-agent -a gemini-cli
```

### Native Plugin / Extension Installs

<details>
<summary><strong>Claude Code (Plugin Marketplace)</strong></summary>

```text
/plugin marketplace add abhilashi/stopping-agent
/plugin install stopping-agent@stopping-agent
```

</details>

<details>
<summary><strong>Gemini CLI (Extension)</strong></summary>

```bash
gemini extensions install https://github.com/abhilashi/stopping-agent
```

</details>

<details>
<summary><strong>Antigravity (Native Plugin)</strong></summary>

```bash
git clone https://github.com/abhilashi/stopping-agent.git ~/.gemini/config/plugins/stopping-agent
```

Or install just the skill globally via `npx skills add abhilashi/stopping-agent -g`.

</details>

<details>
<summary><strong>Cursor (Always-On Rule)</strong></summary>

Copy [`presets/cursor-rule.mdc`](./presets/cursor-rule.mdc) into `.cursor/rules/stopping-agent.mdc`:

```bash
mkdir -p .cursor/rules
curl -sSL https://raw.githubusercontent.com/abhilashi/stopping-agent/main/presets/cursor-rule.mdc \
  -o .cursor/rules/stopping-agent.mdc
```

</details>

### Chat LLMs (ChatGPT, Claude.ai, Gemini Gems, Perplexity)

- **One-paste Custom Instructions (< 1,500 chars):** Copy the prompt block from [`presets/custom-instructions.md`](./presets/custom-instructions.md) into:
  - **ChatGPT:** *Settings → Personalization → Custom Instructions*
  - **Claude.ai:** *Settings → General → Personal Preferences* (or *Project Instructions*)
  - **Gemini:** *Gem Instructions*
  - **Perplexity:** *Space Instructions*
- **Claude.ai Web/Desktop Skills Zip:** Build a ready-to-upload zip from this repo:
  ```bash
  ./scripts/build-claude-zip.sh
  # Upload dist/stopping-agent.zip in Claude.ai -> Settings -> Capabilities -> Skills
  ```

### Optional: Always-On Ambient Mode
Skills trigger on demand (or when the model recognizes the pattern). If you want your coding or writing agent to **proactively** catch spirals in every session, append the 15-line snippet in [`presets/always-on-rule.md`](./presets/always-on-rule.md) to your `AGENTS.md`, `CLAUDE.md`, or `GEMINI.md`.

---

## How to Invoke It

Either ask explicitly:
- *"Am I done with this, or is there still a real reason to keep going?"*
- *"Compare my latest draft against earlier versions: am I improving it or polishing nerves?"*
- *"Check my shortlist for hidden dealbreakers, break the tie, and tell me when to close the tabs."*

Or let it activate automatically once a conversation crosses into diminishing returns.

---

## What It Looks Like

### 1. Verified Closure (The 26-Tab Spiral)
> **Verdict:** You're done. Pick **Hotel B**.
>
> **Why it's converged:** Your last four comparisons haven't changed the top two, and the remaining spread is $12 and a 3-minute walk.
>
> **Dealbreaker check:**
> - Free cancellation through Thursday checked and cleared
> - Recent 1-star reviews show no recurring noise, HVAC, or billing issues
> - Tie-breaker: Hotel B has a shorter airport transfer for your 7:30 AM flight
>
> **Clean exit:** Book Hotel B, close the other tabs, and keep this receipt in case you second-guess later.

### 2. Peak-Draft Detection (The 5th Rewrite)
> **Verdict:** Stop editing. **Draft 2** was your peak version.
>
> **Why it's converged:** Edits 3–5 have been oscillating on tone and adding hedging phrases that softened your actual ask. Draft 2 was clearer and warmer.
>
> **Sanity check:**
> - Names, dates, and figures match
> - Unambiguous ask with low misread risk
> - No missing context
>
> **Clean exit:** Restore Draft 2 above and hit send.

### 3. Don't Stop Yet (High-Stakes Guardrail)
> **Verdict:** Don't stop yet. **One thing** can still flip this.
>
> **What's already settled (stop revisiting these):**
> - Migration timing and schema structure are sound
> - App read path is backward-compatible
>
> **The single open question worth your time:**
> - Verify whether rolling back step 3 preserves existing foreign-key indexes on a staging snapshot.
>
> Once that's answered, you're done.

---

## Repository Layout

```text
stopping-agent/
├── skills/stopping-agent/
│   ├── SKILL.md                         # Canonical Agent Skill (Agentskills.io standard)
│   └── references/
│       ├── convergence-signals.md       # 5 loop archetypes + the Joy Exception
│       ├── dealbreaker-audit.md         # "Check Page 4" checklists + high-stakes guardrails
│       └── closure-templates.md         # Verified Closure, Peak Draft, Rabbit Hole, Don't Stop Yet
├── presets/
│   ├── custom-instructions.md           # <1,500-char drop-in for ChatGPT, Claude.ai, Gemini Gems
│   ├── always-on-rule.md                # Lightweight snippet for AGENTS.md / CLAUDE.md / GEMINI.md
│   └── cursor-rule.mdc                  # Ready-to-drop Cursor rule
├── .claude-plugin/
│   ├── plugin.json                      # Claude Code plugin manifest
│   └── marketplace.json                 # Claude Code marketplace manifest
├── plugin.json                          # Antigravity plugin manifest
├── gemini-extension.json                # Gemini CLI extension manifest
├── scripts/build-claude-zip.sh          # Builds dist/stopping-agent.zip for Claude.ai upload
└── assets/logo.svg                      # High-contrast vector icon
```

## License

[MIT](./LICENSE)
