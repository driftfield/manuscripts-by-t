import Lean

namespace PairedJointAudits

def hits {S B : Type} (detects : S → B → Bool) (bad : B) : List (S × Nat) → Nat
  | [] => 0
  | (sample, weight) :: rest => (if detects sample bad then weight else 0) + hits detects bad rest

def count {S B : Type} (detects : S → B → Bool) (sample : S) (adversaries : List B) : Nat :=
  (adversaries.filter (detects sample)).length

def weightedCounts {S B : Type} (detects : S → B → Bool) (family : List B)
    (mix : List (S × Nat)) : Nat :=
  (mix.map (fun sw => sw.2 * count detects sw.1 family)).sum

def mixWeight {S : Type} (mix : List (S × Nat)) : Nat := (mix.map Prod.snd).sum

private theorem split_count {S B : Type} (detects : S → B → Bool)
    (b : B) (rest : List B) (mix : List (S × Nat)) :
    weightedCounts detects (b :: rest) mix =
      hits detects b mix + weightedCounts detects rest mix := by
  induction mix with
  | nil => rfl
  | cons sw next ih =>
    obtain ⟨s,w⟩ := sw
    have head : w * count detects s (b :: rest) =
        (if detects s b then w else 0) + w * count detects s rest := by
      cases h : detects s b <;> simp [count, h, Nat.mul_add, Nat.add_comm]
    change w * count detects s (b :: rest) + weightedCounts detects (b :: rest) next =
      ((if detects s b then w else 0) + hits detects b next) +
        (w * count detects s rest + weightedCounts detects rest next)
    rw [ih, head]
    omega

theorem swap_sums {S B : Type} (detects : S → B → Bool)
    (adversaries : List B) (mix : List (S × Nat)) :
    (adversaries.map (fun b => hits detects b mix)).sum =
      weightedCounts detects adversaries mix := by
  induction adversaries with
  | nil =>
    induction mix with
    | nil => rfl
    | cons sw tail ih =>
      change 0 = sw.2 * count detects sw.1 [] + weightedCounts detects [] tail
      simp [count, ← ih]
  | cons b rest ih =>
    simp only [List.map_cons, List.sum_cons, ih, split_count]

private theorem sum_lower {B : Type} (family : List B) (f : B → Nat) (m : Nat)
    (low : ∀ b, b ∈ family → m ≤ f b) : family.length * m ≤ (family.map f).sum := by
  induction family with
  | nil => simp
  | cons b rest ih =>
    have head := low b (by simp)
    have tail := ih (fun c found => low c (List.mem_cons_of_mem _ found))
    simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.add_mul, Nat.one_mul]
    omega

private theorem constant_counts {S B : Type} (detects : S → B → Bool)
    (family : List B) (mix : List (S × Nat)) (m : Nat)
    (sameCount : ∀ s, count detects s family = m) :
    weightedCounts detects family mix = mixWeight mix * m := by
  induction mix with
  | nil => simp [weightedCounts, mixWeight]
  | cons sw next ih =>
    change sw.2 * count detects sw.1 family + weightedCounts detects family next =
      (sw.2 + mixWeight next) * m
    rw [sameCount, ih, Nat.add_mul]

/-- If each fixed sample hits the same number m of candidate failure sets,
    no weighted sample policy can exceed that uniform failure-set average. -/
theorem minimax_upper {S B : Type} (detects : S → B → Bool) (family : List B)
    (mix : List (S × Nat)) (m guarantee : Nat)
    (sameCount : ∀ s, count detects s family = m)
    (all : ∀ b, b ∈ family → guarantee ≤ hits detects b mix) :
    family.length * guarantee ≤ mixWeight mix * m := by
  have summed := sum_lower family (fun b => hits detects b mix) guarantee all
  rw [swap_sums, constant_counts detects family mix m sameCount] at summed
  exact summed

theorem uniform_hits {S B : Type} (detects : S → B → Bool) (samples : List S) (bad : B) :
    hits detects bad (samples.map (fun s => (s,1))) =
      (samples.filter (fun s => detects s bad)).length := by
  induction samples with
  | nil => rfl
  | cons s tail ih =>
    cases h : detects s bad <;> simp [hits, h, ih, Nat.add_comm]

#print axioms swap_sums
#print axioms minimax_upper
#print axioms uniform_hits

end PairedJointAudits
