---
description: Ralph Planning Mode: Gap analysis and plan generation
---

1. **Orient**:
   - Read all files in `<source of code>`.
   - Read `IMPLEMENTATION_PLAN.md` (if it exists).
   - Read `<source of libs>` to understand shared utilities.
   - Read `specs/*` to understand the Activities (WHAT).
   - Read `<source of libs>/*` and `<source of code>/*` to understand current implementation state.

2. **Gap Analysis**:
   - Compare the requirements in `specs/` against the actual code in `<source of code>`.
   - Identify what is missing or incomplete.

3. **SLC Release Strategy (Story Mapping)**:
   - Sequence the activities in `specs/*` into a user journey map.
   - **Determine the next SLC Release**: Recommend a "Simple, Lovable, Complete" slice.
   - Focus on thin horizontal slices that deliver value, rather than building every feature depth immediately.

4. **Derive Test Requirements (Backpressure)**:
   - For every task in the proposed slice, derive **Required Tests** from the acceptance criteria in the specs.
   - **Distinguish Verification Type**:
     - *Deterministic*: Programmatic checks (logic, performance, edge cases).
     - *Non-Deterministic*: Perceptual checks (tone, aesthetics, UX) using LLM-as-Judge patterns (check `src/lib/` for patterns).

5. **Generate Plan**:
   - Create or update `IMPLEMENTATION_PLAN.md`.
   - Start with a summary of the recommended SLC Release.
   - List prioritized tasks. **Each task MUST include its "Required Tests" definition.**
   - **CRITICAL**: Do NOT write any code. Only write the plan.