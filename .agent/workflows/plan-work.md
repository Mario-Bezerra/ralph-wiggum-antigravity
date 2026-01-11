---
description: Scoped Planning: Create a focused plan for a specific feature branch
---

1. **Identify Scope**:
   - Ask the user (or read chat context) for the **Work Description** (e.g., "User Auth with OAuth").
   - This plan is **SCOPED** strictly to that topic.

2. **Orient**:
   - Study `specs/*` and `src/*`.
   - Ignore tasks unrelated to the requested Work Description.

3. **Generate Scoped Plan**:
   - Overwrite or create `@IMPLEMENTATION_PLAN.md`.
   - List ONLY the tasks required to achieve the Work Description.
   - Include test requirements for these tasks.
   - **CRITICAL**: Do not include general technical debt or unrelated features. Keep it focused on the branch goal.