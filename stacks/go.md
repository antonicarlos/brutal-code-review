# Stack Module: Go

Load when the diff touches `.go` or `go.mod` files.

- **Goroutine Leaks:** Flag goroutines launched without `context.Context` cancellation, channels without timeouts/select exit paths, or missing `sync.WaitGroup`/`errgroup` tracking.
- **Error Handling:** Reject swallowed errors (`_ = err`). Enforce explicit propagation or wrapping (`fmt.Errorf("...: %w", err)`).
- **Resource Cleanup:** Ensure `defer resp.Body.Close()`, `defer rows.Close()`, and `defer cancel()` are invoked immediately after error checks.
- **Heap Escapes:** Flag unnecessary pointer passing for small structs in hot paths that forces escape analysis to allocate on the heap.
