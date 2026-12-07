# Stack Module: Node.js, TypeScript & Frontend SPA

Load when the diff touches `.ts`, `.tsx`, `.js`, `.jsx`, `.vue`, or `package.json` files.

## Backend (Node.js / TypeScript)
- **Event Loop Blocking:** Flag synchronous I/O (`fs.readFileSync`, `execSync`) or heavy CPU/`JSON.parse` on large payloads in request handlers.
- **Floating Promises:** Flag missing `await` or `.catch()` on async calls (unhandled rejections crash processes or silently drop errors).
- **Memory Leaks:** Flag uncleaned global event listeners, closures retaining large object graphs, or unbounded module-level `Map`/`Set` caches.

## Frontend / SPA
- **State & Re-renders:** Flag unnecessary global state mutations and unmemoized context providers triggering full-tree re-renders.
- **Cleanup & Race Conditions:** Flag missing cleanup for `setInterval`/`setTimeout`, event listeners, or RxJS subscriptions on unmount, and shared modals/views overwriting state from out-of-order async responses without aborting/checking active IDs.
- **Server-Side Pagination & Export:** Ensure backend `pageSize` clamping matches frontend controls and server-side grids do not silently export only the current page.
