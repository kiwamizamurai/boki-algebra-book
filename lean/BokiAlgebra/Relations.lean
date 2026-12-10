module

namespace BokiAlgebra.Relations

def SameBalance (p q : Nat × Nat) : Prop := p.1 + q.2 = p.2 + q.1

theorem sameBalance_refl (p : Nat × Nat) : SameBalance p p := by
  simp only [SameBalance]; omega

theorem sameBalance_symm {p q : Nat × Nat} (h : SameBalance p q) : SameBalance q p := by
  simp only [SameBalance] at *; omega

theorem sameBalance_trans {p q r : Nat × Nat}
    (h₁ : SameBalance p q) (h₂ : SameBalance q r) : SameBalance p r := by
  simp only [SameBalance] at *; omega

theorem sameBalance_equiv : Equivalence SameBalance :=
  ⟨sameBalance_refl, sameBalance_symm, sameBalance_trans⟩

end BokiAlgebra.Relations
