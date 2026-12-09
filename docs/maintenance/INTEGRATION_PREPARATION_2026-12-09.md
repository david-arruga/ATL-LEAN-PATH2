# Integration preparation — 9 December 2026

## Scope and continuation

Documentation checkpoint 0.0.50 continues the PATH2 cleanup from
`4931d726cda264725e1191707b2ed4e692c76053`, following the successful full Lean
run recorded in [the verification record](../verification/2026-12-09.md).
The current review is [PR 2](https://github.com/david-arruga/ATL-LEAN-PATH2/pull/2),
from `docs/reader-guides` into `development/m1-verification`.

The root README and verification guide now reproduce a fixed checked tree.
Readers need not know which temporary branch contains the work, and the
commands remain meaningful before and after integration. The citation URL
identifies the repository rather than a review branch. Mathematical definitions,
all 122 Lean files, pins, report lists, verification helpers and workflows are
preserved. Existing dated development records remain untouched.

The repository names are provisional. The owner will choose their final names
when preparing publication. A later rename or migration requires coordinated
updates of clone URLs, dependency URLs, workflow references and citation
metadata. No name, visibility or license is changed here.

## Prepared integration

At preparation, `main` is `d1410a13cf0c526f17ba6ae473b1139273747010` and
the complete development baseline is
`3638b559725814bbc6624c271f36a705842f9ef5`. Git comparison confirms that `main`
is an ancestor of the development: 197 commits ahead, zero behind, 242 changed
files before this presentation review. There is no separate change on `main`
to reconcile. This comparison is an integration check, not a new proof audit.

The prepared sequence is:

1. Complete checks for PR 2 and integrate it into the development branch with
   a history-preserving merge.
2. Update the existing integration [PR 1](https://github.com/david-arruga/ATL-LEAN-PATH2/pull/1)
   to describe the complete implementation and presentation accurately.
3. Check the actual integration candidate and, only with the owner's explicit
   authorization, merge it into `main`. Preserve history and dependency pins.

These are planned actions, not a claim that either merge has occurred. The PR
descriptions and branch heads carry their actual integration status. One
metadata request for the large PR 1 returned a GitHub 422 size error; the PR
collection and commit comparison remain readable. A presentation failure of
that API must not be reported as a mathematical or merge conflict.

## Checks and boundaries

Local checks passed: 261 relative links in the ten reader documents and three
additional links in the new records; all 120 module/import entries and eight
theorem-route declarations; the static verifier and all 12 existing helper
tests. Citation metadata passed the upstream CFF schema. The two reproduction
instructions select the same fixed revision. Only four presentation fields
changed in VERSION.json. Git tree comparison checks that the nine intended
presentation files are the only changed or added files. The actual
new head and CI outcome are recorded on PR 2 once available. The previously
successful Lean run is evidence for its identified tree, not advance evidence
for a commit that does not yet exist.

No additional mathematical development is planned in this block. PATH1 cleanup,
manuscripts and independent Python work remain parked. License selection,
repository naming and public release are deferred; main integration alone
does not publish the private repositories.
