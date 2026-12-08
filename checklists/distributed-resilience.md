# Checklist: Distributed Resilience, Data Consistency & FinOps

Load this module when the diff touches queues/messaging, background workers, HTTP clients, state machines, caching, or metered cloud/API calls.

## 1. Distributed Data Consistency & Concurrency
- **Dual-Write Problem:** Flag code that updates a database AND publishes to a message broker (Kafka, RabbitMQ, SQS) or calls an external webhook in separate non-atomic steps without a **Transactional Outbox** (risk of lost events or ghost messages on partial failure).
- **Optimistic Concurrency (`RowVersion` / `ETag`):** Concurrent state updates on shared aggregates must use optimistic locking (`rowversion`, `xmin`, `ETag`, conditional `WHERE version = @expected`) or atomic SQL transitions — never read-modify-write without version checks.
- **Check-Then-Act Race Conditions:** Flag `if (!exists) insert()` or `if (balance >= amount) deduct()` without unique constraints, atomic `MERGE`/`UPSERT`, or database-level locks.
- **Cross-File Symmetry Check:** Trace composite lookup keys, origin flags, and timestamp semantics (`CreatedAt` vs `LastModifiedAt`, UTC normalization) across producers/schedulers and consumers/reconcilers.

## 2. Network Resilience & External Contracts
- **Mandatory Timeouts:** Every HTTP client, gRPC call, DB command, or distributed lock MUST configure explicit timeouts; unbounded defaults hang worker pools indefinitely.
- **Retries with Exponential Backoff + Jitter:** Retries on transient errors (`429`, `502`, `503`, `504`, network timeouts) must use bounded attempts with exponential backoff + jitter — never tight loops or retries on `4xx` semantic/validation errors.
- **Circuit Breaker & Bulkhead:** High-volume downstream calls should isolate failure domains (circuit breaker / bounded concurrency) to prevent cascading threadpool exhaustion.
- **API & Event Contract Compatibility:** Flag breaking schema changes (removed/renamed fields, narrowed types, altered status code semantics) without versioning or backward-compatible defaults.
- **External Contract Gate:** When handling non-trivial upstream HTTP statuses or transitional payloads (e.g., `200` transitional states, `422` business rejections), verify against the external OpenAPI/doc/sibling repo in the workspace; if inaccessible, NEVER guess — flag `UNVERIFIED EXTERNAL CONTRACT` in `[RISK ASSESSMENT]`.

## 3. Messaging, Pagination & FinOps
- **Idempotency & Poison Pills:** Consumers/workers must deduplicate via idempotency keys and route unprocessable payloads to a Dead Letter Queue (DLQ) without blocking healthy items.
- **Unbounded Queries & Pagination:** Flag list endpoints or batch queries without explicit `LIMIT`/`TOP`/cursor pagination.
- **FinOps & Metered Traps:** Flag full-table NoSQL `Scan` operations (e.g., DynamoDB `Scan` instead of `Query`), unbounded paid third-party/LLM API calls inside loops, missing token/cost budgets, and excessive/unbounded log ingestion explosion (verbose payloads logged in hot paths).
