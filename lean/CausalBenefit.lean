import Lean

namespace CausalBenefit

/-- All masses share the same positive denominator, represented by cap.
    The witness u is the common-success cell. -/
theorem sharp_coupling_region (cap pMin pMax qMin qMax b h : Int)
    (pOrder : pMin ≤ pMax) (qOrder : qMin ≤ qMax) :
    (0 ≤ b ∧ 0 ≤ h ∧ ∃ u : Int,
        0 ≤ u ∧ b+h+u ≤ cap ∧
        pMin ≤ b+u ∧ b+u ≤ pMax ∧ qMin ≤ h+u ∧ h+u ≤ qMax) ↔
    (0 ≤ b ∧ b ≤ min pMax (cap-qMin) ∧
     0 ≤ h ∧ h ≤ min qMax (cap-pMin) ∧ b+h ≤ cap ∧
     pMin-qMax ≤ b-h ∧ b-h ≤ pMax-qMin) := by
  constructor
  · rintro ⟨hb, hh, u, u0, total, hp, hp', hq, hq'⟩
    omega
  · rintro ⟨hb, hb', hh, hh', total, gap, gap'⟩
    let u := max 0 (max (pMin-b) (qMin-h))
    refine ⟨hb, hh, u, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> dsimp [u] <;> omega

#print axioms sharp_coupling_region

end CausalBenefit
