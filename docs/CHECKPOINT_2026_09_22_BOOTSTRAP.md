# PATH2 private bootstrap checkpoint — 22 September 2026

## Saved state

Repository: `david-arruga/ATL-LEAN-PATH2`, confirmed private before writes.
Development branch: `development/m1-verification`.
Source/bootstrap commit actually used by CI: `543905b50d61a8d3b1b50d3d9078ac1013f42b17`.
Source tree: `76c914de25d916eee1647800e7e36047249ce2fb`.
Initial/main baseline: `d1410a13cf0c526f17ba6ae473b1139273747010`.
Draft PR: https://github.com/david-arruga/ATL-LEAN-PATH2/pull/1 (not merged).
Fixed PATH1 reference: `38522f90a0b2c1115db61d56809e2e57ec133aeb`.

This checkpoint is a documentation-only follow-up to that CI source commit. It is not itself another Lean build or a new academic manuscript revision. MAIN_MEJORADO remains v0.02, delivered separately. No theorem statement, proof body or dependency pin was changed by bootstrap.

## Actual remote run

Workflow: PATH2 M1-L0 verification.
Run: https://github.com/david-arruga/ATL-LEAN-PATH2/actions/runs/35725608141
Job: `106738393600`, attempt 1, source commit as above.
Conclusion: **failure**, at the private-dependency credential gate.

Executed successfully: private-repository check; source checkout; lexical/source/pin/report-list checks; all **12 evidence-helper tests**. Those tests are not model-checker tests or theorem verification.

The credential gate found `PATH1_READ_TOKEN` absent and exited with code 2. It recorded `PRIVATE_DEPENDENCY_ACCESS_BLOCKED`. PATH1 checkout, Lean/toolchain setup and compilation/axiom inspection were skipped. `LEAN_VERIFICATION_NOT_REACHED` explicitly records `lean_checked=false`. No Lean theorem has gained checked status in this run.

The workflow archived its source and diagnostic output successfully. Artifact ID: `10693087878`; name: `path2-m1-l0-35725608141-1`; compressed size: 25,327 bytes; SHA-256: `e2a3f561dabbebf70ed1f6b8390408bc2a9dd44e831d834c6873977f7c3b39ff`. The artifact was downloaded and inspected in the working environment, its ZIP integrity was checked, and its archive hash matches the upload digest. A separate conversation attachment preserves the artifact beyond its 14-day GitHub retention.

All **13 imported verification inputs** in the source archive were compared byte-for-byte with the v0.02 source package: six Lean files, two Python helper files, expected-report list, lakefile, root manifest, toolchain and exact upstream manifest. All matched. The new files are repository documentation, privacy/access preflight and CI configuration, not altered proofs.

## Current intervention needed

The private dependency needs a read-only credential available to the PATH2 workflow. Create a fine-grained token scoped to `david-arruga/ATL-LEAN`, Contents read-only, and save it as the repository Actions secret `PATH1_READ_TOKEN` in `ATL-LEAN-PATH2`. No token value should be sent through chat or committed. See REPOSITORY_SETUP.md.

After the secret is set, rerun the failed job and inspect actual dependency resolution and Lean errors. Do not change the toolchain or weaken statements to obtain a passing check. A successful future M1-L0 run would cover only the selected layer, not the complete concrete-arena M1, the solver or the total cost certificate.

## Preservation and remaining work

No PATH1 repository write, main-branch update, publication or release was performed. Source work is now in GitHub on the development branch, not only in a temporary container. The PDF/LaTeX still exists in the separate v0.02 delivery, not this repository. The missing credential is the present operational gate; it does not imply that future compilation will be error-free or that all formalization work is complete.
