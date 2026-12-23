# High-girth proof review

**22 December 2026 · Private working paper · AI-assisted technical audit**

Both arguments survived this reading. No gap requiring removal of a theorem surfaced. The exact statements, their relation to earlier work and the checks below are ready for independent human review. Matters of priority, contributor approval and journal review remain open.

## Claims and boundaries

| In the paper | What is claimed | Where to look |
|---|---|---|
| Theorem 1.1 | All columns are bases at girth at least n − 1 and maximum input multiplicity at most n/2 − 120. | Lemmas 2.1–3.4 and §4 |
| Theorem 1.2 | At the same girth, failure for n ≥ 3 forces more than n² − 10⁴ n^(9/5) occurrences within some n labels. | The shared local lemmas and §5 |
| §6 | An infinite family meeting the first theorem's hypotheses lies outside several prior structural cases. | The rank rule in (4), two cyclic flats and two paths in K₄ |

The inputs are n bases in one rank-n matroid. Girth is measured on the labels before introducing separate row occurrences. The second threshold can only be met for n > 10²⁰ and does not bound the maximum multiplicity. Neither theorem decides all cases of girth n − 1.

## What I checked

1. **Proper grids and the cost.** Adding dummy rows fills the deficits on the label side exactly. Alternating paths preserve occurrences by permuting entries within their rows. At a deficiency-two column every deletion preserves rank, and a suitable exchange lowers the cost contribution from five to two while costing at most two elsewhere. Thus a bad column at a local minimum has nullity one. Its unique circuit leaves at most one coloop. A basis plus an extra label can have two exceptional positions.
2. **The local proof of Lemma 2.3.** One common rank-(n − 2) flat would partition external labels into classes. At depths zero and one, any column with two or more labels outside a bad hyperplane must have exactly two external labels, from distinct classes. Testing this needs at most one further transfer. The unchanged third column with at least three external labels then contradicts the property before and after the first transfer.
3. **The hyperplanes in Lemma 3.2.** For fixed omitted index x, each tested hyperplane excludes its own outgoing label and contains the others. A third hyperplane cuts the intersection of the first two strictly. The n − 4 shared labels leave room for at most one additional label by girth.
4. **All seven losses in Lemma 3.3.** The two row-intersection tests cost n(d + 1) and nt. Three distinctness or coloop tests cost at most S each. The two closure tests cost k(d + 1) and 2kt. In the first closure test the diagonal index has already gone. At most 2k(d + 1) triples remain by Lemma 3.2. Subtracting 3S is legitimate, and substituting the lower bound for S uses k ≥ 3.
5. **Surviving paths.** One reverse test takes place after one transfer and the other after two. For the latter, row disjointness preserves the edges. Internal labels already have both edges. One endpoint cannot enter the third column from the second, and the other endpoint cannot enter the first if the inserted label is different. The three-row example after Lemma 3.3 shows why this last test matters.
6. **Reversal and constants.** The reverse orientation can lose the switched index, one off-diagonal incidence and one coloop. At n = 242 the cap is one, and odd n only strengthens the integer bound. The final coefficient 143/800 is below 0.18. The count would imply 0.72w ≤ 21 with w > 37.
7. **Spread construction.** For x = n^(1/5) ≥ 10⁴, the two logarithmic error bounds 10x − 9x⁴/4 and 20x − 5x² are each below −1. A deficient row set in a reserved round would put at most 4hn occurrences outside an n-set, contradicting nD ≥ 1000hn. The alternating repair matches every label of the current maximum degree without unmatching a row.
8. **Local budget.** Preserve the first h columns while balancing the others. Move to a cheaper endpoint within ten switches even when costs rise on the way. The initial cost is at most 5n, so at most 50n switches suffice, followed by up to ten probe moves. Each switch inserts two column memberships, giving a uniform bound of 120n insertions. The final argument needs at most two transfers to witness the selected hyperplane, one to expose two typical columns, one reversal and three moves for the count. Seven moves suffice.
9. **Last averaging step.** The selected active paths have pairwise disjoint light endpoints. The lower bound k ≥ 3h⁴/n³ − 120 exceeds 1000n/h because h⁵/n⁴ ≥ 9⁵. After losing at most three pairs, the count would imply (w − 3)/2 ≤ 11n/h, contradicting w ≥ 1000n/h − 3.

## Reproducible finite diagnostic

Run `python3 paper/check_paths.py` with the standard library and assertions enabled. It fixes A in increasing order, enumerates all ordered columns B and C from n + 4 labels with distinct entries within each row and column, and ranges over all applicable path pairs and omitted indices. It ignores activity and rank, so the rows here are arbitrary three-entry fragments.

| n | Proper fragments | Candidate triples | First row conflict | Second row conflict | Endpoint conflict | Surviving | Of these, multirow |
|---|---:|---:|---:|---:|---:|---:|---:|
| 3 | 10,538 | 23,904 | 14,904 | 4,824 | 1,872 | 2,304 | 0 |
| 4 | 550,896 | 1,244,544 | 758,112 | 256,608 | 93,312 | 136,512 | 9,216 |

All 138,816 surviving tests preserved the exact endpoint and ordered row sequence. In each of the 95,184 endpoint conflicts the original sequence ceased to be an entire path. These tests cover the first three exclusions of Lemma 3.3 at the indicated sizes. They give no proof of the general combinatorial or matroid claims.

## Literature and scope

The comparison used papers on rainbow packings and decompositions, girth, near-paving and split matroids, multiplicity, elongation and truncation. I did not locate a result containing either exact statement in full. The search cannot establish priority.

| Source | Comparison |
|---|---|
| [Wild](https://doi.org/10.1006/aima.1994.1073) | Includes strongly base-orderable matroids. In §6 a pair of lifted trees lacks even a bijection for single symmetric exchanges. This only addresses the strong base-orderability special case of Wild's work. |
| [Geelen and Humphries](https://doi.org/10.1137/060655596) | Paving with disjoint inputs. Section 6 has a circuit of size n − 1 and allows disjoint or overlapping inputs. |
| [Friedman and McGuinness](https://arxiv.org/abs/1908.01216) | Broader girth range and o(√n) multiplicity for an asymptotic packing. Here the exact result uses a narrower girth range. |
| [Montgomery and Sauermann](https://arxiv.org/abs/2508.05601) | Asymptotically full packing and covering for arbitrary matroids. |
| [Lin, Theorems 1.1–1.2](https://hexagonmath.org/pdf/2612.01857v1) | Split matroids for disjoint bases, or paving simplification or paving dual for overlaps. The nested proper cyclic flats in §6 exclude the connected split case by [Bérczi et al., Theorem 11](https://arxiv.org/pdf/2202.04371). The large hyperplane excludes a paving dual. |

## Before public submission

- Obtain an independent mathematical reading of Lemmas 2.3 and 3.3 and of the local argument in §5. In particular, ask the reader to reconstruct the role of the reserved columns after balancing.
- Recheck priority, especially recent preprints and general matroid-intersection results. Confirm author contributions and the account of AI use.
- Keep formal coverage specific to the actual declarations. The argument for Theorem 1.2 includes probabilistic and rank steps that require separate verification.
