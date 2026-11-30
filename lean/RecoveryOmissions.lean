import Lean

namespace RecoveryOmissions

def Opens {Label : Type} (required omitted : Label → Prop) : Prop :=
  ∀ i, required i → omitted i

/-- The size function can count distinct missing edges or distinct source labels.
    Monotonicity is the only property of the count needed for this equivalence. -/
theorem hidden_path_iff {Path Label : Type} (candidate : Path → Prop)
    (requires : Path → Label → Prop) (size : (Label → Prop) → Nat)
    (monotone : ∀ A B, Opens A B → size A ≤ size B) (budget : Nat) :
    (∃ omitted, size omitted ≤ budget ∧ ∃ p, candidate p ∧ Opens (requires p) omitted) ↔
      (∃ p, candidate p ∧ size (requires p) ≤ budget) := by
  constructor
  · rintro ⟨omitted, cost, p, valid, opens⟩
    exact ⟨p, valid, Nat.le_trans (monotone _ _ opens) cost⟩
  · rintro ⟨p, valid, cost⟩
    exact ⟨requires p, cost, p, valid, fun _ h => h⟩

#print axioms hidden_path_iff

end RecoveryOmissions
