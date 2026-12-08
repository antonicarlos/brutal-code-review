# Changelog — Evolução `brutal-code-review` v2 (Modular / Progressive Disclosure)

**Branch:** `fix/review-scope-and-failure-matrix`  
**Base:** `main`  
**Data:** 2026-12-07

---

## 1. Visão Geral da Mudança

A skill `brutal-code-review` foi refatorada de um `SKILL.md` monolítico (212 linhas na `main`) para uma **arquitetura modular v2 com Progressive Disclosure (Lazy Loading)**, reduzindo o core [SKILL.md](SKILL.md) para **69 linhas** (100% agnóstico a projetos) e distribuindo checklists, regras por stack e templates em diretórios carregados sob demanda.

---

## 2. Alterações no Core (`SKILL.md`)

- **Despoluição & Agnóstico:** Removidas referências e cicatrizes específicas de projetos antigos (`tcloud-watch__alert-engine`, `HostId + AlertTypeId`, `200 reopening`, `422 expired window`, `InfluxDB/Telegraf`, `RESTORE DATABASE`).
- **Separação de Paths:** `[SKILL_DIR]` (realpath/`~/.antigravity`/`~/.gemini`) desacoplado de `[RULES_BOOKS_DIR]` (`${RULES_BOOKS_PATH}` ou fallback `[SKILL_DIR]/agent-rules-books/`), com índice de 14 livros sem prefixo duplicado (`./clean-code/`, etc.).
- **Flags de Execução:** Adicionadas `--fast` (apenas `P0`), `--security` (auditoria profunda de OWASP + migrations), `--base <branch>` e `--export-pr`.
- **Pre-Flight Diff Triage & Scope:**
  - Escopo obrigatório sobre `git diff <base>...HEAD` (nunca apenas `HEAD~1..HEAD`), incluindo `git diff HEAD` e arquivos *untracked* quando `git status --porcelain` não estiver vazio.
  - **Two-Pass Re-Review:** Pass 1 (*Delta Pass*) + Pass 2 (*Full-PR Regression Pass*) quando houver relatório prévio da PR.
  - Filtro de ruído (lockfiles, gerados, snapshots, bundles) e ordenação por raio de explosão: `Security/Auth & Migrations > Concurrency/Data/Financial > Business Logic > Tests > UI`.
  - Inspeção de callers/consumers fora do diff quando contratos públicos, schemas ou estado compartilhado forem alterados.
- **Taxonomia Unificada & Proof-of-Failure Gate:**
  - Níveis `P0` (Blocker), `P1` (High), `P2` (Medium) e `P3` (Low) com IDs persistentes (`P0-01`) e status (`OPEN`, `FIXED`, `ACCEPTED_DEBT`).
  - `P0`/`P1` exige obrigatoriamente: `Localização`, `Cenário de Falha`, `Referência Verificada` (somente fontes efetivamente lidas em `agent-rules-books/`, `checklists/`, `stacks/` ou `KNOWLEDGE.md` — proibido citar de memória) e `Correção Sugerida`.
- **Autonomia, Git Hygiene & Sandbox Fallback:**
  - Proibição explícita de editar código-fonte (`NEVER modify application source code`) e reforço contra feedback fabricado (*"If the code is solid, approve cleanly — NEVER manufacture feedback"*).
  - Fallback de leitura/migração para legados (`[SKILL_DIR]/KNOWLEDGE.md` e `[BASENAME].md`).
  - `WRITE SEQUENCE (MANDATORY BEFORE FINAL RESPONSE)`: (1) `.gitignore` / `.git/info/exclude` (somente se `[REPO_ROOT]/.git/` existir), (2) `code-review.md` + snapshot `review/`, (3) `pr-comments.md` automático em `P0–P2` ou `--export-pr` (ou `SKIPPED_NO_FINDINGS`), (4) ledgers de conhecimento (ou `SKIPPED_SANDBOX` se escrita externa for bloqueada).
  - Manifesto obrigatório `[ARTIFACT DELIVERY MANIFEST]` ao final de toda revisão (`CREATED`, `UPDATED`, `SKIPPED_SANDBOX`, `SKIPPED_NO_FINDINGS`, `UNCHANGED`).

