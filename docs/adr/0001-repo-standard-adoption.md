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

Use the existing OctoMesh allocation (`mesh_` and `OCTOMESH_`). The
conformance baseline records individual legacy environment names. They include
deployment configuration, third-party credentials, and session variables.
Their existing spellings are part of the production configuration contract.
The repository remains GPL-3.0-only. Copier's rc17 license choices do not
include that identifier, so its rendering answer uses the GPL option and the
repository-owned metadata records the actual license.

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
findings when their corresponding names drop out of the scan.
