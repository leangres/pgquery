# pgquery

**libpg_query's parse tree, as Lean 4 — plus the C decoder that fills it.**

Postgres's own parse-node taxonomy, generated from `pg_query.proto`, with a
hand-curated typed layer over the statement shapes that downstream folds care
about.

Part of [leangres](https://github.com/leangres).

## Two AST layers, on purpose

leangres has two representations of a Postgres statement and conflating them
would be a mistake.

**This module is the reading side.** `Pg.Query.Generated` mirrors libpg_query's
protobuf faithfully — complete over Postgres's grammar, machine-generated,
regenerated wholesale on a libpg_query bump. **Nothing is proven about it.** It
exists to get real SQL into Lean.

[`pgast`](https://github.com/leangres/pgast) is the writing side: small,
hand-curated, closed, every constructor carrying a printer and a place in an
exhaustiveness lock. Deliberately *not* complete, because completeness would mean
carrying grammar corners nobody can state a theorem about.

The bridge between them is where round-trip guarantees live — emit from the typed
AST, parse with Postgres's own parser, ingest here, compare.

## Contents

| piece | what |
|---|---|
| `Pg.Query.Generated` | proto-derived enums + messages: the full parse-node taxonomy |
| `Pg.Query.Top` | hand-written typed dispatch — statement shapes with fields **pre-decoded** from protobuf bytes |
| `//tools/pgpb_to_lean_ast` | the C decoder: `.pgpb` → Lean, with `--typed` emitting `Top*Stmt` values |
| `//tools/pgpb_codegen` | regenerates `Generated.lean` from `pg_query.proto` |

`Top.lean` carries fields already decoded — a `QualifiedName` split into schema +
name, rather than a raw list of proto `String` message bytes. That pre-decoding
lives in the C tool deliberately, so the Lean side stays simple enough to reason
about.

## The pipeline

```
SQL ──sql_to_protobuf──▶ .pgpb ──pgpb_to_lean_ast --typed──▶ Lean ──▶ a fold
```

`sql_to_protobuf` comes from
[`rules_postgres`](https://github.com/tomato-bazel/rules_postgres); it is the
ruleset's tool, and this module is a consumer of it. CI exercises the whole chain
rather than just checking the C compiles.

## Dependencies

- `pgcatalog` — `Top.lean` imports `Pg.Catalog.Tables` for `ArgMode` alone, the
  proc-param direction enum. That single import is why pgquery sits above
  pgcatalog in the graph rather than beside it.
- `rules_postgres` (**non-dev**) — the C decoder is built against libpg_query's
  protobuf-c bindings and is part of this module's surface, so the libpg_query
  dependency is not gated dev-only.

Lean core otherwise. No mathlib, no batteries.

## Consuming it

```python
bazel_dep(name = "pgquery", version = "17.6.0")
```

```python
lean_library(
    name = "my_fold",
    srcs = ["MyFold.lean"],
    deps = ["@pgquery//lean:pgquery"],
)
```

CI builds compiled oleans, but no release carries them yet. `.olean` is a compacted heap image — neither
Lean-version- nor architecture-portable — so pin the same toolchain
(`leanprover/lean4:v4.30.0-rc2`) and select the artifact for your platform.

## Versioning

`<pg_major>.<pg_minor>.<patch>`. This module mirrors `pg_query.proto`, and
libpg_query releases are themselves keyed to a Postgres major (`17-6.2.2`), so the
version tracks the Postgres release modelled.

Bazel does not enforce this. The registry's admission check refuses a published graph that
mixes Postgres majors.

## Working on this module

[`AGENTS.md`](AGENTS.md) has the rules and commands for people and coding agents.
[`openspec/`](openspec/README.md) says what the module does today, with the test that
shows it, and holds the planned changes.

## Provenance

Carved from
[`tomato-bazel/rules_postgres`](https://github.com/tomato-bazel/rules_postgres)
with `git filter-repo`, history preserved. Commit hashes quoted in those messages
may refer to commits that were filtered out.

## License

MIT.
