# Tasks

## 1. Generation

- [ ] 1.1 Add a descriptor target that reads `pg_query.proto` from `@libpg_query`. Verify that it builds on Linux with no host `protoc`.
- [ ] 1.2 Wrap `pgpb_codegen.py` as a hermetic binary and add the regeneration target. Verify that it builds.
- [ ] 1.3 Compare the first output with the committed file. Record any difference in the change before replacing the file.

## 2. Gate

- [ ] 2.1 Turn `drift_test.sh` into a test target and correct its repair message. Verify with `bazel test` on that target.
- [ ] 2.2 Edit one line of the committed file and confirm that the target fails, then restore it.
- [ ] 2.3 Add the target to the CI build job. Verify in the pull request's run.
