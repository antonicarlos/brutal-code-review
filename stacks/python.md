# Stack Module: Python

Load when the diff touches `.py`, `pyproject.toml`, or `requirements*.txt` files.

- **Mutable Default Arguments:** Immediate `P0`/`P1` for mutable defaults in function signatures (`def fn(items=[]):` or `arg={}`) — require `None` + initialization inside body.
- **GIL & Event Loop Blocking:** Flag CPU-bound workloads on standard `threading` instead of `multiprocessing`/native extensions, and blocking I/O (`requests`, `time.sleep`, sync DB drivers) inside `async def` ASGI/event loops.
- **Resource Contexts:** File handles, DB cursors, and HTTP sessions must use `with` / `async with` context managers.
- **Memory & Typing:** Require explicit type hints in business logic; flag loading large datasets/files fully into memory when generators/iterators/streaming apply.
