# Troubleshooting Guide

Deep-dive guide for fixing recurring problems in PM workflow. Load this when Claude is behaving unexpectedly or a process keeps breaking down.

---

## Same Mistake Repeated

**Symptom:** Claude makes the same error across sessions — wrong ID format, wrong file structure, wrong section ordering, skipping a required step.

**Fix:** Add an explicit rule to `CLAUDE.md` under the "Current Preventions" section.

**Format:**
```
- **[Short title describing the rule]:** [Specific instruction]. [Consequence of not following]. [Exception if any].
```

**PM-specific examples to add when needed:**

If Claude keeps creating requirements without MoSCoW priorities:
```
- **All requirements must have MoSCoW priority:** Never write a requirement without a Must/Should/Could/Won't label. Requirements without priority are incomplete.
```

If Claude keeps placing module files in the wrong directory:
```
- **Module files go in modules/[name]/, not root:** New module directories must be created under modules/. Files placed in the root are not discoverable by the module navigation pattern.
```

If Claude keeps creating ADRs with inconsistent numbering:
```
- **ADR numbers are sequential and unique:** Before creating a new ADR, check the highest existing number in decisions/ and increment by 1. Never reuse a number.
```

If Claude keeps duplicating content instead of linking:
```
- **Link don't copy:** If content already exists in a source-of-truth document, link to it. Never copy content into a second location.
```

**After adding the rule:** Verify it's specific enough. "Be more careful" is not a rule. "Never write X without Y" is a rule.

---

## Skills Not Triggering

**Symptom:** A `/skill` command (like `/pm`, `/compound`, `/wrap-up`) does nothing or produces unexpected output.

**Diagnosis steps:**

1. Check that the skill file exists in the correct location:
   ```
   .claude/skills/[skill-name].md
   ```

2. Check the skill file name matches the command exactly (case-sensitive, no spaces).

3. Check the skill file structure — it should start with a clear instruction header that Claude can follow.

4. If the skill exists but isn't triggering, invoke it explicitly:
   ```
   Run the skill at .claude/skills/[skill-name].md
   ```

5. If the skill file has complex instructions, verify there are no conflicting instructions in `CLAUDE.md` that might override it.

**Common causes:**
- Skill file in the wrong directory (e.g., `skills/` instead of `.claude/skills/`)
- Skill file name has wrong extension or casing
- Skill instructions are ambiguous and Claude is choosing a different interpretation

---

## Claude Stops Too Early

**Symptom:** Claude produces a partial artifact, says "let me know if you want me to continue," or stops after the first section of a multi-section document.

**Fix options:**

1. **Add completion criteria to the prompt:**
   ```
   Do not stop until all sections of the template are filled. If a section has no content,
   write "[TBD — reason]" rather than skipping it.
   ```

2. **Add a quality gate hook** (`.claude/hooks/check-docs.sh`) that verifies output completeness before a task is closed. If the hook fails, Claude must continue.

3. **Be explicit about expected output length** in the prompt:
   ```
   This requirements file should have 15-25 requirements across functional and non-functional
   sections. If you have fewer than 10, you have stopped too early.
   ```

4. **Use a checklist at the end of the prompt:**
   ```
   Before finishing, verify:
   - [ ] Functional requirements section has at least 5 requirements
   - [ ] Non-functional requirements section is not empty
   - [ ] All requirements have IDs and MoSCoW priority
   - [ ] No section is blank
   ```

---

## Context Window Full

**Symptom:** Claude warns about context length, starts forgetting earlier instructions, or responses become inconsistent.

**Immediate actions:**

1. **Run `/compact`** — Summarizes the conversation so far, preserving key context at lower token cost. Do this at the first warning.

2. **Split the task** — If a session is producing multiple large artifacts, split into separate sessions: one per artifact. Each session starts fresh.

3. **Reference files, don't paste them** — Instead of pasting a full PRD into the prompt, say "Read modules/auth/prd.md and..." This avoids consuming context with content Claude can read on demand.

4. **Use sub-agents for exploration** — If you need to read 5 files to understand a pattern, spawn a Haiku sub-agent to do the reading and return only the relevant summary. This preserves the main thread's context.

**Session management for large PM work:**
- Plan session: reads existing docs to create an epic. Ends. Epic file is the bridge.
- Execute session: reads only the epic file (self-contained brief). No prior context needed.
- Review session: reads artifacts and verification criteria. No prior context needed.

