import Lean

namespace ConsequenceTone

def abs (x : Int) := max x (-x)

/-- Scaling the actual cell ratings by twice the common denominator
    avoids all parity restrictions on the contrast and interaction. -/
theorem sharp_factorial_interval (cap A B C : Int)
    (aLow : -cap ≤ A) (aHigh : A ≤ cap)
    (bLow : -cap ≤ B) (bHigh : B ≤ cap) :
    (∃ pp pm mp mm : Int,
      0 ≤ pp ∧ pp ≤ 2*cap ∧ 0 ≤ pm ∧ pm ≤ 2*cap ∧
      0 ≤ mp ∧ mp ≤ 2*cap ∧ 0 ≤ mm ∧ mm ≤ 2*cap ∧
      pp-mm = 2*A ∧ pm-mp = 2*B ∧ pp+mm-pm-mp = 2*C) ↔
    -(2*cap-abs A-abs B) ≤ C ∧ C ≤ 2*cap-abs A-abs B := by
  unfold abs
  constructor
  · rintro ⟨pp, pm, mp, mm, p0, p1, q0, q1, r0, r1, s0, s1, ea, eb, ec⟩
    omega
  · rintro ⟨lo, hi⟩
    let sa := max (max A (-A)) (C + max B (-B))
    let sb := sa-C
    exact ⟨sa+A, sb+B, sb-B, sa-A,
      by dsimp [sa]; omega, by dsimp [sa]; omega,
      by dsimp [sb, sa]; omega, by dsimp [sb, sa]; omega,
      by dsimp [sb, sa]; omega, by dsimp [sb, sa]; omega,
      by dsimp [sa]; omega, by dsimp [sa]; omega,
      by omega, by omega, by dsimp [sb]; omega⟩

#print axioms sharp_factorial_interval

end ConsequenceTone
