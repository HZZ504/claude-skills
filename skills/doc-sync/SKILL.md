---
name: doc-sync
description: Use when completing any SDLC phase — after plan discussion, during development, after testing, before release, after deployment, or during retrospective — to generate and update project documentation that tracks the full software development lifecycle
---

# Doc Sync — SDLC Documentation Lifecycle Manager

## Overview

Single skill with 6 phases matching the software development lifecycle. Each phase has specific input sources, document outputs, and update rules. Invoked as `/doc-sync <phase>`.

**Core principle:** Documentation is generated FROM plan discussions and code reality, not retroactively guessed. Each phase triggers the minimum set of document updates needed to keep the doc system current.

## When to Use

```dot
digraph doc_sync_trigger {
  "Plan discussion completed" -> "/doc-sync plan";
  "Code changes in progress" -> "/doc-sync dev";
  "Development complete, ready for QA" -> "/doc-sync test";
  "QA passed, ready to release" -> "/doc-sync release";
  "Deployed to production" -> "/doc-sync deploy";
  "Post-release review" -> "/doc-sync retro";
}
```

- After `/plan` or plan-mode discussion concludes and a feature design is agreed upon
- During development when tasks are completed incrementally
- After development is complete and before QA starts
- Before or during a version release
- After a production deployment
- During a post-release retrospective

## Usage

```
/doc-sync plan       # After plan discussion → generate design docs
/doc-sync dev        # During development → update task progress
/doc-sync test       # After dev complete → generate QA artifacts
/doc-sync release    # After QA passes → sync all technical docs from code
/doc-sync test       # After dev complete → generate QA artifacts
/doc-sync deploy     # After deployment → update ops docs
/doc-sync retro      # Post-release → retrospective notes + roadmap adjustments
```

## Phase Details

---

### Phase 1: `/doc-sync plan`

**Trigger:** After a `/plan` discussion or plan-mode session concludes with an agreed feature design.

**Input sources:**
- Plan file content (from `.claude/plans/*.md`)
- Conversation context (requirements, design decisions, trade-offs discussed)
- Existing `docs/` structure (for incremental updates)

**Actions:**

1. **Detect plan file** — Read the active plan from `.claude/plans/` or the plan referenced in conversation.

2. **Create feature module directory:**
   ```
   docs/features/vN-feature-name/
   ├── design.md    # Feature design spec
   └── tasks.md     # Implementation task checklist
   ```

3. **Generate `design.md`** with sections:
   - Overview (what + why, from plan discussion)
   - User interaction flow (how users use it)
   - Technical approach (architecture decisions)
   - API changes (new/modified endpoints)
   - Data model changes (new/modified tables/schemas)
   - UI components (new/modified components)
   - Dependencies (on other modules/features)
   - Open questions (unresolved from discussion)

4. **Generate `tasks.md`** with sections:
   - Backend tasks (checkboxes, estimated scope)
   - Frontend tasks (checkboxes, estimated scope)
   - Testing tasks
   - Parallel/serial execution annotations (which tasks can run simultaneously)

5. **Update existing docs (incremental Edit, never Write):**

   | Document | Update |
   |----------|--------|
   | `docs/product/roadmap.md` | Add feature to version timeline |
   | `docs/graph-intelligence/task-progress.md` | Add new task section under appropriate phase |
   | `docs/graph-intelligence/changelog.md` | Add "Planned" entry for new version |
   | `docs/features/README.md` | Add row to feature module table |

6. **Suggest ADR** — If the plan discussion involved a significant technical decision (framework choice, architecture pattern, data model trade-off), prompt the user:
   > "The plan discussed choosing X over Y. Should I create an ADR for this decision?"

   If yes, create `docs/decisions/ADR-NNN-description.md` using the existing ADR template.

**Output:** List of files created/updated with one-line description per file.

---

### Phase 2: `/doc-sync dev`

**Trigger:** During active development, when tasks are completed incrementally.

**Input sources:**
- Git diff (recent changes on the feature branch)
- `docs/features/vN-xxx/tasks.md` (current task list)
- Code changes (new files, modified files)

**Actions:**

1. **Detect feature module** — Find the active feature's `tasks.md` from `docs/features/`.

2. **Scan completed work:**
   ```bash
   git diff <base-branch>...HEAD --name-only
   git log <base-branch>..HEAD --oneline
   ```

3. **Update task checkboxes** — Cross-reference code changes against task items. Mark tasks `[x]` when:
   - The file mentioned in the task exists and has substantive content
   - The endpoint/component described in the task is implemented
   - Be conservative: only mark tasks clearly completed by the diff

