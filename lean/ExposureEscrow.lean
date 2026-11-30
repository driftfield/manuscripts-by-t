import Lean

namespace ExposureEscrow

structure Ledger where
  free : Nat
  reserved : Nat
  charged : Nat
  transit : Nat

def total (s : Ledger) := s.free + s.reserved + s.charged + s.transit

/-- Atomic aggregate effects of authorized moves in the two protocols. -/
inductive Move : Ledger → Ledger → Prop
  | reserve (f r c t x : Nat) : Move ⟨f+x,r,c,t⟩ ⟨f,r+x,c,t⟩
  | settle (f r c t paid refund : Nat) :
      Move ⟨f,r+paid+refund,c,t⟩ ⟨f+refund,r,c+paid,t⟩
  | send (f r c t x : Nat) : Move ⟨f+x,r,c,t⟩ ⟨f,r,c,t+x⟩
  | arrive (f r c t x : Nat) : Move ⟨f,r,c,t+x⟩ ⟨f+x,r,c,t⟩
  | unchanged (s : Ledger) : Move s s

inductive History : Ledger → Ledger → Prop
  | empty (s : Ledger) : History s s
  | extend {initial old new : Ledger} : History initial old → Move old new → History initial new

theorem conservation {initial current : Ledger} (steps : History initial current) :
    total current = total initial := by
  induction steps with
  | empty => rfl
  | extend _ move ih =>
    rw [← ih]
    cases move <;> simp [total] <;> omega

/-- The sink-side accounting precondition is explicit. -/
theorem physical_cap {initial current : Ledger} (steps : History initial current)
    (actual : Nat) (backed : actual ≤ current.reserved + current.charged) :
    actual ≤ total initial := by
  have h := conservation steps
  unfold total at h ⊢
  omega

#print axioms conservation
#print axioms physical_cap

end ExposureEscrow
