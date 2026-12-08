# Stack Module: Containers, Kubernetes, Cloud & Observability

Load when the diff touches `Dockerfile`, `docker-compose*`, K8s manifests, Terraform/IaC, CI workflows, or telemetry/metrics code.

- **Hardcoded Host Paths:** Flag host-specific paths (`C:\temp\`, `/mnt/c/`, user home dirs) inside containerized code; require env vars or volume mounts.
- **Ephemeral Volumes:** Database/queue containers must declare persistent volumes for data directories.
- **Kubernetes Hygiene:** Flag Deployments/StatefulSets missing CPU/Memory `requests` and `limits`, `livenessProbe`/`readinessProbe`, or graceful `SIGTERM` shutdown handling.
- **Cloud & CI Security:** Block hardcoded cloud access/secret keys (enforce IAM roles / Secrets Manager) and CI `continue-on-error: true` on test/security gates that mask real failures.
- **Time-Series & Logging Observability:**
  - *High-Cardinality Tags:* Flag time-series metrics logging unbounded high-cardinality values (GUIDs, user IDs, stack traces) as indexed **Tags** instead of **Fields** (crashes TSDB cardinality limits).
  - *Log Bloat:* Flag massive JSON/payload serialization in high-throughput loops.
