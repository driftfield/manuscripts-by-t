import Lean

namespace MinimumRevalidation

def Cuts {V : Type} (paths : (V → Prop) → Prop) (removed : V → Prop) : Prop :=
  ∀ path, paths path → ∃ v, removed v ∧ path v

/-- Paper §When the union is an exact recovery model.
    The path predicates contain only eligible vertices. -/
theorem union_cut_exact {V : Type} (single union : (V → Prop) → Prop)
    (included : ∀ P, single P → union P) :
    (∀ R, Cuts single R ↔ Cuts union R) ↔
      (∀ Q, union Q → ∃ P, single P ∧ ∀ v, P v → Q v) := by
  classical
  constructor
  · intro exactFor Q inUnion
    apply Classical.byContradiction
    intro noSubpath
    let R : V → Prop := fun v => ¬ Q v
    have all : Cuts single R := by
      intro P inSingle
      apply Classical.byContradiction
      intro missed
      apply noSubpath
      refine ⟨P, inSingle, ?_⟩
      intro v onPath
      apply Classical.byContradiction
      intro outside
      exact missed ⟨v, outside, onPath⟩
    obtain ⟨v, outside, inside⟩ := (exactFor R).mp all Q inUnion
    exact outside inside
  · intro compact R
    exact ⟨fun cut Q hQ => by
      obtain ⟨P, hP, subset⟩ := compact Q hQ
      obtain ⟨v, removed, onPath⟩ := cut P hP
      exact ⟨v, removed, subset v onPath⟩,
      fun cut P hP => cut P (included P hP)⟩

#print axioms union_cut_exact

end MinimumRevalidation
