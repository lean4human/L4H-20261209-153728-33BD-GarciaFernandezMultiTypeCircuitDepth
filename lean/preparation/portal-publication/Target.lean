import Mathlib

/-- Labels 0 and 1 denote κ and −κ. Every label below n appears on the chain. -/
def garciaFernandezMultiTypePlacement (N n : ℕ) (theta : ℕ → ℕ) : Prop :=
  (∀ i : ℕ, 1 ≤ i → i ≤ N → theta i < n) ∧
  (∀ a : ℕ, a < n → ∃ i : ℕ, 1 ≤ i ∧ i ≤ N ∧ theta i = a) ∧
  (theta N = 0 ∨ theta N = 1)

/-- The support of the gate acting on the bond from j to j + 1. -/
def garciaFernandezMultiTypeBond (j : ℕ) : Finset ℕ := {j, j + 1}

/-- Gate supports in time order from (35) and (47), with the scalar factors removed. -/
def garciaFernandezMultiTypeCircuit (N : ℕ) (theta : ℕ → ℕ) : List (Finset ℕ) :=
  let bonds := List.range' 1 (N - 1)
  let descending :=
    ((bonds.filter fun j => decide (theta j ≠ 1)).reverse).map garciaFernandezMultiTypeBond
  let ascending :=
    (bonds.filter fun j => decide (theta j ≠ 0)).map garciaFernandezMultiTypeBond
  let middle : List (Finset ℕ) := descending ++ [{1}] ++ ascending
  if theta N = 0 then [{N}] ++ middle else middle ++ [{N}]

/-- A layer assignment preserves the order of every pair of gates with a shared site. -/
def garciaFernandezMultiTypeRunsIn (gates : List (Finset ℕ)) (d : ℕ) : Prop :=
  ∃ layer : ℕ → ℕ,
    (∀ i < gates.length, layer i < d) ∧
    ∀ j < gates.length, ∀ i < j,
      (gates.getD i ∅ ∩ gates.getD j ∅).Nonempty → layer i < layer j

/-- The first depth conjecture in §3.3.3 of arXiv:2607.02093v1. -/
def wishpool_target_prop : Prop :=
  ∀ N nθ : ℕ, 3 < nθ → nθ ≤ N →
    IsLeast
      {d : ℕ | ∃ theta : ℕ → ℕ, garciaFernandezMultiTypePlacement N nθ theta ∧
        garciaFernandezMultiTypeRunsIn (garciaFernandezMultiTypeCircuit N theta) d}
      (2 * nθ - 2)
