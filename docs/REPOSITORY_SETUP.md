# Private repository bootstrap — 22 September 2026

## Scope and provenance

The repository `david-arruga/ATL-LEAN-PATH2` was checked as private before writing. Development is isolated in `development/m1-verification`, based on the initial commit `d1410a13cf0c526f17ba6ae473b1139273747010`. No merge into `main`, visibility change, release or modification of PATH1 is authorized by this bootstrap.

The six Lean files (four proof modules, aggregate import and inspection entry) are copied byte-for-byte from `PATH2_LEAN_M1_L0_v002.zip`. Their original Git blob identities are listed in `provenance/V002_LEAN_BLOBS.json`. The evidence helper, tests, pins and expected-report list are retained. Repository README and workflow are new infrastructure, not new proof evidence or a thesis revision. The academic MAIN/PDF remains v0.02 as delivered separately.

## Why a read-only dependency credential is needed

PATH1 is another private repository. GitHub's automatic `GITHUB_TOKEN` is scoped to the repository running the workflow and does not automatically grant read access to PATH1. We retain the agreed dependency at an exact commit rather than copying all upstream proofs or changing their visibility. Official checkout documentation: https://github.com/actions/checkout#checkout-multiple-repos-private

An owner can create a fine-grained personal access token with:

- resource owner `david-arruga`;
- repository access **Only select repositories: ATL-LEAN**;
- repository permission **Contents: Read-only** (Metadata read access is implicit);
- a short appropriate expiry, such as 30 days.

Save its value in **ATL-LEAN-PATH2 → Settings → Secrets and variables → Actions → New repository secret** with the exact name `PATH1_READ_TOKEN`. Do not paste its value into chat or committed files. The token does not need write, workflow-management or administration permissions. After setup, rerun the failed verification job; no merge or public release is necessary.

Official guidance: https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens and https://docs.github.com/en/actions/security-for-github-actions/security-guides/using-secrets-in-github-actions

## Workflow stages and failure semantics

1. Require a private repository and check out the exact PATH2 source commit.
2. Run static pin/report/source checks and the 12 tests of the reporting helper.
3. Require `PATH1_READ_TOKEN`. If absent, record `PRIVATE_DEPENDENCY_ACCESS_BLOCKED` and fail before any Lean compilation. This is not a theorem failure and not a successful theorem check.
4. Check out PATH1 at the fixed commit, with credential persistence disabled; verify the revision and manifest.
5. Install the pinned Lean toolchain and restore only dependency caches through the pinned lean-action. No toolchain or dependency upgrades are requested.
6. Run `scripts/verify.py`: build Path2, check actually used revisions, and inspect all 26 axiom reports.
7. Preserve the source archive, exact commit and diagnostic output as a private repository artifact, including failures.

Actions are fixed to resolved commits: checkout `fbc6f3992d24b796d5a048ff273f7fcc4a7b6c09`; lean-action `50fcf42d2e460296f1a34b402e990d1b24f8b596`; upload-artifact `ea165f8d65b6e75b540449e92b4886f43607fa02`. The job receives only `contents: read`. No code or documentation publication is configured.

## Remaining mathematical work

Passing these checks would establish only the selected M1-L0 layer. Full M1 still requires concrete vertices, valid supports, legal edges, owners, totality, bounded rounds, instantiation of recolouring and the ACG-run correspondence. Executable occurrence transport, cardinality proofs, the solver and the complete counter are subsequent obligations. Do not equate repository creation, an environment check or helper tests with these results.
