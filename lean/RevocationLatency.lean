import Lean

namespace RevocationLatency

/-- Projection of one time interval through an elapsed-time interval
    and an authenticated observation, on a common integer clock scale. -/
theorem propagate_intersect_iff (L U gMin gMax a b t : Int)
    (interval : L ≤ U) (elapsed : gMin ≤ gMax) :
    (∃ prior δ : Int, L ≤ prior ∧ prior ≤ U ∧ gMin ≤ δ ∧ δ ≤ gMax ∧
      t = prior + δ ∧ a ≤ t ∧ t ≤ b) ↔
    max (L+gMin) a ≤ t ∧ t ≤ min (U+gMax) b := by
  constructor
  · rintro ⟨prior, δ, hp, hp', hd, hd', sum, ha, hb⟩
    omega
  · intro feasible
    obtain ⟨lower, upper⟩ := feasible
    let prior := max L (t-gMax)
    exact ⟨prior, t-prior, by dsimp [prior]; omega, by dsimp [prior]; omega,
      by dsimp [prior]; omega, by dsimp [prior]; omega, by omega, by omega, by omega⟩

theorem latest_commit_iff (L U D e : Int) (interval : L ≤ U) (duration : 0 ≤ D) :
    (∀ t δ : Int, L ≤ t → t ≤ U → 0 ≤ δ → δ ≤ D → t+δ < e) ↔ U+D < e := by
  constructor
  · intro safe
    exact safe U D interval (Int.le_refl _) duration (Int.le_refl _)
  · intro safe t δ _ upper _ delay
    omega

#print axioms propagate_intersect_iff
#print axioms latest_commit_iff

end RevocationLatency
