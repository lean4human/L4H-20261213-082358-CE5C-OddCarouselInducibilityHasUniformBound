import Mathlib

/-- The carousel arc follows one of the first k forward steps around the cycle. -/
def SikoraKucCarousel.arc (k : ℕ) (u v : Fin (2 * k + 1)) : Prop :=
  let step := (v.val + (2 * k + 1) - u.val) % (2 * k + 1)
  1 ≤ step ∧ step ≤ k

/-- A tournament is a loopless orientation of the complete graph. -/
def SikoraKucCarousel.isTournament {n : ℕ} (arc : Fin n → Fin n → Prop) : Prop :=
  (∀ u, ¬ arc u u) ∧
    ∀ u v, u ≠ v → (arc u v ↔ ¬ arc v u)

/-- The proportion of vertex subsets of size 2 * k + 1 inducing the carousel. -/
noncomputable def SikoraKucCarousel.inducedDensity (k n : ℕ)
    (arc : Fin n → Fin n → Prop) : ℝ := by
  classical
  let copies := (Finset.univ : Finset (Fin n)).powerset.filter fun vertices =>
    vertices.card = 2 * k + 1 ∧
      ∃ label : Fin (2 * k + 1) ≃ {v : Fin n // v ∈ vertices},
        ∀ u v, SikoraKucCarousel.arc k u v ↔ arc (label u).val (label v).val
  exact (copies.card : ℝ) / (Nat.choose n (2 * k + 1) : ℝ)

/-- A uniform bound on the limiting maximum densities, in epsilon form. -/
def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧
    ∀ k : ℕ, 1 ≤ k →
      ∀ ε : ℝ, 0 < ε →
        ∃ N : ℕ, 2 * k + 1 ≤ N ∧
          ∀ n : ℕ, N ≤ n →
            ∀ arc : Fin n → Fin n → Prop, SikoraKucCarousel.isTournament arc →
              SikoraKucCarousel.inducedDensity k n arc ≤ C * (1 / 4 : ℝ) ^ k + ε
