import Mathlib
import Target

def Hong.tail (n : ℕ) : Set (ℕ → ℚ) := {x | ∀ i ≥ n, x i = 1}

def Hong.eventuallyOne : Set (ℕ → ℚ) := {x | ∃ n : ℕ, ∀ i ≥ n, x i = 1}

theorem Hong.tail_countable (n : ℕ) : (Hong.tail n).Countable := by
  have h : Countable (Hong.tail n) := by
    have hinj : Function.Injective
        (fun x : Hong.tail n => fun i : Fin n => (x : ℕ → ℚ) i.val) := by
      intro x y hxy
      apply Subtype.ext
      funext i
      by_cases hi : i < n
      · exact congrFun hxy ⟨i, hi⟩
      · rw [x.property i (by omega), y.property i (by omega)]
    exact hinj.countable
  exact Set.countable_coe_iff.mp h

theorem Hong.eventuallyOne_countable : Hong.eventuallyOne.Countable := by
  have hcover : Hong.eventuallyOne = ⋃ n : ℕ, Hong.tail n := by
    ext x
    simp [Hong.eventuallyOne, Hong.tail]
  rw [hcover]
  exact Set.countable_iUnion Hong.tail_countable

theorem Hong.eventuallyOne_infinite : Hong.eventuallyOne.Infinite := by
  apply Set.infinite_of_injective_forall_mem
    (f := fun k : ℕ => fun i : ℕ => if i = k then (2 : ℚ) else 1)
  · intro k l hkl
    by_contra hne
    have := congrFun hkl k
    simp [hne] at this
  · intro k
    exact ⟨k + 1, fun i hi => by
      have : i ≠ k := by omega
      simp [this]⟩

theorem Hong.eventuallyOne_card : Cardinal.mk Hong.eventuallyOne = Cardinal.aleph0 := by
  have hc : Countable Hong.eventuallyOne :=
    Set.countable_coe_iff.mpr Hong.eventuallyOne_countable
  have hi : Infinite Hong.eventuallyOne :=
    Set.infinite_coe_iff.mpr Hong.eventuallyOne_infinite
  exact Cardinal.mk_eq_aleph0 _

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨Hong.eventuallyOne_card, ?_, ?_, ?_⟩
  · intro n w
    refine ⟨fun i => if h : i < n then w ⟨i, h⟩ else 1, ⟨n, fun i hi => ?_⟩, fun i => ?_⟩
    · simp [Nat.not_lt.mpr hi]
    · simp [i.isLt]
  · rintro x ⟨n, hn⟩ j r
    refine ⟨max n (j + 1), fun i hi => ?_⟩
    have hij : i ≠ j := by omega
    have hin : i ≥ n := le_trans (le_max_left n (j + 1)) hi
    simp [hij, hn i hin]
  · rintro ⟨n, hn⟩
    have := hn n (le_refl n)
    norm_num at this
