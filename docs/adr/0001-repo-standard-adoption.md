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

## Stage A2a

The bundled OctoMesh adapters use the rc17 Ruff policy and strict mypy.
The existing quality gate runs these checks and audits the OctoMesh Cargo
workspace with cargo-deny 0.20.2. The rc17 pin, cargo-deny 0.18.3, cannot
read the live RustSec advisory database because it rejects CVSS 4.0
scores. The OctoMesh audit uses the live database and its own policy.
The policy recognizes the license of the two first-party crates and records
the single chrono maintenance advisory while timestamp compatibility work is
pending.

To run the gate locally, install [cargo-deny 0.20.2](https://github.com/EmbarkStudios/cargo-deny/releases/tag/0.20.2)
on PATH. Run `just audit-octomesh` for the Cargo dependency checks alone.

## Stage A2b

rc18 supplies Rust 1.96.0 and cargo-deny 0.20.2. Both workspaces declare
Rust 1.96 through their Cargo manifests, and Clippy reads those declarations.
The repository-owned quality workflow uses the rc18 cargo-deny pin for its
OctoMesh audit.

The managed workflow still expects a root Cargo workspace. Retain the CI drift
and missing-root-manifest exceptions until a cutover can preserve the existing
Cargo entry points, both workspaces' coverage, and the Synapse E2EE check.
Enable managed pre-commit hooks once their Cargo check can run at the root.
Replace OctoMesh's chrono dependency with a maintained alternative that can
read existing blackboard timestamps and preserve the serialized timestamp
format, then remove the chrono advisory allowance.
Wire the full standard check
graph, including dependency audits, packaging, strict Python diagnostics across
the product code, and shell checks. Resolve new diagnostics or apply the
standard's per-finding Python ratchet for existing debt. Coordinate compatible
prefix migrations with bridge deployments and retire legacy environment
findings when their corresponding names drop out of the scan. Coordinate any
retirement of the bundled server with its clients before removing the three
legacy MCP findings.
