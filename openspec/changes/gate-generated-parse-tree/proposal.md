# Gate the generated parse tree against its source

## Why

`Generated.lean` is committed, and nothing checks that it still matches `pg_query.proto`.
`tools/pgpb_codegen/drift_test.sh` exists, but no target runs it. Its BUILD file only
exports it and describes a manual `protoc` run. The script's own repair instructions
point at `@rules_postgres` targets, where the code lived before it was carved out.

A libpg_query bump could therefore change the parser and leave the Lean model behind,
with every check green.

## What Changes

- Regenerate the file from the pinned libpg_query inside Bazel, with a hermetic `protoc`.
- Run the existing drift script as a test target, and run that target in CI.
- Correct the script's repair instructions to this repository's targets.

## Capabilities

### New Capabilities
- `parse-tree-generation`: How the generated layer is produced and kept in step with libpg_query

### Modified Capabilities
None.

## Impact

- `tools/pgpb_codegen/` and `.github/workflows/ci.yml`.
- New dev-only dependencies for `protoc` and the Python protobuf runtime. Consumers must not inherit them.
- No change to the Lean surface unless the first run finds drift.
