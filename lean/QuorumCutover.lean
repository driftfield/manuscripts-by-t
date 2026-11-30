import Lean

namespace QuorumCutover

def overlapObjective (s a b t : Int) := max 0 (t-s) + max 0 (a-t) + max 0 (b-t)

-- Use a weighted sum of backward hinges plus a linear term. All three
-- breakpoints enter symmetrically after the forward hinge is rewritten.
def hingeSum (x y z t : Int) := t + max 0 (x-t) + max 0 (y-t) + max 0 (z-t)

theorem rewrite_objective (s a b t : Int) :
    overlapObjective s a b t = hingeSum s a b t - s := by
  unfold overlapObjective hingeSum
  omega

/-- The paper's median-and-clamp step applies to these sorted breakpoints. -/
theorem clamped_median_minimizes (x y z lo hi t : Int)
    (orderedLow : x ≤ y) (orderedHigh : y ≤ z) (lower : lo ≤ t) (upper : t ≤ hi) :
    hingeSum x y z (max lo (min y hi)) ≤ hingeSum x y z t := by
  unfold hingeSum
  omega

#print axioms rewrite_objective
#print axioms clamped_median_minimizes

end QuorumCutover
