# Exact rainbow basis decompositions in high-girth matroids

**Two conditions that give every column of a rainbow basis decomposition, formally verified in Lean 4.**

Take $n$ bases of a rank-$n$ matroid and write them as rows of a square.
Can each row be reordered so that every column is also a basis? Suppose
the shortest circuit has at least $n-1$ elements. [Theorem 1.1](paper/rota_high_girth.pdf#page=1)
gives such a grid if each label occurs in at most $n/2-120$ rows.

> **Where the bound starts.** At rank 242 the cap is one, so the rows must
> be disjoint. At rank 244 a label may occur twice. In both cases the
> matroid can have a circuit of size $n-1$, one smaller than paving allows.

| Resource | Link |
|---|---|
| Paper | [Exact rainbow basis decompositions in high-girth matroids](paper/rota_high_girth.pdf) · [LaTeX source](paper/rota_high_girth.tex) |
| Lean 4 / Mathlib proof | [`RotaHighGirth.boundedGrid`](RotaHighGirth/Pencil.lean#L586) · [`RotaHighGirth.spreadGrid`](RotaHighGirth/Light.lean#L29) |
| Further results | [`RotaHighGirth.concentration`](RotaHighGirth/Light.lean#L19) · [`RotaHighGirth.farCorollary`](RotaHighGirth/Far.lean#L18) |
| Reproduction | [Ancillary files](paper/README.txt) · [Finite checks](scripts/checks.py) · [Verification record](VERIFICATION.md) |
| Private prerelease | [v0.2.0](https://github.com/cosecantai/rota-high-girth/releases/tag/v0.2.0) |

## When a label occurs in every row

A single frequent label violates the cap even when the rest of the entries
are widely spread. Let $D$ be the average number of entries per row outside
the $n$ most frequent labels. [Theorem 1.2](paper/rota_high_girth.pdf#page=1)
gives a full grid for $n \ge 3$ whenever

$$
D \ge 10^4 n^{4/5}.
$$

For example, if the rows share one label and all other entries are distinct,
the top $n$ labels account for $2n-1$ of the $n^2$ entries. Thus
$D=n-2+1/n$, enough at sufficiently large rank. Since $D<n$, the spread
bound can hold only for $n>10^{20}$.

## Related results

[Geelen and Humphries](https://doi.org/10.1137/060655596) handle disjoint
paving inputs. [Lin](https://hexagonmath.org/pdf/2612.01857v1) covers split
matroids for disjoint inputs and certain paving cases with overlap.
[Section 6](paper/rota_high_girth.pdf#page=10) constructs examples outside
those cases. The two theorems here still impose restrictions on overlap.

The other papers in this series cover
[rectangular rainbow bases](https://github.com/cosecantai/rota-rectangular) and
[few extra parallel classes](https://github.com/cosecantai/rota-small-excess).

## The multiplicity theorem (`RotaHighGirth/Pencil.lean`)

```lean
theorem boundedGrid (rk : M.eRank = n) (rows : ∀ i, M.IsBase (B i))
    (girth : ∀ C : Set E, M.IsCircuit C → (n-1 : ℕ) ≤ C.encard)
    (cap : ∀ e, 0 < (univ.filter fun i => e ∈ B i).card →
      2 * (univ.filter fun i => e ∈ B i).card + 240 ≤ n) :
    ∃ G : Fin n → Fin n → E,
      (∀ i, Function.Injective (fun j => G j i) ∧ univ.image (fun j => G j i) = B i) ∧
      (∀ j, Function.Injective (G j) ∧ M.IsBase (univ.image (G j)))
```

`G` takes the column index first, so `G j i` is the entry in row $i$,
column $j$. The girth assumption concerns the original matroid, before
distinguishing individual occurrences. Multiplying the cap by two gives
the integer test in the statement.

## The spread theorem (`RotaHighGirth/Light.lean`)

```lean
theorem spreadGrid (hn : 3 ≤ n) (rk : M.eRank = n) (rows : ∀ i, M.IsBase (B i))
    (girth : ∀ C : Set E, M.IsCircuit C → (n-1 : ℕ) ≤ C.encard)
    (far : ∀ U ⊆ univ.biUnion B, U.card = n →
      10^4 * (n : ℝ)^((4 : ℝ)/5) ≤ (∑ i, ((B i \ U).card : ℝ)) / n) :
    ∃ G : Fin n → Fin n → E,
      (∀ i, Function.Injective (fun j => G j i) ∧ univ.image (fun j => G j i) = B i) ∧
      (∀ j, Function.Injective (G j) ∧ M.IsBase (univ.image (G j)))
```

The spread bound must hold outside every set of $n$ used labels. The equivalent
[concentration theorem](RotaHighGirth/Light.lean#L19) says that any
counterexample has some $n$ labels containing strictly more than
$n^2-10^4 n^{9/5}$ entries.

## Status

* Lean `v4.36.0` and Mathlib `v4.36.0`.
* The Lean sources contain no `sorry`, `admit`, `native_decide` or user-declared `axiom`.
* [Audit.lean](Audit.lean) checks the final statements and the axiom dependencies of 137
  declarations. The only axioms reported are `propext`, `Classical.choice` and `Quot.sound`.
* Lean's kernel replay passed for 23 modules. The formalization covers both sufficient
  conditions, the counterexample formulation and the local bound. The revised proof
  uses deterministic color reservations. The examples in Section 6 are separate from
  the Lean audit.
* The revised paper, [proof review](REVIEW.md) and [literature comparison](NOVELTY.md)
  are ready for independent review. The current focus is
  the three-column count, reverse switches and examples in Section 6.
* Priority and contributor approval remain open.

## Layout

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

## Differences from the paper’s proofs

The paper budgets ten connected alternating-path switches. In Lean each
switch costs two units, so `Local M B G 20` in
[Neighborhood.lean](RotaHighGirth/Neighborhood.lean) represents the same
budget. [Geometry.lean](RotaHighGirth/Geometry.lean) proves Lemma 3.2 by
counting coloops in one set of size $n+1$. The paper intersects hyperplanes.

For the spread theorem both proofs reserve columns for pairs of colors,
balance the remaining columns, then minimize 21 times the grid cost plus
the number of new column memberships. A cost decrease outweighs all 20
memberships that ten switches can introduce.

## Building

Install [elan](https://github.com/leanprover/elan) and Git. From the repository root, run

```sh
lake exe cache get
lake build
```

To run the axiom audit and kernel replay as well, use Python 3.10 or later.

```sh
python3 scripts/verify.py
```

[The verification script](scripts/verify.py) builds the project, runs [Audit.lean](Audit.lean)
and calls [Replay.lean](scripts/Replay.lean) in dependency order. The
[ancillary guide](paper/README.txt) lists the exact statements and checks.

To run the finite diagnostics and rebuild the paper with TeX Live, run

```sh
python3 scripts/checks.py
(cd paper && latexmk -pdf -halt-on-error rota_high_girth.tex)
```

An additional [Python diagnostic](scripts/checks.py) tests 10,538 three-row grids and
550,896 four-row grids for the path-survival diagnostic, plus numerical checks of the
cap argument. The finite tests are a way to find errors. They give no guarantee beyond
the tested cases.

## License

The arguments originated in Cosecant AI research. OpenAI Codex assisted with
mathematical review, writing, computation and Lean proofs. The paper describes the
provenance in more detail. This repository is private. No public reuse license has
been granted.
