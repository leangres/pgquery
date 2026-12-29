# pgquery OpenSpec

`specs/` says what this module does today, and each requirement names the target or
file that shows it. `changes/` holds proposed work. A change is a plan, not a
capability: nothing in it is true until its tasks are done and it is archived.

## Specs

| Spec | Covers |
| --- | --- |
| [parse-tree-decoding](specs/parse-tree-decoding/spec.md) | Generated taxonomy, typed layer, decoder, distribution |

## Open changes

| Change | What it closes |
| --- | --- |
| [gate-generated-parse-tree](changes/gate-generated-parse-tree/proposal.md) | No target checks `Generated.lean` against `pg_query.proto` |

## Commands

```sh
npm install -g @fission-ai/openspec@2.4.2
openspec list
openspec status --change NAME
openspec validate --all --strict --no-interactive
```

CI runs the last command on every pull request. The `openspec-*` skills in
`.agents/skills` are OpenSpec 2.4.2's own output. Refresh them with `openspec update`
instead of editing them.
