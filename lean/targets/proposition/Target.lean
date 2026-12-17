import Mathlib

/-- Uniform counting on all labelled simple graphs gives the law in G(n, 1/2):
every graph has probability 2 raised to minus the number of possible edges. -/
private noncomputable def chromaticProbability (n : ℕ) (event : ℕ → Prop) : ℝ := by
  classical
  exact ((Finset.univ.filter fun G : SimpleGraph (Fin n) =>
    event G.chromaticNumber.toNat).card : ℝ) /
      (Fintype.card (SimpleGraph (Fin n)) : ℝ)

def wishpool_target_prop : Prop :=
  ∃ radius : ℕ → ℝ,
    Filter.Tendsto radius Filter.atTop Filter.atTop ∧
      ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ center : ℝ,
        chromaticProbability n (fun k => |(k : ℝ) - center| < radius n) < (1 / 2 : ℝ)
