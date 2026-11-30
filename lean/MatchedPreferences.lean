import Lean

namespace MatchedPreferences

/-- A pair of surviving anchor roots cannot disagree on any component.
    Taking the same root twice handles internally inconsistent roots. -/
theorem compatible_anchors_iff {Root Component : Type}
    (kept : Root → Prop) (anchor : Root → Component → Bool → Prop) :
    (∃ orientation : Component → Bool, ∀ r c label,
      kept r → anchor r c label → orientation c = label) ↔
    (∀ r s c i j, kept r → kept s → anchor r c i → anchor s c j → i = j) := by
  classical
  constructor
  · rintro ⟨orient, ok⟩ r s c i j hr hs hi hj
    exact (ok r c i hr hi).symm.trans (ok s c j hs hj)
  · intro agreement
    let orient : Component → Bool := fun c =>
      if ∃ r, kept r ∧ anchor r c true then true else false
    refine ⟨orient, ?_⟩
    intro r c label hr h
    cases label with
    | false =>
      have noTrue : ¬∃ s, kept s ∧ anchor s c true := by
        rintro ⟨s, hs, opposite⟩
        exact Bool.false_ne_true (agreement r s c false true hr hs h opposite)
      simp [orient, noTrue]
    | true =>
      have yes : ∃ s, kept s ∧ anchor s c true := ⟨r, hr, h⟩
      simp [orient, yes]

#print axioms compatible_anchors_iff

end MatchedPreferences
