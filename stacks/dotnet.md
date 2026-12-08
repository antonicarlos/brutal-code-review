# Stack Module: C# / .NET

Load when the diff touches `.cs`, `.csproj`, or `.sln` files.

- **Async/Sync Deadlocks:** Immediate `P0` for `.Result`, `.Wait()`, or `Task.Run(...).GetAwaiter().GetResult()` in request/worker paths — enforce pure `async/await` with `CancellationToken` propagation.
- **LINQ & Allocations in Hot Paths:** Flag LINQ query chains and `+` string concatenation inside hot loops; enforce `StringBuilder`, `ValueStringBuilder`, or `Span<T>`.
- **Resource Disposal:** Any `IDisposable`/`IAsyncDisposable` (`DbConnection`, `DataReader`, `Stream`, `HttpResponseMessage`) without `using`/`await using` is a `P0` leak.
- **HttpClient Socket Exhaustion / Idle Drops:** Flag manual `new HttpClient()` per request or long-lived clients without `IHttpClientFactory` / `SocketsHttpHandler` (`PooledConnectionLifetime`, `PooledConnectionIdleTimeout`).
- **Exception & Diff Hygiene:** Avoid wrapping huge legacy blocks in `try/catch` without method extraction (creates synthetic coverage collapse and diff noise).
