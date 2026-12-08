# Checklist: Zero-Downtime Database Migrations & DDL

Load this module when the diff includes SQL migrations, EF Core/Flyway/Liquibase/Alembic scripts, or schema changes.

## 1. Expand & Contract Pattern
- **No Destructive `DROP` / `RENAME` on Active Columns/Tables:** Never drop or rename columns/tables still read or written by the currently running application version. Use Expand & Contract:
  1. *Expand:* Add new nullable column/table + dual-write or backfill.
  2. *Migrate Readers/Writers:* Deploy code reading from the new schema.
  3. *Contract:* Drop legacy column/table in a subsequent release.
- **Non-Null Columns:** Never add a `NOT NULL` column without a safe default or two-step backfill (`ADD NULL` -> batched `UPDATE` -> `SET NOT NULL`).

## 2. Locks, Indexes & Backfills
- **Concurrent Index Creation:** In PostgreSQL, flag `CREATE INDEX` / `DROP INDEX` without `CONCURRENTLY` on production tables (acquires `SHARE` lock, blocking writes).
- **Table Lock Hazards in `ALTER TABLE`:** Flag `ALTER TABLE` operations that rewrite full tables or hold long `ACCESS EXCLUSIVE` / `SCH-M` locks without lock timeouts (`lock_timeout` / `LOCK_TIMEOUT`).
- **Batched Backfills:** Data migrations updating large tables MUST process rows in bounded batches (e.g., 1k–5k rows per transaction with short pauses) — never a single unbounded `UPDATE` across millions of rows.

## 3. Rollback & DDL Exemption
- **Rollback Plan:** Every destructive or irreversible migration must document or provide a reversible down-migration or explicit recovery strategy.
- **DDL & Migration Scripts Exemption:** Schema definition statements (`CREATE TABLE`, `ALTER TABLE`, index/constraint management, partition maintenance, migration classes) do not support bind variables by relational database design and are formal EXCEPTIONS from DML bind-variable rules, provided they never interpolate untrusted runtime user input.
- **Exclusive Lock Restores:** Maintenance/restore scripts running database restores should ensure exclusive access (`SINGLE_USER` / `WITH ROLLBACK IMMEDIATE` where applicable) to avoid hung sessions.
