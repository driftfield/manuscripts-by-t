import Lean

namespace SelectiveHarmAudits

/-- Cross-multiplication of Bayes' admitted-harm fraction.
    h and cap are the actual and bounded harm weights at fixed clean weight c. -/
theorem admitted_fraction_bound (h cap c : Int) (bound : h ≤ cap) (clean : 0 ≤ c) :
    h*(cap+c) ≤ cap*(h+c) := by
  have productBound := Int.mul_le_mul_of_nonneg_right bound clean
  simp only [Int.mul_add]
  rw [Int.mul_comm h cap]
  omega

/-- After cancellation, the numerator of the difference between
    the conditional mean e-factor and one is (r-q)*(b-q). -/
theorem conditional_factor_excess (r q b : Int) (nullBound : r ≤ q)
    (predictable : q ≤ b) :
    (r-q)*(b-q) ≤ 0 := by
  have h := Int.mul_le_mul_of_nonneg_right (show r-q ≤ 0 by omega)
    (show 0 ≤ b-q by omega)
  simpa using h

#print axioms admitted_fraction_bound
#print axioms conditional_factor_excess

end SelectiveHarmAudits
