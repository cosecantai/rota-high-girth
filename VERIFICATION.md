# Verification record · private manuscript revision

[Paper](paper/rota_high_girth.pdf) · [Coverage by theorem](README.md#what-is-verified) · [Review](REVIEW.md) · [Literature comparison](NOVELTY.md)

Lean 4.36.0 and Mathlib v4.36.0, revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The local build succeeded. All 137 public theorems use only standard Lean axioms. Theorem 1.1 and both forms of Theorem 1.2 have no extra proof obligations. The revised manuscript describes the checked construction. The examples in Section 6 are separate from the audit.

## Reproducible verification

Run `python3 scripts/verify.py` after the initial Mathlib cache setup described in the [README](README.md). The build passed. The audit permits only `propext`, `Classical.choice` and `Quot.sound` and rejects missing or unexpected reports. The script also requires all final theorem names to appear in the audit.

The [kernel replay](scripts/Replay.lean) succeeded for all 23 modules including the root import. It starts from the imported libraries, checks that no project module was preloaded, rejects local axiom declarations and uses `Lean.Kernel.Environment.replay` on each module in dependency order. This additional check uses Lean’s own kernel. It assumes the installed toolchain and library environment. Two independent examples in [Audit.lean](Audit.lean) restate the main results in row-first order using set ranges. The cap example quantifies over the union of input rows.

## Lean output

Run `lake build` and then `lake env lean Audit.lean`. The script prints the full types of both grid theorems, the counterexample result and Corollary 2.4 under the ten-switch hypothesis, followed by each public theorem’s axiom dependencies.

```text
RotaHighGirth.boundedGrid.{u_1} {E : Type u_1} [DecidableEq E] {n : ℕ} {M : Matroid E} {B : Fin n → Finset E}
  (rk : M.eRank = ↑n) (rows : ∀ (i : Fin n), M.IsBase ↑(B i))
  (girth : ∀ (C : Set E), M.IsCircuit C → ↑(n - 1) ≤ C.encard)
  (cap : ∀ (e : E), 0 < {i | e ∈ B i}.card → 2 * {i | e ∈ B i}.card + 240 ≤ n) :
  ∃ G,
    (∀ (i : Fin n), (Function.Injective fun j => G j i) ∧ Finset.image (fun j => G j i) Finset.univ = B i) ∧
      ∀ (j : Fin n), Function.Injective (G j) ∧ M.IsBase ↑(Finset.image (G j) Finset.univ)
RotaHighGirth.spreadGrid.{u_1} {E : Type u_1} [DecidableEq E] {M : Matroid E} {n : ℕ} {B : Fin n → Finset E}
  (hn : 3 ≤ n) (rk : M.eRank = ↑n) (rows : ∀ (i : Fin n), M.IsBase ↑(B i))
  (girth : ∀ (C : Set E), M.IsCircuit C → ↑(n - 1) ≤ C.encard)
  (far : ∀ U ⊆ Finset.univ.biUnion B, U.card = n → 10 ^ 4 * ↑n ^ (4 / 5) ≤ (∑ i, ↑(B i \ U).card) / ↑n) :
  ∃ G,
    (∀ (i : Fin n), (Function.Injective fun j => G j i) ∧ Finset.image (fun j => G j i) Finset.univ = B i) ∧
      ∀ (j : Fin n), Function.Injective (G j) ∧ M.IsBase ↑(Finset.image (G j) Finset.univ)
RotaHighGirth.concentration.{u_1} {E : Type u_1} [DecidableEq E] {M : Matroid E} {n : ℕ} {B : Fin n → Finset E}
  (hn : 3 ≤ n) (rk : M.eRank = ↑n) (rows : ∀ (i : Fin n), M.IsBase ↑(B i)) (hg : RotaHighGirth.HighGirth M n)
  (bad : ¬RotaHighGirth.Full M B) :
  ∃ U ⊆ Finset.univ.biUnion B, U.card = n ∧ ↑n ^ 2 - 10 ^ 4 * ↑n ^ (9 / 5) < ∑ e ∈ U, ↑(RotaHighGirth.freq B e)
RotaHighGirth.farCorollary.{u_1} {E : Type u_1} [DecidableEq E] {n : ℕ} {M : Matroid E} {B : Fin n → Finset E}
  {G : Fin n → Fin n → E} {u : Fin n} (rk : M.eRank = ↑n) (rows : ∀ (i : Fin n), M.IsBase ↑(B i))
  (hg : RotaHighGirth.HighGirth M n) (hn : 3 ≤ n) (cheap : RotaHighGirth.Local M B G 20)
  (dep : M.Dep ↑(RotaHighGirth.cols G u)) (L : ℕ)
  (bound : ∀ S ⊆ Finset.univ.biUnion B, S.card ≤ n - 3 → ∑ e ∈ S, RotaHighGirth.freq B e ≤ L) :
  ∃ H K P,
    RotaHighGirth.BadFlat M B G H ∧
      RotaHighGirth.BadFlat M B G K ∧
        RotaHighGirth.BadFlat M B G P ∧
          {e ∈ Finset.univ.biUnion B | e ∈ H ∩ K ∩ P}.card ≤ n - 3 ∧
            ∃ F,
              (F = H ∨ F = K ∨ F = P) ∧
                n * n ≤ L + 3 * ∑ i, RotaHighGirth.away (B i) F ∧
                  ∃ W a b,
                    RotaHighGirth.Local M B W 16 ∧
                      RotaHighGirth.TwoSteps M G W ∧
                        a ≠ b ∧
                          M.Dep ↑(RotaHighGirth.cols W a) ∧
                            M.closure ↑(RotaHighGirth.cols W a) = F ∧
                              n * n ≤ L + 3 * (n - 1) * RotaHighGirth.away (RotaHighGirth.cols W b) F
'RotaHighGirth.switchPreservesRows' depends on axioms: [propext, Quot.sound]
'RotaHighGirth.twoTransfers' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.absentPair' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.manyAbsent' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.threeColumnCount' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.impossibleCount' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.obstructionExcluded' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.countEdges' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.saturatingMatching' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.properGrid' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.baseSize' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.baseOfSize' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.essentialBound' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.tooLarge' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.twoExceptions' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.twoIntersections' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Active.repair' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Active.movedDep' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Active.movedSize' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Active.offDiagonal' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Active.reverseIndex' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Branches.Jsize' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Branches.lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Branches.thirdBase' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Branches.upper' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Active.movedClosure' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Active.remaining' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Active.movedDelete' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Active.flip' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Active.reverseBounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Proper.size' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Proper.frequency' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.existsProper' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.existsCheapest' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Supported.orient' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Scene.joint' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Scene.noCap' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.parametersExist' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.spreadImpossible' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Scene.noSpread' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.spreadOfLight' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.concentrationOfLight' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Path.symm' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Path.first' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Path.mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Path.survive' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Path.meet' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Path.switched' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Path.injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.pathsFrom' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.paths' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.moveOther' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.moveOff' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Path.distinct' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Proper.moveFirst' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Proper.moveSecond' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Proper.afterMove' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Near.delete' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.insertPrice' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.noLoss' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.transferGeometry' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.intrusion_triangle' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.intrusion_move' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reach.mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reach.intrusion_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Local.weaken' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.intrusion_self' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Local.compare' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Local.transfer' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.simultaneous' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Proper.ground' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.targets' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Fitted.restrict' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Fitted.step' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Fitted.backPath' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Fitted.reverse' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Fitted.block' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Fitted.branches' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Fitted.scene' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.smallIndep' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.awaySum' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.misses' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.twoOutside' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Local.near' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Local.fan' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.BadFlat.closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.BadFlat.lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.BadFlat.noBase' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.BadFlat.few' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.tripleOfCap' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Triple.cross' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.crossRows' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.omits' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.otherLabel' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.partner' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.newFlat' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.erasedFlat' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.beyond' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.awayMono' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.awayUnion' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.noPencil' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.boundedMultiplicity' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.boundedGrid' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.localFar' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.step' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.colorPotential' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.large' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.cube' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.energy_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.color' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.blocks' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.forbidden' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.hall' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.rounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.reserve' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.heavy_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.total_missed' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.exchange' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.balance' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.balanced_missing' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.prepare' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.optimize' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.few_atypical' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.Active_loss' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.robust' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.typicalChoice' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.manyFan' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.chooseTransfer' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.lightSub' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.Reserve.chooseSecond' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.lightConstruction' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.outside_plus_load' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.concentration_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.spread' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.concentration' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.spreadGrid' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaHighGirth.farCorollary' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Finite diagnostics

Run `python3 paper/check_paths.py` with assertions enabled.

```text
3 {'grids': 10538, 'triples': 23904, 'first_rows': 14904, 'survived': 2304, 'second_rows': 4824, 'endpoint': 1872}
4 {'grids': 550896, 'triples': 1244544, 'first_rows': 758112, 'second_rows': 256608, 'survived': 136512, 'endpoint': 93312, 'multiple_rows': 9216}
```

See the [technical review](REVIEW.md) for the design and limits of these checks. The revised manuscript uses the proof sources from `26a0fcb` without changes to the Lean project. The audit checks the stated formal results. It does not assess historical priority, every illustrative example or the prose of the manuscript.
