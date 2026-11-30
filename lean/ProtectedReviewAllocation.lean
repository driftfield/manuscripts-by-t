import Lean

namespace ProtectedReviewAllocation

/-- Scaled counts and bounds. Swapping mass between two fractional
    coordinates gives two positive moves with identical total count. -/
theorem pair_swap_feasible (x y lx hx ly hy : Int)
    (xl : lx < x) (xh : x < hx) (yl : ly < y) (yh : y < hy) :
    let up := min (hx-x) (y-ly)
    let down := min (x-lx) (hy-y)
    0 < up ∧ 0 < down ∧
    lx ≤ x+up ∧ x+up ≤ hx ∧ ly ≤ y-up ∧ y-up ≤ hy ∧
    lx ≤ x-down ∧ x-down ≤ hx ∧ ly ≤ y+down ∧ y+down ≤ hy ∧
    (x+up = hx ∨ y-up = ly) ∧ (x-down = lx ∨ y+down = hy) ∧
    (x+up)+(y-up) = x+y ∧ (x-down)+(y+down) = x+y := by
  omega

/-- Multiplying by the common denominator of the two rounding probabilities
    proves that each coordinate retains its expected count. -/
theorem swap_expectation (x y up down : Int) :
    down*(x+up)+up*(x-down) = (up+down)*x ∧
    down*(y-up)+up*(y+down) = (up+down)*y := by
  simp only [Int.mul_add, Int.mul_sub, Int.add_mul]
  rw [Int.mul_comm down up]
  omega

#print axioms pair_swap_feasible
#print axioms swap_expectation

end ProtectedReviewAllocation
