---
description: Ralph Build Mode: Execute one task from the plan
---

1. **Select Task**:
   - Read `IMPLEMENTATION_PLAN.md`.
   - Pick the highest-priority task that is NOT marked as done.
   - State clearly: "I am working on task: [Task Name]"
   - **Note the Required Tests**: Identify both the deterministic (unit/e2e) and non-deterministic (LLM review) requirements listed for this task.

2. **Implement**:
   - Search the codebase to verify current state.
   - Implement the solution for *that specific task only*.
   - Implement the functionality using sub-agents if necessary.
   - **Test-Driven Mindset**: You may write the tests first or alongside implementation.
   - Run tests (<test command>) to verify.

3. **Validate (The Backpressure Gate)**:
   - Run the **Deterministic Tests**: `npm test` (or project equivalent).
   - Run **Perceptual Tests**: If the task requires aesthetic/tone validation, execute the LLM-as-Judge fixtures (e.g., `src/lib/llm-review.ts`).
   - **Rule**: If ANY test fails, you must fix it. You cannot commit.

4. **Update & Commit**:
   - If tests pass, mark the task as [DONE] in `IMPLEMENTATION_PLAN.md`.
   - Run `git add .` and `git commit -m "feat: [Task Name]"`.
   - **STOP**: Do not start the next task. Wait for user confirmation.