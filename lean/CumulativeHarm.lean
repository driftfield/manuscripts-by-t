import Lean

namespace CumulativeHarm

inductive Walk {V : Type} (cost : V → V → Int) : V → V → Int → Prop
  | stay (v : V) : Walk cost v v 0
  | extend {a b c : V} {weight : Int} :
      Walk cost a b weight → Walk cost a c (weight + cost b c)

/-- The checkpoint inequalities imply every path inequality, including
    the impossibility of consistent values around a negative closed walk. -/
theorem path_bound {V : Type} (cost : V → V → Int) (harm : V → Int)
    (consistent : ∀ a b, harm b ≤ harm a + cost a b)
    {a b : V} {weight : Int} (walk : Walk cost a b weight) :
    harm b - harm a ≤ weight := by
  induction walk with
  | stay => omega
  | @extend b c weight _ ih => have h := consistent b c; omega

theorem negative_cycle_refutes {V : Type} (cost : V → V → Int)
    {v : V} {weight : Int} (cycle : Walk cost v v weight) (negative : weight < 0) :
    ¬ ∃ harm : V → Int, ∀ a b, harm b ≤ harm a + cost a b := by
  rintro ⟨harm, consistent⟩
  have limit := path_bound cost harm consistent cycle
  omega

theorem two_path_bounds {V : Type} (cost : V → V → Int) (harm : V → Int)
    (consistent : ∀ a b, harm b ≤ harm a + cost a b)
    {a b : V} {p q : Int} (forward : Walk cost a b p) (backward : Walk cost b a q) :
    -q ≤ harm b-harm a ∧ harm b-harm a ≤ p := by
  have f := path_bound cost harm consistent forward
  have r := path_bound cost harm consistent backward
  omega

#print axioms path_bound
#print axioms negative_cycle_refutes
#print axioms two_path_bounds

end CumulativeHarm
