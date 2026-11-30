# Recipes for the zed-pascal Zed extension.

set shell := ["bash", "-c"]

# list available recipes
default:
    @just --list

# type-check the wasm target; mirrors CI
check:
    cargo check --target wasm32-wasip2

# lint; warnings are errors
lint:
    cargo clippy --target wasm32-wasip2 -- -D warnings

# format all Rust sources in place
fmt:
    cargo fmt

# fail if any Rust source is not rustfmt-clean
fmt-check:
    cargo fmt --check

# compile the Pascal test fixtures (test/justfile); needs fpc on PATH
test:
    #!/usr/bin/env bash
    set -euo pipefail
    if ! command -v fpc >/dev/null; then
        echo "error: fpc not on PATH; install FPC 3.2.2+ to compile the test fixtures"
        exit 1
    fi
    just -f test/justfile build

# release build of the extension wasm
build-wasm:
    cargo build --release --target wasm32-wasip2

# everything CI gates on: check + lint + fmt-check
all: check lint fmt-check