4. **Update task-progress.md** — Sync the master progress tracker with feature-level task status.

**Output:** Summary of tasks marked complete, remaining task count.

**Rules:**
- Use `Edit` tool only (never `Write` for existing files)
- Only mark tasks that are clearly evidenced by the diff
- Do NOT update any other documents during dev phase

---

### Phase 3: `/doc-sync test`

**Trigger:** Development is complete, preparing for QA.

**Input sources:**
- `docs/features/vN-xxx/design.md` (feature spec)
- `docs/features/vN-xxx/tasks.md` (completed tasks)
- Code (for endpoint/component inventory)
- Existing `docs/testing/qa-checklist.md` (template)

**Actions:**

1. **Generate QA test cases** — Create or update `docs/features/vN-xxx/test-cases.md`:
   - Happy path scenarios (from design.md user flows)
   - Edge cases (empty states, boundary values, error conditions)
   - Integration test scenarios (API + frontend interaction)
   - Regression checks (existing features that might be affected)

2. **Update QA checklist** — Add feature-specific items to `docs/testing/qa-checklist.md`:
   - New UI components to verify
   - New API endpoints to test
   - New keyboard shortcuts / interactions

3. **Update test strategy** — If the feature introduces new test categories or changes the test architecture, update `docs/testing/test-strategy.md`.

**Output:** Test case count, QA checklist additions.

---

### Phase 4: `/doc-sync release`

**Trigger:** QA passed, preparing for version release. This is the most comprehensive phase.

**Input sources:**
- Git diff from base branch (full feature scope)
- All source code (for extracting current state)
- All existing docs (for cross-reference sync)

**Actions:**

1. **Sync technical docs from code** (source of truth = code):

   | Document | Sync method |
   |----------|------------|
   | `docs/graph-intelligence/api-reference.md` | Scan FastAPI route files → update endpoint table |
   | `docs/graph-intelligence/database-schema.md` | Scan SQLAlchemy models → update table definitions |
   | `docs/graph-intelligence/architecture.md` | Scan directory structure → update component tree |
   | `docs/architecture/frontend-arch.md` | Scan React components → update component hierarchy |
   | `docs/architecture/backend-arch.md` | Scan Python modules → update service layer docs |
   | `docs/architecture/data-flow.md` | Cross-reference new endpoints → add data flow chains |

2. **Version the changelog:**
   - Read `docs/graph-intelligence/changelog.md`
   - Change "Planned" → version number + date
   - Add bullet points summarizing what shipped (from git log)
   - Voice: user-facing ("You can now..."), not developer-facing ("Refactored...")

3. **Update feature design.md** — Add "Implementation Notes" section:
   - Deviations from original plan
   - Technical debt incurred
   - Performance characteristics observed

4. **Update master task-progress.md** — Mark feature phase as complete.

5. **Cross-doc consistency check:**
   - Verify all doc cross-references still resolve
   - Verify feature counts in README/index files match reality
   - Flag stale docs (not updated in 90+ days but related code changed)

6. **Update setup docs if needed:**
   - If new environment variables added → update `docs/setup/local-dev.md`
   - If new dependencies added → update `docs/architecture/tech-stack.md`
   - If new seed data scenarios → update `docs/setup/seed-data.md`

