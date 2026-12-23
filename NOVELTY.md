# Novelty assessment for high-girth rainbow bases

**22 December 2026 · Private literature review**

[Manuscript](paper/rota_high_girth.pdf) · [Proof review](REVIEW.md) · [Lean verification](VERIFICATION.md)

**Finding.** I found no prior theorem giving either exact guarantee in this generality. The contribution to emphasize is the construction of all n columns at girth at least n−1, under either of two restrictions on the input. The unrestricted case at that girth remains open in this manuscript.

## Two distinct guarantees

| Result | What it adds | Limitation |
|---|---|---|
| Theorem 1.1 | Each label occurs in at most n/2−120 rows. In particular, disjoint inputs qualify from n = 242 onward. | The cap excludes every positive-rank instance below 242. |
| Theorem 1.2 | Let D be the average number of entries per row outside the n most frequent labels. D ≥ 10⁴ n^(4/5) suffices, even with individual labels of high multiplicity. | Since D < n, the bound has instances only for n > 10²⁰. Its value is asymptotic. |

For n ≥ 3 the second theorem also says that failure forces some n labels to contain strictly more than n² − 10⁴ n^(9/5) occurrences. This is the contrapositive of the spread result. Girth always refers to the original matroid. Parallel copies introduced to distinguish occurrences would change girth.

## What earlier work covers

- [Friedman and McGuinness, Theorem 1.3](https://arxiv.org/abs/1908.01216) obtain n−o(n) disjoint rainbow bases with girth at least n−o(√n) and multiplicity o(√n). Their girth range is broader. Theorem 1.1 here allows linear multiplicity and yields every column.
- [Montgomery and Sauermann, Theorems 1.5–1.6](https://arxiv.org/pdf/2508.05601#page=3) give asymptotically tight packing and covering without either hypothesis. Neither asymptotic estimate alone forces a partition into exactly n bases.
- [Geelen and Humphries, Theorem 1.1](https://www.math.uwaterloo.ca/~jfgeelen/Publications/paving.pdf) give a stronger result for disjoint bases in paving matroids, where the girth is at least n. [Y.-C. Lin, Theorems 1.1–1.2](https://hexagonmath.org/pdf/2612.01857v1) cover disjoint split instances and allow overlaps when the simplification on the used elements or its dual is paving. Lin's alternating-path method is an important precedent.
- [Wild](https://doi.org/10.1006/aima.1994.1073) covers strongly base-orderable matroids. The obstruction below separates this particular sufficient condition.

## Why the structural cases leave room

Section 6 constructs a family from the six edge types of K₄ with girth exactly n−1. Nested nonempty proper cyclic flats rule out connected split matroids by [Bérczi et al., Theorem 11](https://arxiv.org/pdf/2202.04371#page=8). A large hyperplane gives a short dual circuit. Two lifted trees have no bijection allowing all single symmetric exchanges, so strong base orderability also fails.

Only one designated label can repeat, with multiplicity s between 1 and n−1. The top n labels carry s+n−1 entries. Thus D = n−(s+n−1)/n ≥ n−2. At s = 1 the cap applies for n ≥ 242. At s = n−1 only the spread test of the two applies for sufficiently large n. These examples separate hypotheses. They lie outside the Lean audit of the two theorems.

The proof contributions to scrutinize are the count using a third column, the reverse-switch tests and the deterministic reservation of columns for pairs of colors. The literature comparison does not establish that each technique is new in isolation.

## Search limits

Searches included girth conditions, near-paving and split matroids, bounded multiplicity, concentration, elongations, exact decompositions and rainbow packings. Check updates to the structural results before submission, especially extensions to girth n−1.

The search covered arXiv titles, abstracts and full text, Hexagon's collection of Rota papers and public web results. I compared the statements and relevant proof steps of the closest sources. This is a dated assessment of public work, with no claim of priority. A recent preprint, an unpublished manuscript or a reduction from a differently stated theorem could change it. Lean checks the formal conclusions, independently of this assessment.
