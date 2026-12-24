# Vicentinos — Business Rules (evidence from code + schema)

## Identity & Roles
- Every person (assistido, dependente, membro, contribuinte, benfeitor, usuário) is a single `Pessoa` record.
- Organizational roles (`PessoaPapel`) are cumulative and historical: CONTRIBUINTE, BENFEITOR, MEMBRO, ASPIRANTE.
- “Ser assistido” is **not** a role; it is derived from having an active `AcompanhamentoIntegrante`.

## Cases (AcompanhamentoAssistencial)
- Status workflow: `AGUARDANDO_APROVACAO` → `ATIVO` → `ENCERRADO`.
- Soft‑delete via `ativo` (distinct from status).
- Case holds household‑level fields: `tipoMoradia`, `valorAluguel`.

## Household composition
- `AcompanhamentoIntegrante` links Pessoa ↔ case with a role: TITULAR, CONJUGE, DEPENDENTE, OUTRO_MORADOR.
- Point‑in‑time facts stored per case: `rendaPessoal`, `situacaoTrabalho`, `estudante`.
- Related line items: `Despesa` (category+value), `BeneficioSocial` (type+value), `CondicaoSaude` (type+description).

## Visits & Assistances
- `Visita` is recurring (1:N) with `relatorio`, `parecer`.
- Assistance catalog: `TipoAssistencia` (categoria material|financeira) → `TipoAssistenciaVariante` → `VarianteItem` (reference recipe, not source of truth).
- Actual delivery: `Assistencia` → `AssistenciaItem` (quantities truly consumed from stock).

## Stock (Estoque)
- `quantidade` is a read cache, never edited directly.
- All movement via `MovimentoEstoque`: ENTRADA, SAIDA, DESCARTE.
- `AssistenciaItem` creates the corresponding SAIDA movement.
- `Campanha` / `CampanhaItem` track collection goals; when items arrive they create ENTRADA movements tagged with `campanhaId`.

## Access & Auth
- Google OAuth 2.0 → JWT; `ALLOWED_EMAILS` restricts authorized emails.
- `Usuario` has `nivelAcesso` (ADMIN / OPERADOR) and optional `pessoaId`.
- All endpoints except `/api/auth/*` pass through `middleware/auth.js`.

## Data Integrity / Security
- No direct deletes — soft‑delete via `ativo`.
- Schema changes require manual migration on production.
- Secrets never committed; `.env` blocked by pre‑commit hook.
- CORS restricted via `ALLOWED_ORIGINS`.
