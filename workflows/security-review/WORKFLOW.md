# Workflow: Security Review — Vicentinos

**Objective**: Ensure every pull request complies with project security and business rules before merge.

**Inputs**: PR / diff, list of changed files.

**Steps**
1. Run `npm test` and linter → zero failures.
2. Run `npm audit` → no critical/high vulnerabilities.
3. Invoke `/security-audit` on changed files.
4. Apply `business-rules` checklist (soft‑delete, stock ledger, auth).
5. Verify no `.env` or secret files staged (pre‑commit hook).
6. Check that `Estoque.quantidade` is not edited directly; only via `MovimentoEstoque`.
7. Review `prisma` schema changes respect soft‑delete and migrations.
8. Approve merge or request changes with remediation notes.

**Skills**: security-audit, business-rules, prisma.
**Agents**: security-auditor, code-reviewer, senior-developer.

**Validations**
- No hardcoded API keys or passwords.
- Dependency vulnerabilities addressed.
- Stock quantity only updated through `MovimentoEstoque` (`ENTRADA`/`SAIDA`).
- Soft‑delete `ativo` flag respected across all models.