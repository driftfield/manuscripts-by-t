import Lean

namespace RobustConsultation

def value (mid p r d : Int) := max (max p (2*mid-p)) (max (r-d) (2*mid-r-d))

private theorem clamp_score (mid lo hi x : Int) (lower : lo ≤ x) (upper : x ≤ hi) :
    let c := max lo (min mid hi)
    lo ≤ c ∧ c ≤ hi ∧
      max c (2*mid-c) = max (max lo (2*mid-hi)) mid ∧
      max c (2*mid-c) ≤ max x (2*mid-x) := by
  omega

private theorem shift_max (x y d : Int) :
    max (x-d) (y-d) = max x y-d := by omega

/-- The least favorable point in a rectangle is its coordinatewise
    projection of the neutral belief/reliability. -/
theorem rectangle_minimum (mid lo hi rlo rhi d p r : Int)
    (cost : 0 ≤ d) (hp : lo ≤ p) (hp' : p ≤ hi) (hr : rlo ≤ r) (hr' : r ≤ rhi) :
    let pp := max lo (min mid hi)
    let rr := max rlo (min mid rhi)
    lo ≤ pp ∧ pp ≤ hi ∧ rlo ≤ rr ∧ rr ≤ rhi ∧
      value mid pp rr d = max (max (max lo (2*mid-hi)) mid) (max (rlo-d) (2*mid-rhi-d)) ∧
      value mid pp rr d ≤ value mid p r d := by
  let pp := max lo (min mid hi)
  let rr := max rlo (min mid rhi)
  obtain ⟨pLo, pHi, pValue, pMin⟩ := clamp_score mid lo hi p hp hp'
  obtain ⟨rLo, rHi, rValue, rMin⟩ := clamp_score mid rlo rhi r hr hr'
  refine ⟨pLo, pHi, rLo, rHi, ?_, ?_⟩
  · change value mid pp rr d = _
    unfold value
    rw [shift_max, pValue, rValue]
    generalize hpBest : max (max lo (2*mid-hi)) mid = pBest
    generalize hrBest : max (rlo-d) (2*mid-rhi-d) = rBest
    have pAbove : mid ≤ pBest := by rw [← hpBest]; omega
    have rShift : max (max rlo (2*mid-rhi)) mid - d = max rBest (mid-d) := by
      rw [← hrBest, shift_max]
      omega
    rw [rShift]
    omega
  · change value mid pp rr d ≤ value mid p r d
    unfold value
    rw [shift_max, shift_max]
    change max (max pp (2*mid-pp)) (max rr (2*mid-rr)-d) ≤
      max (max p (2*mid-p)) (max r (2*mid-r)-d)
    exact Int.max_le.mpr ⟨Int.le_trans pMin (Int.le_max_left _ _),
      Int.le_trans (Int.sub_le_sub_right rMin d) (Int.le_max_right _ _)⟩

/-- Pointwise threshold underlying the exact quota formula, with
    the question rate represented by num/den. -/
theorem quota_bound (num den a b target : Int) :
    den*target ≤ den*a + num*(b-a) ↔ den*(target-a) ≤ num*(b-a) := by
  simp only [Int.mul_sub]
  omega

#print axioms rectangle_minimum
#print axioms quota_bound

end RobustConsultation
