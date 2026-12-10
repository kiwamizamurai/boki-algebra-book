module

namespace BokiAlgebra.Orders

def IsPartialOrder {α : Type} (le : α → α → Prop) : Prop :=
  (∀ a, le a a) ∧
  (∀ a b, le a b → le b a → a = b) ∧
  (∀ a b c, le a b → le b c → le a c)

def IsTotalOrder {α : Type} (le : α → α → Prop) : Prop :=
  IsPartialOrder le ∧ ∀ a b, le a b ∨ le b a

theorem int_le_partialOrder : IsPartialOrder (fun a b : Int => a ≤ b) :=
  ⟨Int.le_refl, fun _ _ => Int.le_antisymm, fun _ _ _ => Int.le_trans⟩

theorem int_le_totalOrder : IsTotalOrder (fun a b : Int => a ≤ b) :=
  ⟨int_le_partialOrder, Int.le_total⟩

theorem dvd_partialOrder : IsPartialOrder (fun a b : Nat => a ∣ b) :=
  ⟨Nat.dvd_refl, fun _ _ => Nat.dvd_antisymm, fun _ _ _ => Nat.dvd_trans⟩

theorem dvd_not_total : ¬ (2 ∣ 3) ∧ ¬ (3 ∣ 2) := by
  decide

end BokiAlgebra.Orders
