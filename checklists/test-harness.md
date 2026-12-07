# Checklist: Test Harness, E2E Runners & Adversarial Failure Matrix

Load this module when the diff modifies tests, E2E scripts, mocks/fixtures, state machines, background jobs, or external integrations.

## 1. Test Harness & E2E Runner Hygiene
- **Causal Ordering in Polling Helpers:** Waiting/polling helpers (`await_*`, `wait_for_*`) MUST assert relative/causal ordering between terminal outcomes (`success` vs `error`), never merely the existence of an event after an index/cursor.
- **Legacy & Cutover Fixture Isolation:** Test database/payload builders using compatibility flags (`legacy=True`, `v1_mode`) MUST explicitly drop or nullify post-migration columns and behaviors so cutover regressions are not masked.
- **Semantic Mock Parity:** Verify that synthetic mocks mirror real upstream status codes, error envelopes, and payload paths rather than idealized structures that produce false-positive green CI.

## 2. State-Transition Failure Matrix
When the PR alters state machines, background jobs, queues, or external HTTP integrations, `[TESTING GAPS]` MUST verify test coverage across these 4 adversarial axes:
1. **Ambiguous / Transient Upstream Responses:** Non-terminal `200` payloads, `422` validation/window rejections, and non-retryable `4xx` errors.
2. **Interrupted Predecessor & Read-After-Partial-Write Races:** Cancellation or timeout before local terminal persistence followed by a subsequent `GET`/reconciliation returning an already-created upstream resource.
3. **Poison Pill / External TTL Rejection:** Expired or rejected items (e.g., age-limit rejection) must not stall healthy queue chains or enter infinite retry loops.
4. **Cutover / Rollback with Active In-Flight Queues:** Empty new state tables coexisting with legacy jobs still in retry/in-flight during deployment cutover or rollback.
