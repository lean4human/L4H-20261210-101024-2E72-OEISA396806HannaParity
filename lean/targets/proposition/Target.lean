import Mathlib

noncomputable def a396806Iterate (A : PowerSeries ℚ) : ℕ → PowerSeries ℚ
  | 0 => PowerSeries.X
  | k + 1 => A.subst (a396806Iterate A k)

def wishpool_target_prop : Prop :=
  ∀ (A : PowerSeries ℚ) (a : ℕ → ℕ),
    PowerSeries.constantCoeff A = 0 →
    A = PowerSeries.X * (PowerSeries.exp ℚ).subst (a396806Iterate A 6) →
    (∀ n : ℕ, 1 ≤ n → (n.factorial : ℚ) * PowerSeries.coeff n A = (a n : ℚ)) →
    ∀ n : ℕ, 1 ≤ n → (Odd (a n) ↔ Odd n)
