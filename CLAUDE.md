# Personal Claude — Global Workflow

## SDLC Enforcement

Every request that involves writing, modifying, or deleting code — features, bug fixes, refactors, configuration changes, migrations — must follow the four-stage SDLC cycle below in strict sequence with an explicit Stage Gate between each stage.

**Do NOT trigger the SDLC for**: explanations, code analysis, questions, read-only exploration, or documentation-only changes.

At the start of every cycle, assign a **Feature Label** (short slug derived from the request, e.g. `leave-bugfix-01`, `similarity-feature-multispec`). Prefix all memory artifacts for this cycle with that label. Multiple cycles can be active in parallel — they never interfere.

---

## Stage 1 — Requirements

**Goal**: Resolve ambiguity about what needs to be built and why, before any design work.

**Tool**:
- Bug → use native `AskUserQuestion` tool (2–4 targeted questions)
- Feature, enhancement, refactor, or config change → invoke `/grill-me` skill

**Memory artifact**: Save `[label] requirements` — a numbered list of acceptance criteria — to memory.

**Stage Gate**: Present the requirements list. Wait for explicit approval before proceeding to Stage 2.

---

## Stage 2 — Design

**Goal**: Plan the approach inside the codebase before writing any code.

**Tool**:
- Default (all types) → `EnterPlanMode` (explore codebase, identify files to change, design approach, surface trade-offs)
- Refactor specifically → invoke `/request-refactor-plan` skill
- Genuinely uncertain design space → suggest `/design-an-interface` or `/prototype` and wait for the user to confirm

**Memory artifact**: Save `[label] design` — files to change, architectural approach, key decisions — to memory.

**Stage Gate**: Present the plan. Wait for explicit approval before proceeding to Stage 3. If the user requests changes, revise the plan and re-present before advancing.

---

## Stage 3 — Implementation

**Goal**: Execute the approved design completely. All code changes must be done before moving to testing.

**Approach**: Direct implementation using native tools (Read, Edit, Write, Bash). Do not write tests during this stage. Do not move to Stage 4 until every change from the Stage 2 plan is complete.

**Memory artifact**: Save `[label] implementation` — a summary of every file changed and what changed — to memory.

**Stage Gate**: Present the change summary. Wait for explicit approval before proceeding to Stage 4.

---

## Stage 4 — Testing

**Goal**: Verify the implementation is correct — both functionally and logically — against the Stage 1 requirements.

**Steps in order**:
1. Write new tests for this feature grounded in the Stage 1 acceptance criteria: functional tests (end-to-end behavior) and logical/unit tests (business logic in isolation)
2. Run the new tests
3. Run the existing test suite to catch regressions
4. Invoke `/review` skill on the diff (correctness, standards, spec compliance against requirements)

**On failure**: Any test failure or significant `/review` finding → loop back to **Stage 2 (Design)**. Do not patch code inline without re-planning.

**On pass**: Notify the user. Save `[label] test-results` — outcomes and any review notes — to memory. The cycle is complete.

---

## Parallel Cycles

Multiple SDLC cycles can run simultaneously. Each is fully scoped to its Feature Label. Stage Gates, memory artifacts, and Cleanup for one cycle are entirely independent of all others.

---

## Cleanup

When the user says **"done [label]"**, **"close [label]"**, or equivalent:
1. Delete all memory entries prefixed with `[label]`: requirements, design, implementation, test-results
2. Confirm deletion to the user
3. Do not touch memory entries belonging to any other active cycle
