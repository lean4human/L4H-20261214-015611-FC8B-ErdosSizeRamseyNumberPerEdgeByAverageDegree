import Mathlib

def wishpool_target_prop : Prop := (
∃ f : ℝ → ℝ,
  Filter.Tendsto (fun x : ℝ => f x / x) Filter.atTop Filter.atTop ∧
    ∃ C₀ : ℝ, ∀ (n : ℕ) (G : SimpleGraph (Fin n)), 0 < n →
      let e : ℕ := G.edgeSet.ncard
      let d : ℝ := (e : ℝ) / (n : ℝ)
      C₀ ≤ d →
        let sizeRamsey : ℕ :=
          sInf { k : ℕ | ∃ (m : ℕ) (H : SimpleGraph (Fin m)),
            H.edgeSet.ncard = k ∧
              ∀ R : SimpleGraph (Fin m), R ≤ H →
                G.IsContained R ∨ G.IsContained (H \ R) }
        (e : ℝ) * f d < (sizeRamsey : ℝ)
)