**Output:** Full document health report (same format as gstack's document-release).

**Rules:**
- This phase reads code as source of truth and updates docs to match
- Use `Edit` for existing files, `Write` only for new files
- Never auto-generate ADRs (only suggest)
- Changelog entries are polished for voice, never deleted

---

### Phase 5: `/doc-sync deploy`

**Trigger:** After deploying to production or staging environment.

**Input sources:**
- Deployment configuration (Docker Compose, nginx, env vars)
- Current `docs/ops/` documents
- Release version

**Actions:**

1. **Update deployment docs:**

   | Document | Check |
   |----------|-------|
   | `docs/ops/deployment.md` | Docker Compose config matches? Env vars current? Ports correct? |
   | `docs/ops/runbook.md` | New failure modes to document? New services to monitor? |
   | `docs/ops/monitoring.md` | New metrics/alerts needed? Health check endpoints updated? |

2. **Update security checklist** — If new endpoints or auth changes:
   - `docs/architecture/security-arch.md` — New attack surfaces? New auth flows?

3. **Verify setup docs** — Run a mental "new developer" smoke test:
   - Would `docs/setup/local-dev.md` still work for a fresh clone?
   - Are all prerequisites listed?

**Output:** Ops doc update summary.

---

### Phase 6: `/doc-sync retro`

**Trigger:** Post-release retrospective or sprint review.

**Input sources:**
- Conversation context (retrospective discussion)
- `docs/features/vN-xxx/design.md` (original plan)
- Actual implementation (what shipped)

**Actions:**

1. **Add retrospective section to design.md:**
   ```markdown
   ## Retrospective

   **Planned vs Actual:**
   - [What matched the plan]
   - [What deviated and why]

   **Lessons Learned:**
   - [Technical insights]
   - [Process improvements]

   **Tech Debt:**
   - [Items to address in future versions]
   ```

2. **Update roadmap** — Adjust future version plans based on learnings:
   - Move deferred items to next version
   - Add newly discovered requirements
   - Adjust timeline estimates

3. **Update competitive analysis** — If the feature closes or widens gaps vs competitors.

4. **Archive completed feature module:**
   - Mark status as "Shipped" in `docs/features/README.md`
   - Ensure all task checkboxes are resolved (completed or explicitly deferred)

**Output:** Retrospective summary, roadmap adjustments.

---

## Document-to-Phase Matrix

Quick reference: which documents are touched by which phase.

| Document | plan | dev | test | release | deploy | retro |
|----------|:----:|:---:|:----:|:-------:|:------:|:-----:|
| `features/vN/design.md` | **C** | | | U | | U |
| `features/vN/tasks.md` | **C** | U | | U | | |
| `features/vN/test-cases.md` | | | **C** | | | |
| `features/README.md` | U | | | | | U |
| `product/roadmap.md` | U | | | | | U |
| `graph-intelligence/task-progress.md` | U | U | | U | | |
| `graph-intelligence/changelog.md` | U | | | U | | |
| `graph-intelligence/api-reference.md` | | | | U | | |
| `graph-intelligence/database-schema.md` | | | | U | | |
| `graph-intelligence/architecture.md` | | | | U | | |
| `architecture/frontend-arch.md` | | | | U | | |
| `architecture/backend-arch.md` | | | | U | | |
| `architecture/data-flow.md` | | | | U | | |
| `architecture/tech-stack.md` | | | | U | | |
| `architecture/security-arch.md` | | | | | U | |
| `testing/qa-checklist.md` | | | U | | | |
| `testing/test-strategy.md` | | | U | | | |
| `setup/local-dev.md` | | | | U | U | |
| `setup/seed-data.md` | | | | U | | |
| `ops/deployment.md` | | | | | U | |
| `ops/runbook.md` | | | | | U | |
| `ops/monitoring.md` | | | | | U | |
| `decisions/ADR-NNN-*.md` | S | | | | | |
| `product/competitive-analysis.md` | | | | | | U |
| `glossary.md` | U | | | | | |

**Legend:** **C** = Create, **U** = Update (Edit), **S** = Suggest (ask user)

---

## Update Rules

1. **Incremental updates only** — Always use `Edit` tool on existing files. Never use `Write` to overwrite. Exception: creating new files (design.md, tasks.md, test-cases.md).

2. **Audit before update** — Read the target file first. Understand its current state. Only change what the phase requires.

3. **ADRs are suggested, not auto-generated** — During `plan` phase, if a significant decision was made, ask the user before creating an ADR.

4. **Changelog entries are sacred** — During `release` phase, add new entries and polish voice. Never delete, reorder, or regenerate existing entries.

5. **Conservative task marking** — During `dev` phase, only mark tasks `[x]` when there is clear evidence in the diff. When uncertain, leave unchecked.

6. **Cross-reference integrity** — During `release` phase, verify all internal links between docs still resolve. Flag broken links.

## Common Mistakes

| Mistake | Fix |
|---------|-----|
| Running `release` before `plan` | Each feature should go through plan → dev → test → release in order |
| Skipping `dev` phase entirely | Run `/doc-sync dev` periodically during development to keep progress current |
| Auto-generating ADRs without asking | ADRs capture human decisions — always ask before creating |
| Using `Write` on existing changelog | Always `Edit` — `Write` can clobber history |
| Marking tasks complete without diff evidence | Be conservative — only mark what you can prove from code |
| Running `deploy` before `release` | Release syncs all technical docs; deploy only touches ops docs |

## Project Structure Detection

On first run, detect the project's documentation structure:

1. Look for `docs/` directory and scan its layout
2. If `docs/features/` exists → use feature module pattern
3. If `docs/graph-intelligence/` exists → GIP project structure
4. If neither → prompt user for doc directory conventions

The skill adapts to the project's existing doc structure rather than imposing a fixed layout.
