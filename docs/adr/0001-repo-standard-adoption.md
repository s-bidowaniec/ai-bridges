# 0001: Adopt repo-standard in stages

Status: proposed.

## Stage A1

Install the rc17 mixed-profile standard and enable conformance and review on
GitHub. The two Rust workspaces retain their separate manifests, lockfiles, and
existing build entry points. The Matrix bridge keeps using stable Rust in its
own directory to satisfy the locked Matrix SDK. GitHub CI uses `just check` to run both
workspaces' formatting and tests, the Matrix bridge's warning-denying Clippy
check, adapter lint and tests, and the disposable Synapse E2EE test. The root
Python project locks tooling and checks the standard configuration. It does
not replace the adapter distribution.

### Namespace ownership

The rc17 registry assigns `mesh_` and `OCTOMESH_` to the standalone
`octomesh-cli` repository. ai-bridges declares `AI_BRIDGES` for future
bridge-owned environment variables and makes no MCP prefix claim. The bundled
OctoMesh server still serves `mesh_status`, `mesh_ask`, and `mesh_handoff`,
so the repository keeps the MCP capability. The conformance baseline records
those three legacy tool names individually to preserve existing clients.

The bridge reads existing deployment, credential, and session variables,
which the baseline records individually. The shipped code neither defines nor
reads any `OCTOMESH_*` environment variable. `OCTOMESH_PROTOCOL` is an HTML
comment marker used by the bundled CLI. Existing environment names keep their
current spellings.

### License metadata deviation

The authoritative repository license remains `GPL-3.0-only` in
`.repo-standard.toml`, with the existing GPL v3 text in `LICENSE`.
Copier rc17 does not offer `GPL-3.0-only`, so `.copier-answers.yml` records
`license_profile: GPL-3.0-or-later` for template rendering. Preserve the
repository-owned value and `LICENSE` across template updates. Align the
Copier answer once the template supports `GPL-3.0-only`.

## Stage A2

Resolve the root workspace requirement without breaking existing Cargo entry
points. Coordinate the standard toolchain with the Matrix SDK's Rust 1.96
minimum. Replace the CI drift exception with a managed workflow that retains
Synapse E2EE and both Rust workspaces' coverage. Enable managed pre-commit hooks once their Cargo check can run at the root.
Wire the full standard check
graph, including dependency audits, packaging, strict Python diagnostics across
the product code, and shell checks. Resolve new diagnostics or apply the
standard's per-finding Python ratchet for existing debt. Coordinate compatible
prefix migrations with bridge deployments and retire legacy environment
findings when their corresponding names drop out of the scan. Coordinate any
retirement of the bundled server with its clients before removing the three
legacy MCP findings.
