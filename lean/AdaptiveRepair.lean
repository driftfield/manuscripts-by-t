import Lean

namespace AdaptiveRepair

/-- Integer scenario weights represent normalized conditional masses
    after multiplication by their common denominator. -/
def score {O : Type} (branches : List (O × Nat)) (reward : O → Nat) :=
  (branches.map (fun (o,w) => w * reward o)).sum

theorem score_monotone {O : Type} (branches : List (O × Nat))
    (f g : O → Nat) (upper : ∀ o, f o ≤ g o) :
    score branches f ≤ score branches g := by
  induction branches with
  | nil => simp [score]
  | cons branch rest ih =>
    obtain ⟨o,w⟩ := branch
    have atBranch := Nat.mul_le_mul_left w (upper o)
    simpa only [score, List.map_cons, List.sum_cons] using Nat.add_le_add atBranch ih

/-- An optimal conditional branch can be selected independently after
    each observed duration. This is the Bellman aggregation step for a
    fixed admissible first job. -/
theorem attained_branch_max {O Policy : Type} (branches : List (O × Nat))
    (legal : O → Policy → Prop) (reward : O → Policy → Nat) (best : O → Nat)
    (branchOpt : ∀ o, ∃ p, legal o p ∧ reward o p = best o)
    (upper : ∀ o p, legal o p → reward o p ≤ best o) :
    (∃ select : O → Policy, (∀ o, legal o (select o)) ∧
      score branches (fun o => reward o (select o)) = score branches best) ∧
    (∀ select : O → Policy, (∀ o, legal o (select o)) →
      score branches (fun o => reward o (select o)) ≤ score branches best) := by
  let select o := Classical.choose (branchOpt o)
  have verifies o := Classical.choose_spec (branchOpt o)
  refine ⟨⟨select, fun o => (verifies o).1, ?_⟩, ?_⟩
  · have same : (fun o => reward o (select o)) = best := funext (fun o => (verifies o).2)
    rw [same]
  · intro choose admissible
    exact score_monotone branches _ _ (fun o => upper o (choose o) (admissible o))

#print axioms attained_branch_max

end AdaptiveRepair
