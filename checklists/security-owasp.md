# Checklist: Security & OWASP Top 10

Load this module when the diff touches authentication, authorization, API endpoints, file/URL handling, serialization, dependencies, or logging.

## 1. Broken Object-Level Authorization (IDOR / BOLA) & AuthZ
- **Endpoint AuthZ Enforcement:** Every mutating or sensitive read endpoint must enforce authentication and role/permission checks explicitly; never rely solely on UI hiding or gateway assumptions.
- **Object Ownership Verification:** Queries fetching/mutating user- or tenant-owned resources by ID (`GET /items/{id}`, `DELETE /orders/{id}`) MUST scope by the authenticated `tenantId` / `ownerId` from the verified token — never trust client-supplied `userId`/`tenantId` in body or query params.

## 2. Input & Injection Boundaries
- **Mass Assignment:** Never bind raw HTTP request bodies directly to domain entities or ORM models (`[FromBody] UserEntity`, `Model.create(req.body)`). Always use explicit allowlisted DTOs/schemas.
- **SSRF (Server-Side Request Forgery):** Any server-side HTTP fetch using user-influenced URLs/hosts must validate against an explicit domain/IP allowlist and block private/link-local ranges (`169.254.169.254`, `10.0.0.0/8`, `127.0.0.1`, `::1`).
- **Path Traversal:** File read/write/archive operations using external filenames must resolve canonical paths (`Path.GetFullPath` / `os.path.realpath`) and verify the resolved path starts with the intended base directory.
- **Unsafe Deserialization:** Block polymorphic/binary deserialization of untrusted input (`BinaryFormatter`, `pickle.loads`, `yaml.load` without `SafeLoader`, `TypeNameHandling.All`).

## 3. Secrets, PII & Supply Chain
- **PII & Secret Leakage in Logs:** Never log tokens, passwords, `Authorization` headers, API keys, or unmasked PII (CPF, email, credit card) in structured logs or exception messages.
- **Hardcoded Credentials:** Block hardcoded cloud keys, connection strings with passwords, or JWT signing secrets in source or example configs.
- **Supply Chain & Dependencies:** Flag unpinned/wildcard dependency versions, newly added unvetted packages for trivial utilities, or disabled TLS certificate verification (`InsecureSkipVerify = true`, `verify=False`, `NODE_TLS_REJECT_UNAUTHORIZED=0`).
