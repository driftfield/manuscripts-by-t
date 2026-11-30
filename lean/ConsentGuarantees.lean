import Lean

namespace ConsentGuarantees

structure Model (S A O : Type) where
  allowed : S → A → Prop
  next : S → A → S → Prop
  view : S → O
  terminal : S → Prop

def safe {S A O : Type} (m : Model S A O) (belief : S → Prop) (a : A) :=
  ∀ x, belief x → m.allowed x a

def posterior {S A O : Type} (m : Model S A O) (belief : S → Prop) (a : A) (o : O) :=
  fun y => (∃ x, belief x ∧ m.next x a y) ∧ m.view y = o

def handoff {S A O : Type} (m : Model S A O) (belief : S → Prop) :=
  ∀ x, belief x → m.terminal x

def viable {S A O : Type} (m : Model S A O) : Nat → (S → Prop) → Prop
  | 0, belief => handoff m belief
  | n+1, belief => handoff m belief ∨
      ∃ a, safe m belief a ∧ ∀ o, viable m n (posterior m belief a o)

inductive Plan (A O : Type) where
  | stop : Plan A O
  | act : A → (O → Plan A O) → Plan A O

def executes {S A O : Type} (m : Model S A O) :
    Nat → (S → Prop) → Plan A O → Prop
  | _, belief, .stop => handoff m belief
  | 0, _, .act _ _ => False
  | n+1, belief, .act a rest =>
      safe m belief a ∧ ∀ o, executes m n (posterior m belief a o) (rest o)

theorem deadline_plan_iff {S A O : Type} (m : Model S A O) (n : Nat) (belief : S → Prop) :
    (∃ plan, executes m n belief plan) ↔ viable m n belief := by
  induction n generalizing belief with
  | zero =>
    constructor
    · rintro ⟨plan, good⟩
      cases plan with
      | stop => exact good
      | act a rest => exact False.elim good
    · intro terminal
      exact ⟨.stop, terminal⟩
  | succ n ih =>
    constructor
    · rintro ⟨plan, good⟩
      cases plan with
      | stop => exact Or.inl good
      | act a rest =>
        obtain ⟨allowed, continuation⟩ := good
        exact Or.inr ⟨a, allowed, fun o => (ih _).mp ⟨rest o, continuation o⟩⟩
    · rintro (terminal | ⟨a, allowed, continuation⟩)
      · exact ⟨.stop, terminal⟩
      · let witness o := (ih (posterior m belief a o)).mpr (continuation o)
        exact ⟨.act a (fun o => Classical.choose (witness o)),
          allowed, fun o => Classical.choose_spec (witness o)⟩

#print axioms deadline_plan_iff

end ConsentGuarantees
