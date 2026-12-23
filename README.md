# Exact rainbow basis decompositions in high-girth matroids

**Cosecant AI · Private working paper · v0.1.0 · 22 December 2026**

[Read the PDF](paper/rota_high_girth.pdf) · [LaTeX](paper/rota_high_girth.tex) · [Proof review](REVIEW.md) · [Lean](RotaHighGirth/Main.lean) · [Check results](VERIFICATION.md)

The manuscript gives all n basis columns when the original rank-n matroid has girth at least n − 1 and each label belongs to at most n/2 − 120 rows. A second result gives a concentration condition on any counterexample at this girth.

The argument switches alternating paths between columns while retaining individual row occurrences. It then counts configurations involving a third column. The concentration theorem has a different hypothesis and uses a probabilistic construction.

## What is verified

This is a private research draft of a special case of Rota’s basis conjecture. The Lean project verifies selected steps. The full result still requires review of the written argument.

| Paper | Lean declarations in `RotaHighGirth` | Coverage |
|---|---|---|
| Section 2 | `switchPreservesRows`, `twoTransfers` | Row multiset preservation and the entries on rows untouched by two switches. |
| Lemma 3.3 | `threeColumnCount` | The bound obtained by summing the seven loss estimates and the survivor estimate, taken as hypotheses. |
| Section 4 | `absentPair`, `manyAbsent` | The multiplicity cap forces at least 240 joint omissions per pair and a column missing more than 40 active pairs. |
| End of Section 4 | `impossibleCount`, `obstructionExcluded` | The numerical contradiction and its use given the structural reduction. |

The matroid arguments, preservation of full path components, geometric bounds on losses, the reversal lemma and the concentration argument remain in the written proof.

An additional [Python diagnostic](paper/check_paths.py) tests 10,538 three-row grids and 550,896 four-row grids for the path-survival diagnostic, plus numerical checks of the cap argument. The finite tests are a way to find errors. They give no guarantee beyond the tested cases.

## Reproduce the checks

Use Lean and Mathlib v4.36.0 as pinned, Python 3.10 or newer, and a TeX Live installation with pdfLaTeX and latexmk. From the repository root run the following. The first command retrieves the Mathlib cache.

```sh
lake exe cache get
lake build
lake env lean Audit.lean
python3 paper/check_paths.py
(cd paper && latexmk -pdf -halt-on-error rota_high_girth.tex)
```

Compare the reported dependencies and counts with [VERIFICATION.md](VERIFICATION.md). The audit covers all 7 exported theorems in the local Lean code.

## Review status

- **Done.** Manuscript, internal proof and literature review, executable diagnostics, partial Lean development and axiom audit.
- **Current.** Private circulation for review. Independent review should check endpoint preservation and the three-column count first. Review the concentration theorem separately, including the local move budget.
- **Remaining.** Verify novelty and every citation against current sources, obtain human mathematical review, and confirm contributors, authorship and distribution terms before any public submission.

The arguments originated in Cosecant AI research. OpenAI Codex assisted with mathematical review, writing, computation and Lean proofs. The paper describes the provenance in more detail. This repository is private. No public reuse license is granted by this release.
