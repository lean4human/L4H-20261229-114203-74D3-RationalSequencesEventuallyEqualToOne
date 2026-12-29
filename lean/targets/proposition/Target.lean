import Mathlib

def wishpool_target_prop : Prop := (
let S : Set (ℕ → ℚ) := {x | ∃ n : ℕ, ∀ i ≥ n, x i = 1}; Cardinal.mk S = Cardinal.aleph0 ∧ (∀ n : ℕ, ∀ w : Fin n → ℚ, ∃ x ∈ S, ∀ i : Fin n, x i.val = w i) ∧ (∀ x ∈ S, ∀ j : ℕ, ∀ r : ℚ, (fun i => if i = j then r else x i) ∈ S) ∧ (fun _ : ℕ => (2 : ℚ)) ∉ S
)
