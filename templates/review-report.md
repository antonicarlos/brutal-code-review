# Code Review Report

- **Diff Scope:** `<base>...<HEAD>` | **Mode:** `Single-Pass` | `Two-Pass Re-Review`
- **Flags:** `[default | --fast | --security | --base <branch> | --export-pr]`
- **Modules Loaded:** `[checklists/..., stacks/...]`
- **Taste Rating:** `🟢 Good taste — Elegant, simple solution → Just approve, don't manufacture feedback` | `🟡 Acceptable — Works but could be cleaner` | `🔴 Needs improvement — Violates fundamental principles`

---

## Finding Status Tracker
| ID | Severity | Status | Location | Summary |
| :--- | :--- | :--- | :--- | :--- |
| `P0-01` | `P0` | `OPEN` / `FIXED` / `ACCEPTED_DEBT` | `path/file.ext:line` | Brief title |

---

## [CRITICAL ISSUES] — P0 Blocker / P1 High (Proof-of-Failure Mandatory)
*(Must fix — these break fundamental principles. Every P0/P1 finding MUST include all 4 fields below; omit section if 🟢 Good taste or none.)*
- **`[P0-01]` Title** (`OPEN`)
  - **Localização:** `path/to/file.ext:123` (`SymbolName`)
  - **Cenário de Falha:** Concrete production impact (data loss, deadlock, security bypass, OOM).
  - **Referência Verificada:** `agent-rules-books/<book>/<file>.md` | `checklists/<file>.md` | `stacks/<file>.md` | `KNOWLEDGE.md` (ONLY cite sources actually read during this execution).
  - **Correção Sugerida:**
    ```diff
    - before
    + after
    ```

---

## [IMPROVEMENT OPPORTUNITIES] — P2 Medium / P3 Low
*(Should fix — violates good taste. Omit if none.)*
- **`[P2-01]` Title** (`OPEN`) — `path/to/file.ext:45` — Concrete improvement and rationale.

## [STYLE NOTES]
*(Skip most of these — only mention if it genuinely hurts maintainability; omit if none.)*

---

## [TESTING GAPS]
*(If behavior changed, this is not optional.)*
- List missing unit/integration/adversarial tests (and `STATE-TRANSITION FAILURE MATRIX` when applicable).

---

## [KNOWLEDGE UPDATES]
- **Project (`[SKILL_DIR]/knowledge/projects/[PROJECT_NAME].md` & `.code-review/REVIEW_KNOWLEDGE.md`):** `[summary or NONE]`
- **Global (`[SKILL_DIR]/knowledge/global/KNOWLEDGE.md`):** `[summary or NONE]`

---

## [RISK ASSESSMENT]
- **[Overall PR] ⚠️ Risk Assessment:** `🟢 LOW` | `🟡 MEDIUM` | `🔴 HIGH`
- **External Contracts:** `VERIFIED` | `UNVERIFIED EXTERNAL CONTRACT` | `N/A`
- **VERDICT:** `✅ Worth merging` | `❌ Needs rework`
- **KEY INSIGHT:** One-sentence architectural takeaway.

---

## [ARTIFACT DELIVERY MANIFEST]
| Artifact | Target Path | Status |
| :--- | :--- | :--- |
| Main Report | `.code-review/code-review.md` | `CREATED` / `UPDATED` / `UNCHANGED` |
| Timestamped History | `.code-review/review/<NAME>_<TS>.md` | `CREATED` |
| PR Comments (`P0–P2` or `--export-pr`) | `.code-review/pr-comments.md` | `CREATED` / `UPDATED` / `SKIPPED_NO_FINDINGS` / `UNCHANGED` |
| Local Project Mirror | `.code-review/REVIEW_KNOWLEDGE.md` | `CREATED` / `UPDATED` / `UNCHANGED` |
| Skill Project Ledger | `[SKILL_DIR]/knowledge/projects/<SLUG>.md` | `CREATED` / `UPDATED` / `SKIPPED_SANDBOX` / `UNCHANGED` |
| Skill Global Knowledge | `[SKILL_DIR]/knowledge/global/KNOWLEDGE.md` | `UPDATED` / `SKIPPED_SANDBOX` / `UNCHANGED` |
