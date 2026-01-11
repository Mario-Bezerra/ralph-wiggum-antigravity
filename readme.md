## Getting Started with Antigravity

This project is configured to work with the Antigravity IDE.

### Prerequisites
- Antigravity IDE installed.
- `ANTIGRAVITY_CLI_ALIAS` environment variable set (usually `agy`).

### Running the Loop
The `loop.sh` script is the core driver for the Ralph agent. It uses the `agy` command to interface with the AI.

1. Ensure your environment is correctly set up.
   ```bash
   # Check if the alias is set (Powershell)
   $env:ANTIGRAVITY_CLI_ALIAS
   
   # Or in Bash
   echo $ANTIGRAVITY_CLI_ALIAS
   ```

2. Run the loop:
   ```bash
   ./loop.sh
   ```

#### Architecture: Three-Phase Connection

```
Phase 1: Requirements Definition
    specs/*.md + Acceptance Criteria
    ↓
Phase 2: Planning (derives test requirements)
    IMPLEMENTATION_PLAN.md + Required Tests
    ↓
Phase 3: Building (implements with tests)
    Implementation + Tests → Backpressure
```

#### Phase 1: Requirements Definition

During the human + LLM conversation that produces specs:

- Discuss JTBD and break into topics of concern
- Use subagents to load external context as needed
- _Discuss and define acceptance criteria_ - what observable, verifiable outcomes indicate success
- Keep criteria behavioral (outcomes), not implementation (how to build it)
- LLM writes specs including acceptance criteria however makes most sense for the spec
- Acceptance criteria become the foundation for deriving test requirements in planning phase

#### Phase 2: Planning Mode Enhancement

Modify `plan.md` instruction 1 to include test derivation. Add after the first sentence:

```markdown
For each task in the plan, derive required tests from acceptance criteria in specs - what specific outcomes need verification (behavior, performance, edge cases). Tests verify WHAT works, not HOW it's implemented. Include as part of task definition.
```

#### Phase 3: Building Mode Enhancement

Modify `build.md` instructions:

_Instruction 1:_ Add after "choose the most important item to address":

```markdown
Tasks include required tests - implement tests as part of task scope.
```

_Instruction 2:_ Replace "run the tests for that unit of code" with:

```markdown
run all required tests specified in the task definition. All required tests must exist and pass before the task is considered complete.
```

_Prepend new guardrail_ (in the 9s sequence):

```markdown
999. Required tests derived from acceptance criteria must exist and pass before committing. Tests are part of implementation scope, not optional. Test-driven development approach: tests can be written first or alongside implementation.
```


#### How to Use the Enhanced Workflows

### Start a Project (SLC Planning):

- Create AUDIENCE_JTBD.md manually.

- Run /plan in Agent Manager.

- Result: Ralph generates a plan focused on the "Simple, Lovable, Complete" release, not just a laundry list of features.

### Daily Work (Strict Building):

- Run /build.

- Result: Ralph will read the test requirements from the plan and won't commit until they pass (including checking src/lib/llm-review.ts if you added aesthetic checks).

### Feature Branching (Scoped Work):

- git checkout -b ralph/new-feature

- Run /plan-work and tell the agent: "Scope this plan to the new notification system."

- Result: Ralph rewrites IMPLEMENTATION_PLAN.md to contain only notification tasks, keeping the context small and efficient.