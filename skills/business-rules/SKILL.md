---
name: "business-rules"
description: "Knows Vicentinos domain rules for people, cases, stock, campaigns, and access control."
arguments: []
---

# Business Rules Skill

## Overview
Use when making changes that affect domain behavior. Evidence drawn from `backend/prisma/schema.prisma` and `CLAUDE.md`.

## Rules
- One `Pessoa` — roles via `PessoaPapel` (CONTRIBUINTE, BENFEITOR, MEMBRO, ASPIRANTE).
- Case statuses: AGUARDANDO_APROVACAO → ATIVO → ENCERRADO; soft‑delete `ativo` separate.
- Case members: TITULAR, CONJUGE, DEPENDENTE, OUTRO_MORADOR.
- Assistance catalog: TipoAssistencia → Variante → VarianteItem (reference only).
- Stock: quantity cache only; use MovimentoEstoque (ENTRADA/SAIDA/DESCARTE).
- Auth: Google OAuth → JWT; ALLOWED_EMAILS restrict access.
- `Usuario` access levels: ADMIN, OPERADOR; `pessoaId` optional.

## Checklist
- [ ] Soft‑delete respected.
- [ ] Stock changes via movement.
- [ ] No secret committed.
- [ ] CORS / ALLOWED_ORIGINS configured.
- [ ] Portuguese naming in UI/business terms.

## Validation
- Compare any change against the schema and `CLAUDE.md` rules.
- Reject direct `Estoque.quantidade` edits.
