# Workflow: Code Review — Vicentinos

**Objective**: Ensure pull requests meet quality gates.

**Inputs**: PR / diff.

**Steps**
1. Run `npm test` and linter.
2. Check secrets (pre‑commit).
3. Apply `business-rules` checklist.
4. Verify soft-delete and stock invariants.
5. Report findings (severity levels).
6. Approve or request changes.

**Skills**: business-rules, project-architecture.
**Agents**: code-reviewer.
