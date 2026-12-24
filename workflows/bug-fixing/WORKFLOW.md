# Workflow: Bug Fixing — Vicentinos

**Objective**: Quickly fix defects while preserving invariants.

**Inputs**: bug report, reproduction steps.

**Steps**
1. Reproduce bug locally.
2. Inspect affected routes/controllers/pages.
3. Apply fix respecting soft‑delete and stock movement rules.
4. Add regression test (if applicable).
5. Run Jest/lint.
6. Request review.

**Skills**: business-rules, project-architecture.
**Agents**: senior-developer, code-reviewer.