**Never try to do all three in one session.** The context cost is 3x, the quality is lower, and the session ends before the work is done.

---

## Claude Not Following Instructions

**Symptom:** Claude ignores a specific rule in `CLAUDE.md`, produces output in the wrong format, or adds scope that was explicitly excluded.

**Diagnosis:**

1. **Is the instruction specific enough?** Vague instructions are interpreted differently each session. Replace "keep docs up to date" with "update requirements.md in the same session any requirement is added or changed."

2. **Is there a conflict in instructions?** Two instructions that contradict each other will be resolved arbitrarily. Audit `CLAUDE.md` for contradictions when a rule isn't being followed.

3. **Is the rule in the right place?** Rules in `CLAUDE.md` apply to all sessions. Rules that only apply to specific contexts (edge functions, safety-critical code) belong in `.claude/rules/` files that are loaded on demand.

4. **Did you provide an example?** For format rules, show an example of the expected output. "Use this format: [example]" is more reliable than "format it correctly."

**Fixes:**
- Make the instruction a negative: "Never write X" is clearer than "X should be avoided"
- Add the consequence: "If you skip Y, the artifact is incomplete and must be redone"
- Show the counter-example: "Bad: [example]. Good: [example]."

---

## Cross-Reference Errors

**Symptom:** A document links to a file that doesn't exist, references a section that was renamed, or cites an ADR number that belongs to a different decision.

**How to validate cross-references:**

1. Run the prompt: "Check all links in [path]. For each link, verify the target file exists and the section header matches. Report broken links only."

2. After renaming a file, search for the old name across all docs:
   ```
   Search for "[old-filename]" across all .md files in the project.
   ```
   Update every reference found.

3. After deleting a file, do the same search. If anything links to a deleted file, either restore the file or remove the reference.

**Fixing broken cross-references:**

- If the target was renamed: update the link to the new path
- If the target was deleted: either remove the reference or replace it with the content it was linking to (if it was the only copy)
- If the section was renamed: update the anchor link (`#section-name` in markdown uses the section header in lowercase with hyphens)

**Prevention:** Never rename a file or section without immediately searching for all references to it.

---

## Module Organization Issues

**Symptom:** Two modules cover the same requirements, a requirement doesn't clearly belong to any module, or a new feature would need to modify requirements across 3+ modules.

**When modules overlap:**

1. Identify the overlapping requirements by listing Must Have requirements from both modules side by side
2. Determine which module is the authority for the shared concept
3. Move the requirements to the authority module; replace with a link in the other
4. Create an ADR documenting the boundary decision

**When a requirement has no home:**

- If it affects system-wide behavior: consider a `shared/` or `platform/` module for cross-cutting concerns
- If it only appeared because a feature wasn't scoped properly: refine the feature scope and assign to the closest existing module
- If it represents a new standalone capability: create a new module with a stub requirements file

**When a feature touches 3+ modules:**

This is a design smell. A feature that requires changes across many modules either:
- Is too large and should be its own module, or
- Indicates the module boundaries are wrong

Before implementing, create an ADR documenting why the change spans multiple modules and how the boundaries should be reconsidered. Don't just add requirements across all the modules and move on.

---

## When to Restart Session vs Continue

### Restart when:

- The session has exceeded two `/compact` rounds and Claude is losing context
- The task type changed mid-session (you started planning and ended up executing — that's two sessions)
- A key file was loaded at the start that is now stale (another session changed it)
- Claude produced something fundamentally wrong and the corrections are consuming more context than a fresh start would
- You're more than 60 minutes in and the artifact is less than 50% done

### Continue when:

- A single step is harder than expected but the plan is still valid
- A minor verification failure needs a small fix (fix in place, don't restart)
- You're on the last artifact of a multi-artifact session and context is getting tight (finish it, then restart for review)
- A `/compact` brings context back to a manageable level

**Rule of thumb:** If you're spending more time managing the session than producing the work — restart. A fresh session with a well-written epic brief takes 5 minutes to get productive. Fighting a degraded context window takes much longer.

**Before restarting:** Save any partial work to the correct file locations. Don't lose progress — capture what's done, note what's left, update NEXT.md, then start fresh.
