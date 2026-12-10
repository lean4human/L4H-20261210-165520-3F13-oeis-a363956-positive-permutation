import Mathlib

open scoped ArithmeticFunction.omega

/-- Zero-based prime enumeration. -/
noncomputable def a363956Prime (r : ℕ) : ℕ := Nat.nth Nat.Prime r

/-- Least positive multiple of q outside the finite set of used values. -/
noncomputable def a363956Next (q : ℕ) (used : Finset ℕ) : ℕ :=
  sInf {y | 0 < y ∧ y ∉ used ∧ q ∣ y}

/-- The current term and the used values, starting after both seeds. -/
noncomputable def a363956State : ℕ → ℕ × Finset ℕ
  | 0 => (2, {1, 2})
  | k + 1 =>
      let y := a363956Next (a363956Prime (ω (a363956State k).1 - 1)) (a363956State k).2
      (y, insert y (a363956State k).2)

noncomputable def a363956Tail (n : ℕ) : ℕ := (a363956State n).1

/-- A363956 at positive indices, with a dummy value at index zero. -/
noncomputable def a363956Seq (n : ℕ) : ℕ := if n ≤ 1 then 1 else a363956Tail (n - 2)

/-- The sequence is a bijection from the positive integers to themselves. -/
def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 0 < n → 0 < a363956Seq n) ∧
  (∀ i j : ℕ, 0 < i → 0 < j → a363956Seq i = a363956Seq j → i = j) ∧
  (∀ m : ℕ, 0 < m → ∃ n : ℕ, 0 < n ∧ a363956Seq n = m)