---

## 3. Novos Módulos Criados (14 arquivos)

### `checklists/` (4 módulos sob demanda)
- `checklists/security-owasp.md`: IDOR/BOLA, AuthZ em endpoints, Mass Assignment, SSRF, Path Traversal, desserialização insegura, PII/segredos em logs e supply chain.
- `checklists/migrations-zero-downtime.md`: Expand & Contract, bloqueio de `DROP`/`RENAME` ativo, `CREATE INDEX CONCURRENTLY`, locks em `ALTER TABLE`, backfill em lote, plano de rollback e `DDL & Migration Scripts Exemption`.
- `checklists/distributed-resilience.md`: Dual-Write / Transactional Outbox, Optimistic Locking (`RowVersion`/`ETag`), check-then-act, simetria cross-file, timeouts HTTP, backoff + jitter, Circuit Breaker/Bulkhead, paginação, compatibilidade de contrato, `UNVERIFIED EXTERNAL CONTRACT` e FinOps (`Scan` DynamoDB, loops pagos/LLM, explosão de ingestão de logs).
- `checklists/test-harness.md`: Causal ordering em polling helpers, isolamento de fixtures `legacy`/cutover, paridade semântica de mocks e `STATE-TRANSITION FAILURE MATRIX` (4 eixos adversariais).

### `stacks/` (7 módulos por tecnologia no diff)
- `stacks/dotnet.md`: `.Result`/`.Wait()`, LINQ/alocações em hot loops, `IDisposable`, `SocketsHttpHandler`, higiene de `try/catch`.
- `stacks/python.md`: Mutable defaults, GIL/I/O blocante em `async def`, `with`/`async with`, type hints e generators.
- `stacks/go.md`: Goroutine leaks, `_ = err`, `defer` cleanup e heap escapes.
- `stacks/jvm.md`: JPA N+1, `.block()` reativo, thread pool exhaustion e `try-with-resources`.
- `stacks/node-ts-frontend.md`: Event loop blocking, floating promises, memory leaks, SPA re-renders, cleanup on unmount e paginação/export server-side.
- `stacks/databases-cache.md`: Bind variables / Hard Parse (`P0`), connection leaks (`P0`), armadilhas SQL Server/PostgreSQL/Oracle e Redis (TTL, `SCAN` vs `KEYS *`, Cache Stampede).
- `stacks/containers-cloud.md`: Hardcoded host paths, volumes persistentes, K8s limits/probes/SIGTERM, IAM/Secrets, CI `continue-on-error` e alta cardinalidade em time-series/logs.

### `templates/` (3 templates padronizados)
- `templates/review-report.md`: Cabeçalho `Diff Scope`/`Mode`, `Finding Status Tracker`, `P0–P3` com Proof-of-Failure e `[ARTIFACT DELIVERY MANIFEST]` com os 5 status.
- `templates/pr-comments.md`: Comentários curtos agrupados por `arquivo:linha` com severidade/ID e diff sugerido.
- `templates/project-knowledge.md`: Template de memória isolada preservando `## 2. Accepted Exceptions & Known Debts (DO NOT REPORT)`.

---

## 4. Base de Conhecimento, Documentação e Validação

- **`knowledge/global/KNOWLEDGE.md`:** Adicionados 2 padrões universais (*Partial-Delta Re-Review Blindness* e *E2E Polling Causal Ordering & Legacy Fixture Leak*), totalizando **51/250 linhas**.
- **`README.md`:** Atualizado com arquitetura v2, novas flags, `WRITE SEQUENCE`, higiene Git/sandbox e novo formato de output v2.
- **`test/validate.sh` & `test/validate.ps1`:** Atualizados para validar **19 checks** (orçamento `SKILL.md <= 180` linhas, zero vazamentos de projeto no core, existência física de todos os `checklists/`, `stacks/`, `templates/` e dos 14 livros sob `agent-rules-books/`, e teto `< 250` linhas em `knowledge/global/KNOWLEDGE.md`).
