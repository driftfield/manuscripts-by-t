import Lean

namespace ForecastAuditAllocation

/-- Clear the positive common denominator k(k+1) in the paper's
    one-slot reduction from a/k to a/(k+1). -/
theorem scaled_one_slot_gain (a k : Int) :
    a*(k+1)-a*k = a := by
  simp only [Int.mul_add, Int.mul_one]
  omega

/-- The denominator grows with the number of allocated slots. -/
theorem marginal_denominator_monotone (k j : Nat) (ordered : k ≤ j) :
    k*(k+1) ≤ j*(j+1) :=
  Nat.mul_le_mul ordered (Nat.succ_le_succ ordered)

theorem residual_variance_difference (a b p q : Int) :
    (q*a+p*b)-(p*a+q*b) = (q-p)*(a-b) := by
  simp only [Int.sub_mul, Int.mul_sub]
  omega

#print axioms scaled_one_slot_gain
#print axioms marginal_denominator_monotone
#print axioms residual_variance_difference

end ForecastAuditAllocation
