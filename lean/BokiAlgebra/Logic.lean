module

namespace BokiAlgebra.Logic

theorem and_comm_imp (p q : Prop) : p ∧ q → q ∧ p := by
  intro h
  exact ⟨h.2, h.1⟩

theorem not_or_iff (p q : Prop) : ¬(p ∨ q) ↔ ¬p ∧ ¬q := by
  constructor
  · intro h
    exact ⟨fun hp => h (Or.inl hp), fun hq => h (Or.inr hq)⟩
  · intro h hpq
    cases hpq with
    | inl hp => exact h.1 hp
    | inr hq => exact h.2 hq

theorem not_exists_iff {α : Type} (P : α → Prop) :
    (¬ ∃ x, P x) ↔ ∀ x, ¬ P x := by
  constructor
  · intro h x hx
    exact h ⟨x, hx⟩
  · intro h hex
    cases hex with
    | intro x hx => exact h x hx

def Balanced {Entry : Type} (debit credit : Entry → Nat) : Prop :=
  ∀ e, debit e = credit e

theorem balanced_entry {Entry : Type} (debit credit : Entry → Nat)
    (h : Balanced debit credit) (e : Entry) : debit e = credit e :=
  h e

def AccountingEquation (assets liabilities equity : Int) : Prop :=
  assets = liabilities + equity

theorem beginning_balance_sheet : AccountingEquation 15000 10000 5000 := by
  unfold AccountingEquation
  decide

end BokiAlgebra.Logic
