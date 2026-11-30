import Lean

namespace AbstentionTransfer

def abs (x : Int) := max x (-x)

/-- Exact accepted-error mass interval for fixed target coverage.
    All masses and the TV radius use one scale. -/
theorem fixed_coverage_interval (a p q e x : Int) :
    (0 ≤ x ∧ x ≤ q ∧ abs (q-p) ≤ e ∧ abs (x-a) ≤ e ∧ abs (q-p-(x-a)) ≤ e) ↔
    (abs (q-p) ≤ e ∧ max 0 (a+max 0 (q-p)-e) ≤ x ∧
      x ≤ min q (a+min 0 (q-p)+e)) := by
  unfold abs
  omega

#print axioms fixed_coverage_interval

end AbstentionTransfer
