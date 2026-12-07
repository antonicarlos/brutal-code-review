# Stack Module: Java / JVM (Spring Boot, Quarkus)

Load when the diff touches `.java`, `.kt`, `pom.xml`, or `build.gradle*` files.

- **JPA / Hibernate N+1:** Flag `@ManyToOne`/`@OneToMany` lazy fetches inside loops or hot endpoints without `JOIN FETCH` or `@EntityGraph`.
- **Reactive Stream Blocking:** Immediate `P0` for `.block()`, `.blockFirst()`, or `.blockLast()` inside WebFlux/RxJava/Mutiny reactive pipelines.
- **Thread Pool Exhaustion:** Flag unconfigured `@Async` or `Executors` using unbounded queues (`LinkedBlockingQueue` without capacity) that cause Heap OOM under load.
- **Resource Management:** Enforce `try-with-resources` for `Connection`, `ResultSet`, `InputStream`, and HTTP clients.
