# Verification record · v0.1.0

[Paper](paper/rota_high_girth.pdf) · [Coverage by theorem](README.md#what-is-verified) · [Review](REVIEW.md)

Lean 4.36.0 and Mathlib v4.36.0, revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. A local build succeeded. The checks below refer only to the listed declarations. A conditional theorem can have a clean axiom report while still requiring mathematical hypotheses.

## Lean output

Run `lake build` and then `lake env lean Audit.lean`. The source is in [RotaHighGirth/Main.lean](RotaHighGirth/Main.lean).

```text
'RotaHighGirth.switchPreservesRows' depends on axioms: [propext, Quot.sound]
'RotaHighGirth.twoTransfers' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.absentPair' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.manyAbsent' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.threeColumnCount' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.impossibleCount' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.obstructionExcluded' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Finite diagnostics

Run `python3 paper/check_paths.py` with assertions enabled.

```text
3 {'grids': 10538, 'triples': 23904, 'first_rows': 14904, 'survived': 2304, 'second_rows': 4824, 'endpoint': 1872}
4 {'grids': 550896, 'triples': 1244544, 'first_rows': 758112, 'second_rows': 256608, 'survived': 136512, 'endpoint': 93312, 'multiple_rows': 9216}
```

See the [technical review](REVIEW.md) for the design and limits of these checks. The manuscript and Lean code cover different parts of the argument.
