import Mathlib

noncomputable def erdosSelfridge (k : ℕ) : ℕ :=
  sInf {n : ℕ | k + 1 < n ∧
    ∀ p : ℕ, p.Prime → p ≤ k → ¬ (p ∣ n.choose k)}

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, ∃ K : ℕ, ∀ k : ℕ, K < k → k ^ d < erdosSelfridge k
