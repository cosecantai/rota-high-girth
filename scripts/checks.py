"""Finite diagnostics for the path-survival step in Lemma 3.3.

Run with python3 scripts/checks.py from the repository root. Only the standard library is needed.
Two paths are switched in order. The test asks whether an original third
path is still an entire component. These checks do not test matroid rank,
optimality, or the conclusions of either theorem.
"""

from collections import Counter
from fractions import Fraction
from itertools import permutations


def paths(first, second):
    """Map each exclusive first label to its opposite label and ordered rows."""
    inverse = {label: i for i, label in enumerate(first)}
    result = {}
    for start in set(first) - set(second):
        end = start
        rows = []
        while end in inverse:
            rows.append(inverse[end])
            end = second[rows[-1]]
        result[start] = (end, tuple(rows))
    assert {y for y, _ in result.values()} == set(second) - set(first)
    return result


def switch(first, second, path_rows):
    def swap(left, right):
        return tuple(right[i] if i in path_rows else x for i, x in enumerate(left))

    new_first, new_second = swap(first, second), swap(second, first)
    assert len(set(new_first)) == len(set(new_second)) == len(first)
    return new_first, new_second


def check_paths(n):
    # Relabel so the first column is (0, ..., n-1). Give the remaining
    # columns four extra labels. Each row must contain three distinct labels.
    A = tuple(range(n))
    rows = range(n)
    columns = tuple(
        t for t in permutations(range(n + 4), n)
        if all(t[q] != A[q] for q in rows)
    )
    report = Counter()
    for B in columns:
        AB = paths(A, B)
        for C in columns:
            if any(C[q] == B[q] for q in rows):
                continue
            report["grids"] += 1
            X = [a for a, (b, _) in AB.items() if a not in C and b not in C]
            if not X:
                continue
            AC = paths(A, C)
            for ai, (bi, P) in AB.items():
                Ap, Bp = switch(A, B, P)
                reverse = paths(Bp, Ap)
                for ax, (bx, Px) in AB.items():
                    if ax != ai:
                        assert reverse[bx] == (ax, Px[::-1])
                for _, Q in paths(Bp, C).values():
                    _, Cp = switch(Bp, C, Q)
                    new_AC = paths(Ap, Cp)
                    for ax in X:
                        y, R = AC[ax]
                        report["triples"] += 1
                        if set(R) & set(P):
                            report["first_rows"] += 1
                            continue
                        if set(R) & set(Q):
                            report["second_rows"] += 1
                            continue
                        if y == bi:
                            # Even unchanged rows cannot prevent extension
                            # at y when it has gained an edge of colour A.
                            assert new_AC.get(ax) != (y, R)
                            report["endpoint"] += 1
                            continue
                        assert new_AC[ax] == (y, R)
                        report["survived"] += 1
                        if len(R) > 1:
                            report["multiple_rows"] += 1
    assert report["triples"] == sum(
        report[name] for name in ("first_rows", "second_rows", "endpoint", "survived")
    )
    return report


def check_arithmetic():
    assert Fraction(3*21, 20*40) + Fraction(2, 20) == Fraction(143, 800)
    assert Fraction(143, 800) < Fraction(18, 100)
    assert Fraction(9, 10)*(38-3) > Fraction(183, 10) + Fraction(18, 100)*38
    assert 3*9**5 - 120 > 1000
    for n in (242, 243, 244, 245, 246, 247, 248, 249, 300, 301, 1000, 1001):
        cap = n//2 - 120
        lower = Fraction(n*n - (n-3)*cap, 3*(n-1))
        assert lower > Fraction(n, 6) + 4
        assert 2*cap <= n-240
        assert Fraction(n, 6) >= 40 and Fraction(n, 12) >= 20


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run Python with assertions enabled.")
    check_arithmetic()
    for size in (3, 4):
        print(size, dict(check_paths(size)))
