-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.IterateExponentialParity

open D5.S1.Recurrence.Residue.IntegralEGFComposition (eCoeff)
open D5.S1.Recurrence.Residue.QuarticEGFFixedPoint (eCoeff_encode iterateComp)
open D5.S1.Recurrence.Residue.IterateExponentialParity
  (aK AK A_equation fixed_unique parity_iterate_six)

theorem wishpool_solution : wishpool_target_prop := by
  intro A a hzero heq hcoeff n hn
  change A = PowerSeries.X * (PowerSeries.exp ℚ).subst (iterateComp A 6) at heq
  have hA : A = AK 6 :=
    fixed_unique 6 hzero (A_equation 6).1 heq (A_equation 6).2
  have hcast : (a n : ℚ) = (aK 6 n : ℚ) := calc
    (a n : ℚ) = eCoeff A n := (hcoeff n hn).symm
    _ = eCoeff (AK 6) n := by rw [hA]
    _ = (aK 6 n : ℚ) := eCoeff_encode (fun j => (aK 6 j : ℚ)) n
  have ha : a n = aK 6 n := by exact_mod_cast hcast
  rw [ha]
  exact parity_iterate_six n hn
