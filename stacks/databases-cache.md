# Stack Module: Databases & Caching (SQL, Redis, NoSQL)

Load when the diff touches `.sql`, ORM queries, repository classes, or cache clients.

- **Mandatory Bind Variables & Hard Parse Suppression (`P0`):** Immediate `P0` for DML (`SELECT`, `INSERT`, `UPDATE`, `DELETE`, `MERGE`) constructing variable values via string interpolation (`$""`, `f""`), concatenation (`+`), or `sprintf`/`FromSqlRaw` string formatting. Dynamic table/column identifiers must be validated against a strict static allowlist. *(DDL/migration exemptions are governed by `checklists/migrations-zero-downtime.md`.)*
- **Connection & Cursor Leakage (`P0`):** Any `DbConnection`, `DataReader`, `Cursor`, or `Session` not wrapped in `using`/`with`/`defer` is an immediate `P0`.
- **Engine-Specific Traps:**
  - *SQL Server:* Reject implicit type conversions in `WHERE` (Index Scan vs Seek), invalid connection string keywords (`host=` instead of `Server=`, `:1433` instead of `,1433`), and unconditional `col = @col` null overwrites in heterogeneous upserts (`ISNULL(@col, col)`).
  - *PostgreSQL:* Enforce `$1`, `$2` placeholders; flag unindexed `JSONB` queries in hot paths and missing connection pooling considerations.
  - *Oracle:* Flag missing bind variables causing library cache contention and unclosed cursors.
- **Caching & Redis:**
  - *Missing TTL:* Flag cache writes without explicit expiration/TTL (silent OOM risk).
  - *Blocking Scans (`P0`):* Immediate `P0` for `KEYS *` or unbounded full scans in production — enforce `SCAN` or indexed sets.
  - *Cache Stampede:* Flag hot keys without distributed lock/mutex or stale-while-revalidate protection.
