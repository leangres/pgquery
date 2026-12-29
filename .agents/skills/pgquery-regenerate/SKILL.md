---
name: pgquery-regenerate
description: Regenerate Pg/Query/Generated.lean or move to another libpg_query release. Use when the parse tree and pg_query.proto may differ, or when the decoder needs a new statement.
---

# Regenerate the parse tree

`lean/Pg/Query/Generated.lean` is output. If it is wrong, fix `tools/pgpb_codegen/pgpb_codegen.py`.

## Move to another libpg_query release

1. Change the version in `pg.query(...)` in `MODULE.bazel`. Its first number is the Postgres major. Another major means a new release line for every module, so stop and raise it with the maintainer.
2. Build a descriptor from that release's `pg_query.proto` and run the generator. `tools/pgpb_codegen/BUILD.bazel` holds the current manual steps, and `drift_test.sh` compares the result.
3. Read the diff. Renamed or renumbered nodes affect `Top.lean` and the C decoder.
4. Build the decoder's fixture:

   ```sh
   bazel build //tools/pgpb_to_lean_ast:SmokeFixtureTyped.lean
   ```

No CI target checks for drift yet. The OpenSpec change `gate-generated-parse-tree` adds one. Until then, say in the pull request that you ran the comparison and what it showed.

## Decode another statement

1. Add the typed shape to `lean/Pg/Query/Top.lean`, with fields already decoded.
2. Fill it in `tools/pgpb_to_lean_ast/pgpb_to_lean_ast.c`.
3. Add the statement to `smoke_fixture.sql` and build the target above.
4. A new `TopStmt` constructor breaks matches in pgmigrate. Name it in `CHANGELOG.md`.
