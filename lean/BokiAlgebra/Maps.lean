module

namespace BokiAlgebra.Maps

open Function

def Bijective {α β : Type} (f : α → β) : Prop := Injective f ∧ Surjective f

theorem injective_id {α : Type} : Injective (id : α → α) := by
  intro a b h
  exact h

theorem bijective_id {α : Type} : Bijective (id : α → α) :=
  ⟨injective_id, fun b => ⟨b, rfl⟩⟩

theorem injective_comp {α β γ : Type} {g : β → γ} {f : α → β}
    (hg : Injective g) (hf : Injective f) : Injective (g ∘ f) :=
  hg.comp hf

def signed {α : Type} (debit credit : α → Int) : α → Int :=
  fun a => debit a - credit a

theorem signed_reverse {α : Type} (debit credit : α → Int) (a : α) :
    signed credit debit a = -(signed debit credit a) := by
  unfold signed
  omega

end BokiAlgebra.Maps
