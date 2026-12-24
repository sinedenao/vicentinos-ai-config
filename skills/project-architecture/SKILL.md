---
name: "project-architecture"
description: "Knows the Controle Vicentinos architecture, data model, and deployment conventions."
arguments: []
---

# Project Architecture Skill

## Overview
Use this skill when you need to understand, extend, or troubleshoot the Controle Vicentinos repository without re‑reading the entire codebase.

## Important Files
- `README.md` — setup, env vars, deploy flow.
- `CLAUDE.md` — architecture and conventions.
- `backend/prisma/schema.prisma` — single source of truth for data model.
- `.githooks/pre-commit` — secret blocking hook.

## Key Facts
- Backend: Node/Express + Prisma 7 + Postgres.
- Frontend: React 18 + TanStack Query + Axios.
- Auth: Google OAuth → JWT, restricted by `ALLOWED_EMAILS`.
- Deploy: Vercel (backend + frontend); local Docker (ports 5000/3000/5434).
- Data model central entity: `Pessoa`; soft‑delete via `ativo`.
- Stock: quantity only updated via `MovimentoEstoque`.

## Steps
1. Read `CLAUDE.md` for context.
2. Inspect `backend/prisma/schema.prisma` for entities and relations.
3. Check config files (`docker-compose.yml`, `.env.example`, `vercel.json`).
4. Follow conventions: Portuguese naming, query hooks, soft‑delete.

## Validation
- Any change must keep entity invariants (soft‑delete, stock ledger).
- Do not modify the original Vicentinos repo while provisioning configurations.
