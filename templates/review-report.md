# Code Review Report

- **Diff Scope:** `<base>...<HEAD>`
- **Mode:** `Single-Pass` | `Two-Pass Re-Review`
- **Flags:** `[default | --fast | --security | --base <branch> | --export-pr]`
- **Modules Loaded:** `[checklists/..., stacks/...]`
- **Taste Rating:** `🟢 Good taste` | `🟡 Acceptable` | `🔴 Needs improvement`

## Finding Status Tracker
| ID | Severity | Status | Location | Summary |
| :--- | :--- | :--- | :--- | :--- |
| `P0-01` | `P0` | `OPEN` / `FIXED` / `ACCEPTED_DEBT` | `path/file.ext:line` | Brief title |

## [P0 — BLOCKER] / [P1 — HIGH] (Proof-of-Failure Mandatory)
*(Every P0/P1 finding MUST include all 4 fields below; omit section if none.)*
- **`[P0-01]` Title** (`OPEN`)
  - **Localização:** `path/to/file.ext:123` (`SymbolName`)
  - **Cenário de Falha:** Concrete production impact (data loss, deadlock, security bypass, OOM).
  - **Referência Verificada:** `agent-rules-books/<book>/<file>.md` | `checklists/<file>.md` | `stacks/<file>.md` | `KNOWLEDGE.md` (ONLY cite sources actually read during this execution).
  - **Correção Sugerida:**
    ```diff
    - before
    + after
    ```

## [P2 — MEDIUM] / [P3 — LOW]
- **`[P2-01]` Title** (`OPEN`) — `path/to/file.ext:45` — Concrete improvement and rationale.

## [TESTING GAPS]
- List missing unit/integration/adversarial tests (and `STATE-TRANSITION FAILURE MATRIX` when applicable).

## [KNOWLEDGE UPDATES]
- **Project (`[SKILL_DIR]/knowledge/projects/[PROJECT_NAME].md` & `.code-review/REVIEW_KNOWLEDGE.md`):** `[summary or NONE]`
- **Global (`[SKILL_DIR]/knowledge/global/KNOWLEDGE.md`):** `[summary or NONE]`

## [RISK ASSESSMENT]
- **Overall Risk:** `🟢 LOW` | `🟡 MEDIUM` | `🔴 HIGH`
- **External Contracts:** `VERIFIED` | `UNVERIFIED EXTERNAL CONTRACT` | `N/A`
- **VERDICT:** `✅ Worth merging` | `❌ Needs rework`
- **KEY INSIGHT:** One-sentence architectural takeaway.

## [ARTIFACT DELIVERY MANIFEST]
| Artifact | Target Path | Status |
| :--- | :--- | :--- |
| Main Report | `.code-review/code-review.md` | `CREATED` / `UPDATED` / `UNCHANGED` |
| Timestamped History | `.code-review/review/<NAME>_<TS>.md` | `CREATED` |
| PR Comments (`P0–P2` or `--export-pr`) | `.code-review/pr-comments.md` | `CREATED` / `UPDATED` / `SKIPPED_NO_FINDINGS` / `UNCHANGED` |
| Local Project Mirror | `.code-review/REVIEW_KNOWLEDGE.md` | `CREATED` / `UPDATED` / `UNCHANGED` |
| Skill Project Ledger | `[SKILL_DIR]/knowledge/projects/<SLUG>.md` | `CREATED` / `UPDATED` / `SKIPPED_SANDBOX` / `UNCHANGED` |
| Skill Global Knowledge | `[SKILL_DIR]/knowledge/global/KNOWLEDGE.md` | `UPDATED` / `SKIPPED_SANDBOX` / `UNCHANGED` |
