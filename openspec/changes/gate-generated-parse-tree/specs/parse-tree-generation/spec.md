## ADDED Requirements

### Requirement: Reproducible generation
The generated layer SHALL be reproducible by one Bazel target from the pinned libpg_query release.

#### Scenario: Regenerate
- **WHEN** a maintainer builds the regeneration target
- **THEN** the output is produced without host tools

### Requirement: Drift fails the build
CI SHALL fail when the committed file differs from a fresh regeneration.

#### Scenario: libpg_query moves
- **WHEN** the pinned release changes and the file is not regenerated
- **THEN** the drift test fails and prints the command that repairs it
