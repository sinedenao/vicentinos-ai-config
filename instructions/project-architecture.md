# Vicentinos — Project Architecture (from read‑only audit)

## Stack
- **Backend**: Node.js/Express + Prisma 7 ORM over PostgreSQL.
- **Frontend**: React 18 (Create React App) + TanStack Query + Axios.
- **Auth**: Google OAuth 2.0 → JWT, restricted by `ALLOWED_EMAILS`.
- **Deploy**: Vercel (backend serverless; frontend static SPA).
- **Local**: Docker compose (backend:5000, frontend:3000, Postgres:5434).

## Directory Structure (observed)
backend/
  routes/         # HTTP endpoints
  controllers/    # business logic using Prisma Client directly
  prisma/         # schema.prisma, migrations, seed.js, prisma.config.ts, client.js
  middleware/     # auth.js (JWT + ALLOWED_EMAILS)
  scripts/        # legacy import ETL
frontend/src/
  pages/          # one component per route/domain
  components/     # shared UI (Layout, PageHeader, StatCard, …)
  hooks/          # query hooks (`hooks/queries/…`), custom hooks
  services/       # api.js axios instance, queryClient.js
  contexts/       # AuthContext.js
  utils/          # helpers (formatting, estoque, data)

## Data Model (Prisma schema — key entities)
- `Pessoa` — single identity table; roles via `PessoaPapel` (CONTRIBUINTE/BENFEITOR/MEMBRO/ASPIRANTE).
- `AcompanhamentoAssistencial` — case (status AGUARDANDO_APROVACAO/ATIVO/ENCERRADO).
- `AcompanhamentoIntegrante` — person↔case (TITULAR/CONJUGE/DEPENDENTE/OUTRO_MORADOR).
- `Despesa`, `BeneficioSocial`, `CondicaoSaude` — line items.
- `Visita` — recurring home visits.
- `TipoAssistencia` → `TipoAssistenciaVariante` → `VarianteItem` — extensible catalog.
- `Assistencia` → `AssistenciaItem` — actual assistance records.
- `Estoque` + `MovimentoEstoque` — quantity ledger (ENTRADA/SAIDA/DESCARTE).
- `Campanha` → `CampanhaItem` — collection campaigns.
- `Usuario` — app access (ADMIN/OPERADOR), optional `pessoaId`.
- `AtaReuniao` — JSON meeting minutes.

## Conventions
- Soft‑delete via boolean `ativo` on all records.
- `Estoque.quantidade` is a cache; updated only via MovimentoEstoque.
- All UI/business terminology in Portuguese.
- Frontend data: one query hook per resource (`hooks/queries/`), inline `useMutation` for mutations.
- Deploy flow: feature branches only; owner merges/pushes final; manual `npx prisma migrate deploy` on schema changes.
- Test suite: Jest (`__tests__/**/*.test.js`); frontend has jest tests in some files.

## Existing Claude Code setup
- `CLAUDE.md` at repo root (project instructions).
- No `.claude/settings.json` found.
- `.githooks/pre-commit` blocks secrets (.env, DB, keys) and is activated via `npm run install:all`.
