import RotaHighGirth

-- Spell out both grid conclusions in row-first order with set ranges.
section
open Finset
variable {E : Type*} [DecidableEq E] {n : ℕ} (M : Matroid E) (B : Fin n → Finset E)

example (rank : M.eRank = n) (rows : ∀ i, M.IsBase (B i : Set E))
    (girth : ∀ C, M.IsCircuit C → (n-1 : ℕ) ≤ C.encard)
    (cap : ∀ e ∈ univ.biUnion B, 2 * (univ.filter fun i => e ∈ B i).card + 240 ≤ n) :
    ∃ f : Fin n → Fin n → E,
      (∀ i, Function.Injective (f i) ∧ Set.range (f i) = (B i : Set E)) ∧
      ∀ j, Function.Injective (fun i => f i j) ∧ M.IsBase (Set.range fun i => f i j) := by
  have used (e : E) (h : 0 < (univ.filter fun i => e ∈ B i).card) :
      e ∈ univ.biUnion B := by
    obtain ⟨i,hi⟩ := card_pos.mp h
    exact mem_biUnion.mpr ⟨i,mem_filter.mp hi⟩
  obtain ⟨G,hr,hc⟩ := RotaHighGirth.boundedGrid rank rows girth (fun e h => cap e (used e h))
  refine ⟨fun i j => G j i,fun i => ⟨(hr i).1,?_⟩,fun j => ⟨(hc j).1,?_⟩⟩
  · simpa using congrArg (fun T : Finset E => (T : Set E)) (hr i).2
  · simpa using (hc j).2

example (hn : 3 ≤ n) (rank : M.eRank = n) (rows : ∀ i, M.IsBase (B i : Set E))
    (girth : ∀ C, M.IsCircuit C → (n-1 : ℕ) ≤ C.encard)
    (spread : ∀ U ⊆ univ.biUnion B, U.card = n →
      10000 * (n : ℝ)^((4 : ℝ)/5) ≤ (∑ i, ((B i \ U).card : ℝ)) / n) :
    ∃ f : Fin n → Fin n → E,
      (∀ i, Function.Injective (f i) ∧ Set.range (f i) = (B i : Set E)) ∧
      ∀ j, Function.Injective (fun i => f i j) ∧ M.IsBase (Set.range fun i => f i j) := by
  obtain ⟨G,hr,hc⟩ := RotaHighGirth.spreadGrid hn rank rows girth
    (fun U sub size => by simpa only [show (10:ℝ)^4 = 10000 by norm_num] using spread U sub size)
  refine ⟨fun i j => G j i,fun i => ⟨(hr i).1,?_⟩,fun j => ⟨(hc j).1,?_⟩⟩
  · simpa using congrArg (fun T : Finset E => (T : Set E)) (hr i).2
  · simpa using (hc j).2

end

-- Check the type and assumptions of the main theorems.
#check RotaHighGirth.boundedGrid
#check RotaHighGirth.spreadGrid
#check RotaHighGirth.concentration
#check RotaHighGirth.farCorollary

