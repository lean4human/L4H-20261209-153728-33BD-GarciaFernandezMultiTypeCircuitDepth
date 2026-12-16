import Target

private def fourTypePlacement (site : ℕ) : ℕ :=
  ([2, 0, 1, 3, 0] : List ℕ).getD (site - 1) 0

private def fourTypeLayer (gate : ℕ) : ℕ :=
  ([0, 1, 0, 1, 2, 3, 2, 3] : List ℕ).getD gate 0

private theorem fourTypePlacement_valid :
    garciaFernandezMultiTypePlacement 5 4 fourTypePlacement := by
  have inRange : ∀ i : Fin 6, fourTypePlacement i.val < 4 := by decide +kernel
  have used : ∀ a : Fin 4, ∃ i : Fin 5, fourTypePlacement (i.val + 1) = a.val := by
    decide +kernel
  refine ⟨?_, ?_, Or.inl (by decide +kernel)⟩
  · intro i _ hi
    exact inRange ⟨i, by omega⟩
  · intro a ha
    obtain ⟨i, hi⟩ := used ⟨a, ha⟩
    exact ⟨i.val + 1, by omega, by omega, hi⟩

private theorem fourTypeCircuit_fits :
    garciaFernandezMultiTypeRunsIn (garciaFernandezMultiTypeCircuit 5 fourTypePlacement) 4 := by
  let gates := garciaFernandezMultiTypeCircuit 5 fourTypePlacement
  have bounded : ∀ i : Fin gates.length, fourTypeLayer i.val < 4 := by decide +kernel
  have ordered : ∀ i j : Fin gates.length, i.val < j.val →
      (gates.getD i.val ∅ ∩ gates.getD j.val ∅).Nonempty →
      fourTypeLayer i.val < fourTypeLayer j.val := by decide +kernel
  exact ⟨fourTypeLayer, fun i hi => bounded ⟨i, hi⟩,
    fun j hj i hij h => ordered ⟨i, hij.trans hj⟩ ⟨j, hj⟩ hij h⟩

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro claim
  have least := claim 5 4 (by decide) (by decide)
  have witness : 4 ∈ {d : ℕ | ∃ theta : ℕ → ℕ,
      garciaFernandezMultiTypePlacement 5 4 theta ∧
      garciaFernandezMultiTypeRunsIn (garciaFernandezMultiTypeCircuit 5 theta) d} :=
    ⟨fourTypePlacement, fourTypePlacement_valid, fourTypeCircuit_fits⟩
  have absurd := least.2 witness
  change 6 ≤ 4 at absurd
  omega
