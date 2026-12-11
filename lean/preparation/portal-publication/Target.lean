import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ), k ≤ n →
    let S := Submodule (ZMod 2) (Fin n → ZMod 2)
    let d : S → S → ℤ := fun X Y =>
      (Module.finrank (ZMod 2) X : ℤ) +
        (Module.finrank (ZMod 2) Y : ℤ) -
        2 * (Module.finrank (ZMod 2) ↥(X ⊓ Y) : ℤ)
    ∀ (C : Set S) (hzero : (⊥ : S) ∈ C), (⊤ : S) ∈ C →
      let zero : C := ⟨⊥, hzero⟩
      ∀ add : C → C → C,
        (∀ X Y Z : C, add (add X Y) Z = add X (add Y Z)) →
        (∀ X Y : C, add X Y = add Y X) →
        (∀ X : C, add zero X = X ∧ add X zero = X) →
        (∀ X : C, add X X = zero) →
        (∀ X Y Z : C, d (add X Y).val (add X Z).val = d Y.val Z.val) →
        Set.ncard {X : S | X ∈ C ∧ Module.finrank (ZMod 2) X = k} ≤ Nat.choose n k
