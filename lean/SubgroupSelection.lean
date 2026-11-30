import Lean

namespace SubgroupSelection

/-- K and f are scaled so 0 ≤ f ≤ den. This is the pointwise
    inequality underneath the rare-weight threshold certificate. -/
theorem threshold_majorant (k f t den : Int) (fraction : 0 ≤ f)
    (bounded : f ≤ den) :
    k*f ≤ t*f + max 0 (k-t)*den := by
  by_cases h : t ≤ k
  · rw [Int.max_eq_right (show 0 ≤ k-t by omega)]
    have calcBound := Int.mul_le_mul_of_nonneg_left bounded (show 0 ≤ k-t by omega)
    rw [Int.sub_mul] at calcBound
    omega
  · rw [Int.max_eq_left (show k-t ≤ 0 by omega)]
    have calcBound := Int.mul_le_mul_of_nonneg_right (show k ≤ t by omega) fraction
    omega

theorem threshold_tight_at_extremes (k t den : Int) :
    (k ≤ t → k*0 = t*0 + max 0 (k-t)*den) ∧
    (t ≤ k → k*den = t*den + max 0 (k-t)*den) := by
  constructor
  · intro h
    rw [Int.max_eq_left (show k-t ≤ 0 by omega)]
    simp
  · intro h
    rw [Int.max_eq_right (show 0 ≤ k-t by omega), Int.sub_mul]
    omega

#print axioms threshold_majorant
#print axioms threshold_tight_at_extremes

end SubgroupSelection
