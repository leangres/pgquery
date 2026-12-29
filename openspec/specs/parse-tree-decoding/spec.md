# Parse tree decoding

## Purpose
Bring SQL that Postgres's own parser accepted into Lean as typed values.

## Requirements

### Requirement: Faithful parse-node taxonomy
The generated layer SHALL mirror libpg_query's protobuf definition for the pinned release, and SHALL NOT be edited by hand. No theorem is claimed about it. Evidence: `lean/Pg/Query/Generated.lean`, `//lean:generated_test`.

#### Scenario: A field looks wrong
- **WHEN** a maintainer finds a mismatch with the protobuf definition
- **THEN** the generator is corrected and the file regenerated, not patched

### Requirement: Typed statement layer
The typed layer SHALL expose a curated set of statement shapes whose fields are already decoded, so that a consumer does not read protobuf bytes. Evidence: `lean/Pg/Query/Top.lean`.

#### Scenario: Read a qualified name
- **WHEN** the decoder meets a schema-qualified relation
- **THEN** the Lean value has separate schema and name fields

### Requirement: End-to-end decoding
The decoder SHALL turn SQL into typed Lean through libpg_query. Evidence: `//tools/pgpb_to_lean_ast:SmokeFixtureTyped.lean`, checked in CI.

#### Scenario: Decode the smoke fixture
- **WHEN** CI runs the fixture SQL through the parser and the decoder
- **THEN** a non-empty typed Lean file is produced

### Requirement: Compiled distribution
The module SHALL ship as compiled oleans that a consumer can build against without listing sources. Evidence: `//lean:pgquery_oleans`.

#### Scenario: Archive contents
- **WHEN** CI inspects the olean archive
- **THEN** it holds two regular-file oleans and no symlinks
