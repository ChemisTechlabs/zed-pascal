# AGENTS.md

## Policy

All contributions must comply with [AI_POLICY.md](AI_POLICY.md).

## Commits

Commit messages follow Conventional Commits: `<type>(<scope>): <description>`.

## Workflows

Development tasks are defined in the `justfile` ([just](https://just.systems)). Run these before submitting changes:

- `just check` — `cargo check --target wasm32-wasip2`
- `just lint` — `cargo clippy --target wasm32-wasip2 -- -D warnings`
- `just fmt-check` — verify formatting (`just fmt` to fix)
- `just test` — compile the Pascal fixtures in `test/` (requires `fpc` on PATH)
- `just all` — check + lint + fmt-check, matching the CI gate

## CI

CI (`.github/workflows/ci.yml`) runs `cargo check --target wasm32-wasip2` on stable Rust with the wasm32-wasip2 target. `just check` reproduces it locally.

## CHANGELOG

Do not hard-wrap lines in [CHANGELOG.md](CHANGELOG.md): keep each entry on a single line. The release page renders the extracted section literally, so manual line breaks show up as broken lines there.

## Query schema sync from tree-sitter-pascal

The language query schemas (`languages/pascal/*.scm`: brackets, highlights, indents, injections, locals, outline, overrides, textobjects) are synced from the sibling [tree-sitter-pascal](https://github.com/ChemisTechlabs/tree-sitter-pascal) checkout, which is canonical for them. Sync direction is tree-sitter-pascal → this repo:

1. After changing query files in tree-sitter-pascal, run `just sync-queries` in that checkout. It copies `queries/*.scm` into `languages/pascal/` here (only `*.scm` files; `languages/pascal/config.toml` is left untouched).
2. Then bump the pinned grammar `rev` for `[grammars.pascal]` in `extension.toml` to the new tree-sitter-pascal commit.
