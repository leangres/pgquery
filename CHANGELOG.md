# Changelog

## 17.6.0 — carved out of rules_postgres

`Pg.Query.*` plus the two codegen/decode tools, extracted from
`tomato-bazel/rules_postgres` with `git filter-repo`, history preserved
(11 commits). 9 files, each verified byte-identical to source by sha256.

**Its own module because it regenerates on a different clock.**
`Generated.lean` is machine-generated from `pg_query.proto` and rewritten wholesale
when libpg_query bumps; the hand-curated AST above it is edited daily. `rules_lean`
compiles a whole library in one action, so sharing a module would recompile this on
every AST edit.

**`//tools:sql_to_protobuf` repointed to `@rules_postgres//tools:sql_to_protobuf`.**
The genrule that builds the decoder's smoke fixture referenced an in-repo `//tools`
package that belongs to the ruleset, not to this module. It is rules_postgres's
tool and pgquery is a consumer of it.

**Depends on pgcatalog for one enum.** `Top.lean` imports `Pg.Catalog.Tables`
solely for `ArgMode`. That single import is why pgquery sits above pgcatalog rather
than beside it.

**Ships compiled**, and CI exercises the decoder chain — SQL through
`sql_to_protobuf`, `.pgpb` through `pgpb_to_lean_ast --typed`, out as Lean — rather
than only checking that the C compiles.

Requires `rules_lean` 0.6.1: earlier releases' `lean_olean_archive` fails on linux.
