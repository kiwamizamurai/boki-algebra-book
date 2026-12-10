module

import all BokiAlgebra.Logic

namespace BokiAlgebra.Sets

def Set (α : Type) : Type := α → Prop

def Mem {α : Type} (a : α) (s : Set α) : Prop := s a

def Subset {α : Type} (s t : Set α) : Prop := ∀ a, Mem a s → Mem a t

def Inter {α : Type} (s t : Set α) : Set α := fun a => Mem a s ∧ Mem a t

def Union {α : Type} (s t : Set α) : Set α := fun a => Mem a s ∨ Mem a t

def Compl {α : Type} (s : Set α) : Set α := fun a => ¬ Mem a s

theorem inter_subset_left {α : Type} (s t : Set α) : Subset (Inter s t) s :=
  fun _ h => h.1

theorem subset_union_left {α : Type} (s t : Set α) : Subset s (Union s t) :=
  fun _ h => Or.inl h

theorem compl_union {α : Type} (s t : Set α) (a : α) :
    Mem a (Compl (Union s t)) ↔ Mem a (Inter (Compl s) (Compl t)) :=
  BokiAlgebra.Logic.not_or_iff (Mem a s) (Mem a t)

def touched {α : Type} (debit credit : α → Nat) : Set α :=
  fun a => debit a ≠ 0 ∨ credit a ≠ 0

theorem untouched_mem_compl {α : Type} (debit credit : α → Nat) (a : α)
    (hd : debit a = 0) (hc : credit a = 0) :
    Mem a (Compl (touched debit credit)) := by
  intro h
  cases h with
  | inl hne => exact hne hd
  | inr hne => exact hne hc

end BokiAlgebra.Sets
