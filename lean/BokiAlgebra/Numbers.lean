module

import all BokiAlgebra.Relations

namespace BokiAlgebra.Numbers

open BokiAlgebra.Relations

def addPair (p q : Nat × Nat) : Nat × Nat := (p.1 + q.1, p.2 + q.2)

def negPair (p : Nat × Nat) : Nat × Nat := (p.2, p.1)

def balance (p : Nat × Nat) : Int := (p.1 : Int) - (p.2 : Int)

theorem addPair_congr {p p' q q' : Nat × Nat}
    (hp : SameBalance p p') (hq : SameBalance q q') :
    SameBalance (addPair p q) (addPair p' q') := by
  simp only [SameBalance, addPair] at *; omega

theorem addPair_negPair (p : Nat × Nat) :
    SameBalance (addPair p (negPair p)) (0, 0) := by
  simp only [SameBalance, addPair, negPair]; omega

theorem balance_addPair (p q : Nat × Nat) :
    balance (addPair p q) = balance p + balance q := by
  simp only [balance, addPair]; omega

theorem sameBalance_iff_balance (p q : Nat × Nat) :
    SameBalance p q ↔ balance p = balance q := by
  simp only [SameBalance, balance]; omega

end BokiAlgebra.Numbers