-- Check each public theorem.
#print axioms RotaHighGirth.switchPreservesRows
#print axioms RotaHighGirth.twoTransfers
#print axioms RotaHighGirth.absentPair
#print axioms RotaHighGirth.manyAbsent
#print axioms RotaHighGirth.threeColumnCount
#print axioms RotaHighGirth.impossibleCount
#print axioms RotaHighGirth.obstructionExcluded
#print axioms RotaHighGirth.countEdges
#print axioms RotaHighGirth.saturatingMatching
#print axioms RotaHighGirth.properGrid
#print axioms RotaHighGirth.baseSize
#print axioms RotaHighGirth.baseOfSize
#print axioms RotaHighGirth.essentialBound
#print axioms RotaHighGirth.tooLarge
#print axioms RotaHighGirth.twoExceptions
#print axioms RotaHighGirth.twoIntersections
#print axioms RotaHighGirth.Active.repair
#print axioms RotaHighGirth.Active.movedDep
#print axioms RotaHighGirth.Active.movedSize
#print axioms RotaHighGirth.Active.offDiagonal
#print axioms RotaHighGirth.Active.reverseIndex
#print axioms RotaHighGirth.Branches.Jsize
#print axioms RotaHighGirth.Branches.lower
#print axioms RotaHighGirth.Branches.thirdBase
#print axioms RotaHighGirth.Branches.upper
#print axioms RotaHighGirth.Active.movedClosure
#print axioms RotaHighGirth.Active.remaining
#print axioms RotaHighGirth.Active.movedDelete
#print axioms RotaHighGirth.Active.flip
#print axioms RotaHighGirth.Active.reverseBounds
#print axioms RotaHighGirth.Proper.size
#print axioms RotaHighGirth.Proper.frequency
#print axioms RotaHighGirth.existsProper
#print axioms RotaHighGirth.existsCheapest
#print axioms RotaHighGirth.Supported.orient
#print axioms RotaHighGirth.Scene.joint
#print axioms RotaHighGirth.Scene.noCap
#print axioms RotaHighGirth.parametersExist
#print axioms RotaHighGirth.spreadImpossible
#print axioms RotaHighGirth.Scene.noSpread
#print axioms RotaHighGirth.spreadOfLight
#print axioms RotaHighGirth.concentrationOfLight
#print axioms RotaHighGirth.Path.symm
#print axioms RotaHighGirth.Path.first
#print axioms RotaHighGirth.Path.mem
#print axioms RotaHighGirth.Path.survive
#print axioms RotaHighGirth.Path.meet
#print axioms RotaHighGirth.Path.switched
#print axioms RotaHighGirth.Path.injective
#print axioms RotaHighGirth.pathsFrom
#print axioms RotaHighGirth.paths
#print axioms RotaHighGirth.moveOther
#print axioms RotaHighGirth.moveOff
#print axioms RotaHighGirth.Path.distinct
#print axioms RotaHighGirth.Proper.moveFirst
#print axioms RotaHighGirth.Proper.moveSecond
#print axioms RotaHighGirth.Proper.afterMove
#print axioms RotaHighGirth.Near.delete
#print axioms RotaHighGirth.insertPrice
#print axioms RotaHighGirth.noLoss
#print axioms RotaHighGirth.transferGeometry
#print axioms RotaHighGirth.intrusion_triangle
#print axioms RotaHighGirth.intrusion_move
#print axioms RotaHighGirth.Reach.mono
#print axioms RotaHighGirth.Reach.intrusion_le
#print axioms RotaHighGirth.Local.weaken
#print axioms RotaHighGirth.intrusion_self
#print axioms RotaHighGirth.Local.compare
#print axioms RotaHighGirth.Local.transfer
#print axioms RotaHighGirth.simultaneous
#print axioms RotaHighGirth.Proper.ground
#print axioms RotaHighGirth.targets
#print axioms RotaHighGirth.Fitted.restrict
#print axioms RotaHighGirth.Fitted.step
#print axioms RotaHighGirth.Fitted.backPath
#print axioms RotaHighGirth.Fitted.reverse
#print axioms RotaHighGirth.Fitted.block
#print axioms RotaHighGirth.Fitted.branches
#print axioms RotaHighGirth.Fitted.scene
#print axioms RotaHighGirth.smallIndep
#print axioms RotaHighGirth.awaySum
#print axioms RotaHighGirth.misses
#print axioms RotaHighGirth.twoOutside
#print axioms RotaHighGirth.Local.near
#print axioms RotaHighGirth.Local.fan
#print axioms RotaHighGirth.BadFlat.closed
#print axioms RotaHighGirth.BadFlat.lower
#print axioms RotaHighGirth.BadFlat.noBase
#print axioms RotaHighGirth.BadFlat.few
#print axioms RotaHighGirth.tripleOfCap
#print axioms RotaHighGirth.Triple.cross
#print axioms RotaHighGirth.crossRows
#print axioms RotaHighGirth.omits
#print axioms RotaHighGirth.otherLabel
#print axioms RotaHighGirth.partner
#print axioms RotaHighGirth.newFlat
#print axioms RotaHighGirth.erasedFlat
#print axioms RotaHighGirth.beyond
#print axioms RotaHighGirth.awayMono
#print axioms RotaHighGirth.awayUnion
#print axioms RotaHighGirth.noPencil
#print axioms RotaHighGirth.boundedMultiplicity
#print axioms RotaHighGirth.boundedGrid
#print axioms RotaHighGirth.localFar
#print axioms RotaHighGirth.Reserve.step
#print axioms RotaHighGirth.Reserve.colorPotential
#print axioms RotaHighGirth.Reserve.large
#print axioms RotaHighGirth.Reserve.cube
#print axioms RotaHighGirth.Reserve.energy_bound
#print axioms RotaHighGirth.Reserve.color
#print axioms RotaHighGirth.Reserve.blocks
#print axioms RotaHighGirth.Reserve.forbidden
#print axioms RotaHighGirth.Reserve.hall
#print axioms RotaHighGirth.Reserve.rounds
#print axioms RotaHighGirth.Reserve.reserve
#print axioms RotaHighGirth.Reserve.heavy_count
#print axioms RotaHighGirth.Reserve.total_missed
#print axioms RotaHighGirth.Reserve.exchange
#print axioms RotaHighGirth.Reserve.balance
#print axioms RotaHighGirth.Reserve.balanced_missing
#print axioms RotaHighGirth.Reserve.prepare
#print axioms RotaHighGirth.Reserve.optimize
#print axioms RotaHighGirth.Reserve.few_atypical
#print axioms RotaHighGirth.Reserve.Active_loss
#print axioms RotaHighGirth.Reserve.robust
#print axioms RotaHighGirth.Reserve.typicalChoice
#print axioms RotaHighGirth.Reserve.manyFan
#print axioms RotaHighGirth.Reserve.chooseTransfer
#print axioms RotaHighGirth.Reserve.lightSub
#print axioms RotaHighGirth.Reserve.chooseSecond
#print axioms RotaHighGirth.lightConstruction
#print axioms RotaHighGirth.outside_plus_load
#print axioms RotaHighGirth.concentration_iff
#print axioms RotaHighGirth.spread
#print axioms RotaHighGirth.concentration
#print axioms RotaHighGirth.spreadGrid
#print axioms RotaHighGirth.farCorollary
