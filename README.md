# Exact rainbow basis decompositions in high-girth matroids

**Two sufficient conditions for all $n$ columns to be bases, formally verified in Lean 4.**

Take $n$ bases of a rank-$n$ matroid with girth at least $n-1$. If each label appears in at most $n/2-120$ rows, the rows can be permuted so that every column is a basis. This includes disjoint inputs for $n \ge 242$.

The second theorem measures how many entries lie outside the $n$ most frequent labels. For $n \ge 3$, an average of at least $10^4 n^{4/5}$ such entries per row also suffices. This condition can hold only for $n > 10^{20}$.

| Resource | Link |
|---|---|
| Paper | [Read the PDF](paper/rota_high_girth.pdf) · [LaTeX source](paper/rota_high_girth.tex) |
| Theorem 1.1 · Bounded multiplicity | [`RotaHighGirth.boundedGrid`](RotaHighGirth/Pencil.lean#L586) |
| Theorem 1.2 · Spread | [`RotaHighGirth.spreadGrid`](RotaHighGirth/Light.lean#L29) |
| Counterexample formulation | [`RotaHighGirth.concentration`](RotaHighGirth/Light.lean#L19) |
| Corollary 2.4 · Local bound | [`RotaHighGirth.farCorollary`](RotaHighGirth/Far.lean#L18) |
| Verification | [Lean audit](Audit.lean) · [Build and kernel checks](VERIFICATION.md) |
| Review | [Proof review](REVIEW.md) · [Prior work and novelty](NOVELTY.md) |
| Private prerelease | [v0.2.0](https://github.com/cosecantai/rota-high-girth/releases/tag/v0.2.0) · Cosecant AI · 22 December 2026 |

**Related papers** · [Rectangular rainbow bases](https://github.com/cosecantai/rota-rectangular) · [Few extra parallel classes](https://github.com/cosecantai/rota-small-excess)

## What is verified

**Lean proves both main results end to end.** The revised paper follows the deterministic proof and gives the counterexample form of the spread result.

- [Theorem 1.1](RotaHighGirth/Pencil.lean) is `RotaHighGirth.boundedGrid`. For each used label the integer condition is twice the number of rows containing it, plus 240, at most n.
- [Theorem 1.2](RotaHighGirth/Light.lean) is `RotaHighGirth.spreadGrid`. It uses the average number of occurrences outside every n-element subset of the row union, with threshold 10⁴ n^(4/5). The equivalent counterexample theorem `RotaHighGirth.concentration` gives the strict lower bound n² − 10⁴ n^(9/5) on the number of occurrences inside some n labels.

Both grid statements use only Lean and Mathlib definitions. They take a matroid with rank n and n finite input bases. Girth applies to circuits on the original labels. The output is an array with injective rows and columns, the prescribed row sets, and basis columns. The Lean array is indexed by column first, then row. See the complete types and axiom reports in [VERIFICATION.md](VERIFICATION.md).

| Module | Proofs |
|---|---|
| [Grid](RotaHighGirth/Grid.lean) | Hall matching covering all saturated labels with optional forbidden labels and proper-grid existence. |
| [Geometry](RotaHighGirth/Geometry.lean) | Girth bound on coloops, Lemmas 3.1 and 3.2 in Mathlib matroids. For Lemma 3.2 each exceptional outgoing label is a coloop of the same set of size n+1. |
| [Count](RotaHighGirth/Count.lean) | Two-step counting from `Active` and `Branches` data, including all discard counts and surviving pairs. The reverse-switch conditions are proved in Local. |
| [Reverse](RotaHighGirth/Reverse.lean) | Reversal, the loss of at most three indices and the new distance bound. |
| [Bounded](RotaHighGirth/Bounded.lean) | Minimum cost, frequency preservation, orientation and the contradiction for an active family. |
| [Paths](RotaHighGirth/Paths.lean), [Moves](RotaHighGirth/Moves.lean), [Simultaneous](RotaHighGirth/Simultaneous.lean) | Lemma 2.1, with Grid. The theorem `simultaneous` gives a bijection and proves that swapping any subset of paired endpoints preserves properness. |
| [Neighborhood](RotaHighGirth/Neighborhood.lean), [Local](RotaHighGirth/Local.lean) | Local optimality under single-path switches, transfers and both reverse-switch tests. |
| [Pencil](RotaHighGirth/Pencil.lean) | Under the cap, any three nearby bad hyperplanes must share an independent set of size n−2. Two successive transfers exclude this configuration. This closes `boundedMultiplicity` and its expanded form `boundedGrid`. |
| [Far](RotaHighGirth/Far.lean) | Corollary 2.4, `farCorollary`. At most three bad flats at depths zero through two meet in at most n−3 used labels. Both lower bounds, including the factor 3(n−1), are in integer form. |
| [LocalFar](RotaHighGirth/LocalFar.lean) | A bad hyperplane missing many occurrences, obtained inside the local neighborhood. |
| [Spread](RotaHighGirth/Spread.lean), [Concentration](RotaHighGirth/Concentration.lean) | Integer thresholds, floor estimates, the final contradiction and conversion to real powers. |
| [Color](RotaHighGirth/SpreadColor.lean), [Reserve](RotaHighGirth/SpreadReserve.lean) | Deterministic color assignment and reserved columns for simultaneous omissions. |
| [Balance](RotaHighGirth/SpreadBalance.lean), [Robust](RotaHighGirth/SpreadRobust.lean) | Keep the reservations, balance heavy labels, then optimize cost within a bounded number of changed memberships. |
| [Selection](RotaHighGirth/SpreadSelection.lean), [Light](RotaHighGirth/Light.lean) | Construct the light-pair family and prove Theorem 1.2 in both forms. |

## Details of the formal proof

Corollary 2.4 uses the manuscript’s ten-switch hypothesis. `Reach` charges two units per connected alternating path, so `Local M B G 20` excludes any cheaper proper grid reachable from G in at most ten moves. The theorem `Reach.intrusion_le` bounds the resulting number of new column memberships.

Theorem 1.2 uses a deterministic construction in both the revised paper and Lean. An exponential potential bounds how many labels of any color a row can contain. Reserving columns for repeated pairs of colors guarantees enough joint omissions. The formal local search minimizes 21 times the grid cost plus the number of new column memberships relative to the balanced grid. A cost decrease then beats any change of at most 20 memberships. Each path switch introduces at most two, giving the ten-switch budget.

The Lean results verify the two statements. They do not certify every intermediate argument in the manuscript, the separate example family in Section 6, literature claims or novelty.

An additional [Python diagnostic](paper/check_paths.py) tests 10,538 three-row grids and 550,896 four-row grids for the path-survival diagnostic, plus numerical checks of the cap argument. The finite tests are a way to find errors. They give no guarantee beyond the tested cases.

## Reproduce the checks

With the pinned Lean and Mathlib v4.36.0 and Python 3.10 or newer, run these commands from the repository root. The cache command is for initial setup.

```sh
lake exe cache get
python3 scripts/verify.py
```

[verify.py](scripts/verify.py) builds the proof, runs [Audit.lean](Audit.lean), rejects unexpected axiom dependencies and rechecks each local module with Lean’s kernel. [Replay.lean](scripts/Replay.lean) loads the library dependencies once and replays the project declarations in import order. This uses the same Lean kernel as the build.

Optional finite diagnostics and PDF generation use Python and TeX Live with pdfLaTeX and latexmk.

```sh
python3 paper/check_paths.py
(cd paper && latexmk -pdf -halt-on-error rota_high_girth.tex)
```

The recorded results are in [VERIFICATION.md](VERIFICATION.md). The audit covers all 137 exported theorems in the local Lean code.

## Review status

- **Done.** Internal review, finite diagnostics, end-to-end Lean verification of Theorems 1.1 and 1.2 and Corollary 2.4, revised manuscript and PDF, and [literature comparison](NOVELTY.md) dated 22 December 2026.
- **Current.** Private prerelease `v0.2.0` includes the proofs from [`26a0fcb`](https://github.com/cosecantai/rota-high-girth/commit/26a0fcb) and the revised manuscript. Section 6 illustrates how the two conditions extend beyond the paving cases. The [earlier prerelease](https://github.com/cosecantai/rota-high-girth/releases/tag/v0.1.0) preserves the partial verification.
- **Remaining.** Review the three-column count, the local search budget and the examples in Section 6. Obtain independent human review of the mathematics and priority, then confirm citations, contributors, authorship and distribution terms before submission.

The arguments originated in Cosecant AI research. OpenAI Codex assisted with mathematical review, writing, computation and Lean proofs. The paper describes the provenance in more detail. This repository is private. No public reuse license is granted by this release.
