import Mathlib

private def teaAdj (u v : ℤ × ℤ × ℤ) : Prop :=
  (u.2.2 = v.2.2 ∧
    ((v.1 = u.1 + 1 ∧ v.2.1 = u.2.1) ∨
     (u.1 = v.1 + 1 ∧ u.2.1 = v.2.1) ∨
     (v.1 = u.1 ∧ v.2.1 = u.2.1 + 1) ∨
     (u.1 = v.1 ∧ u.2.1 = v.2.1 + 1) ∨
     (v.1 = u.1 + 1 ∧ u.2.1 = v.2.1 + 1) ∨
     (u.1 = v.1 + 1 ∧ v.2.1 = u.2.1 + 1))) ∨
  (v.2.2 = u.2.2 + 1 ∧
    ((v.1 = u.1 ∧ v.2.1 = u.2.1) ∨
     (u.2.2 % 4 = 0 ∧
       ((v.1 = u.1 + 1 ∧ v.2.1 = u.2.1) ∨
        (v.1 = u.1 ∧ v.2.1 = u.2.1 + 1))) ∨
     (u.2.2 % 4 = 2 ∧
       ((v.1 = u.1 - 1 ∧ v.2.1 = u.2.1) ∨
        (v.1 = u.1 ∧ v.2.1 = u.2.1 - 1))))) ∨
  (u.2.2 = v.2.2 + 1 ∧
    ((u.1 = v.1 ∧ u.2.1 = v.2.1) ∨
     (v.2.2 % 4 = 0 ∧
       ((u.1 = v.1 + 1 ∧ u.2.1 = v.2.1) ∨
        (u.1 = v.1 ∧ u.2.1 = v.2.1 + 1))) ∨
     (v.2.2 % 4 = 2 ∧
       ((u.1 = v.1 - 1 ∧ u.2.1 = v.2.1) ∨
        (u.1 = v.1 ∧ u.2.1 = v.2.1 - 1)))))

private theorem teaAdj_symm : Std.Symm teaAdj := ⟨by
    intro u v h
    rcases h with ⟨hk, h⟩ | h | h
    · left
      refine ⟨hk.symm, ?_⟩
      rcases h with h | h | h | h | h | h
      · exact Or.inr (Or.inl h)
      · exact Or.inl h
      · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)⟩

private theorem teaAdj_irrefl : Std.Irrefl teaAdj := ⟨by
    intro u h
    rcases h with ⟨_, h⟩ | h | h
    · rcases h with h | h | h | h | h | h <;> omega
    · omega
    · omega⟩

private def teaGraph : SimpleGraph (ℤ × ℤ × ℤ) where
  Adj := teaAdj
  symm := teaAdj_symm
  loopless := teaAdj_irrefl

private noncomputable def shell (n : ℕ) : ℕ :=
  Set.ncard {v | teaGraph.dist (0, 0, 0) v = n}

def wishpool_target_prop : Prop := ∀ n : ℕ, 0 < n →
  (n % 4 = 0 → 8 * shell n = 63 * n ^ 2 + 16) ∧
  (n % 4 = 1 → 8 * shell n = 63 * n ^ 2 + 17) ∧
  (n % 4 = 2 → 8 * shell n = 63 * n ^ 2 + 12) ∧
  (n % 4 = 3 → 8 * shell n = 63 * n ^ 2 + 17)
