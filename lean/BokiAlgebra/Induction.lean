module

namespace BokiAlgebra.Induction

def totalDebit : List (Nat × Nat) → Nat
  | [] => 0
  | e :: es => e.1 + totalDebit es

def totalCredit : List (Nat × Nat) → Nat
  | [] => 0
  | e :: es => e.2 + totalCredit es

def AllBalanced : List (Nat × Nat) → Prop
  | [] => True
  | e :: es => e.1 = e.2 ∧ AllBalanced es

theorem trialBalance_balanced (es : List (Nat × Nat)) (h : AllBalanced es) :
    totalDebit es = totalCredit es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp only [AllBalanced] at h
    simp only [totalDebit, totalCredit, h.1, ih h.2]

end BokiAlgebra.Induction
