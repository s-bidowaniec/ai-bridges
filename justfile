set shell := ["bash", "-euo", "pipefail", "-c"]
set dotenv-load := false

adapters := "tools/octomesh-cli/adapters"
bridge := "bridges/vibe-matrix-rs/Cargo.toml"
octomesh := "tools/octomesh-cli/Cargo.toml"

default:
    @just --list

setup:
    uv sync --locked
    uv sync --project {{adapters}} --locked
    uv run --locked repo-standard task versions

check: conformance docs data secrets fmt-check lint typecheck audit-octomesh test synapse

conformance:
    uv run --locked repo-standard check --root . --format json --baseline .standard/baseline.json

docs:
    uv run --locked repo-standard docs --root .

data:
    uv run --locked repo-standard data --root .

secrets:
    gitleaks git . --redact --no-banner
    gitleaks git . --staged --redact --no-banner

fmt-check:
    uv run --locked ruff format --check tests/contract {{adapters}}
    cargo +stable fmt --manifest-path {{bridge}} --all -- --check
    cargo +stable fmt --manifest-path {{octomesh}} --all -- --check

lint:
    uv run --locked ruff check tests/contract {{adapters}}
    cd bridges/vibe-matrix-rs && cargo +stable clippy --locked --workspace --all-targets -- -D warnings

typecheck:
    uv run --locked mypy

audit-octomesh:
    cargo +stable deny --manifest-path {{octomesh}} --locked check

test:
    uv run --locked pytest
    uv run --project {{adapters}} --locked pytest -v {{adapters}}/tests
    cargo +stable test --manifest-path {{bridge}} --locked --workspace
    PATH="$PWD/{{adapters}}/.venv/bin:$PATH" cargo +stable test --manifest-path {{octomesh}} --locked --workspace

synapse:
    RUSTUP_TOOLCHAIN=stable uv run --no-project --python 3.12 --with matrix-synapse==1.165.0 bash bridges/vibe-matrix-rs/tools/test-synapse-e2ee.sh python3

[positional-arguments]
standard-update VERSION *answers:
    uvx --no-config --from "git+https://github.com/s-bidowaniec/agent-repo-template.git@v$1" repo-standard task standard-update -- "$@"
