module

namespace BokiAlgebra.Proofs

def Balances (debit credit : Int) : Prop := debit = credit

theorem balances_add (d₁ c₁ d₂ c₂ : Int)
    (h₁ : Balances d₁ c₁) (h₂ : Balances d₂ c₂) :
    Balances (d₁ + d₂) (c₁ + c₂) := by
  unfold Balances at *
  rw [h₁, h₂]

theorem not_balances_of_ne (debit credit : Int)
    (h : debit ≠ credit) : ¬ Balances debit credit :=
  h

theorem zero_or_pos (n : Nat) : n = 0 ∨ 0 < n := by
  cases n with
  | zero => exact Or.inl rfl
  | succ k => exact Or.inr (Nat.succ_pos k)

end BokiAlgebra.Proofs
