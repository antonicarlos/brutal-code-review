# Companion Pass Orchestration (Strict Opt-In)

Load ONLY when `--with <skill>` / `-w <skill>` (repeatable) is passed or the user explicitly asks to run alongside another installed skill. Never execute by default.

## 1. Path Resolution Order (Follow Symlinks)
For each requested `<skill>`, resolve the first existing readable file in this order:
1. **Explicit Path:** If `<skill>` contains `/` or `\`, use `<skill>` directly (append `/SKILL.md` if it is a directory).
2. **Sibling Skill:** `[SKILL_DIR]/../<skill>/SKILL.md` (same agent skills directory).
3. **Project-Local Skill Directories:**
   - `[REPO_ROOT]/.agents/skills/<skill>/SKILL.md`
   - `[REPO_ROOT]/.claude/skills/<skill>/SKILL.md`
   - `[REPO_ROOT]/.gemini/skills/<skill>/SKILL.md`
4. **User-Global Skill Directories (if accessible):**
   - `~/.gemini/skills/<skill>/SKILL.md`
   - `~/.claude/skills/<skill>/SKILL.md`
   - `~/.agents/skills/<skill>/SKILL.md`

## 2. Non-Blocking Fallback
If `<skill>` cannot be resolved or read, DO NOT fail or abort the main review. Record a single line under `## Companion Pass: <skill>`:
`Companion Pass (<skill>): indisponível (SKILL.md não encontrado nos diretórios do agente ou bloqueado por sandbox).`

## 3. Execution Envelope (Guardrails)
- **Inherited Scope:** Audit the exact same diff, PR, or file set already resolved by the main review — NEVER re-run git discovery or re-fetch PR metadata.
- **Project Memory Suppression:** Respect Section 2 (`Accepted Exceptions & Known Debts (DO NOT REPORT)`) from `.code-review/REVIEW_KNOWLEDGE.md` and `[PROJECT_NAME].md`.
- **Deduplication:** Do NOT repeat findings with the same root cause already reported in the main pass; add only net-new findings, deeper risk analysis, or sharper fixes.
- **Read-Only Isolation:** External companion skills MUST NOT modify source code, edit `REVIEW_KNOWLEDGE.md` / knowledge ledgers, create standalone report files, or run mutating commands.
- **Language Parity:** Write output in the same language as the main review (`pt-BR` by default).

## 4. Output Placement (`WRITE SEQUENCE`)
Insert one `## Companion Pass: <skill>` section per requested skill **immediately before** `[ARTIFACT DELIVERY MANIFEST]` in BOTH `[REPO_ROOT]/.code-review/code-review.md` and `[REPO_ROOT]/.code-review/review/[NAME]_[TIMESTAMP].md`.
