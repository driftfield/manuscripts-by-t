import Lean

namespace ReversibleContainment

/-- Denominator-cleared form of the supporting line in the hold test.
    A point on or above it cannot have both losses below the equalizer. -/
theorem above_support_cannot_improve (C H equalizer x y : Int) (cost : 0 < C)
    (harm : 0 ≤ H) (above : H*equalizer+C*equalizer ≤ H*x+C*y) :
    ¬ (x < equalizer ∧ y < equalizer) := by
  rintro ⟨xBelow, yBelow⟩
  have xTerm := Int.mul_le_mul_of_nonneg_left (show x ≤ equalizer by omega) harm
  have yTerm := Int.mul_lt_mul_of_pos_left yBelow cost
  omega

/-- If b<t, assign hold weight C and restriction weight t-b.
    These are the unnormalized weights of the paper's candidate mixture. -/
theorem restriction_hold_equalizes (C b t : Int) :
    C*b+(t-b)*C = C*t := by
  rw [Int.sub_mul, Int.mul_comm t C, Int.mul_comm b C]
  omega

/-- The other branch assigns hold weight H and release weight b-t. -/
theorem release_hold_equalizes (H b t : Int) :
    H*t+(b-t)*H = H*b := by
  rw [Int.sub_mul, Int.mul_comm b H, Int.mul_comm t H]
  omega

#print axioms above_support_cannot_improve
#print axioms restriction_hold_equalizes
#print axioms release_hold_equalizes

end ReversibleContainment
