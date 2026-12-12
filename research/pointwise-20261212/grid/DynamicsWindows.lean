import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Record selection in DYNAMICS_WINDOWS.md.
A label h can be chosen adversarially near each date. We use an
entire block of dates with the same h, preserving both the dates
and their sums with h as distinct coordinates.
-/
namespace DynamicsWindows

def first (z : ℕ → ℕ) (R W j : ℕ)
    (gain : z 0 + R ≤ z R) (hj : 10*j*W ≤ R) : ℕ :=
  Nat.find (show ∃ i, i ≤ R ∧ z 0 + 10*j*W ≤ z i from ⟨R, by omega⟩)

theorem stepBound (z : ℕ → ℕ) (R : ℕ)
    (jump : ∀ i, i < R → z (i+1) ≤ z i + 6)
    (a b : ℕ) (hb : b ≤ R) (hab : a ≤ b) :
    z b ≤ z a + 6 * (b-a) := by
  induction b with
  | zero => simp_all
  | succ b ih =>
    by_cases he : a = b+1
    · rw [he]
      simp
    · have hm := ih (by omega) (by omega)
      have hs := jump b (by omega)
      omega

theorem cross (z : ℕ → ℕ) (R W j : ℕ)
    (jump : ∀ i, i < R → z (i+1) ≤ z i + 6)
    (gain : z 0 + R ≤ z R) (hj : 10*j*W ≤ R) :
    let a := first z R W j gain hj
    a ≤ R ∧ z 0 + 10*j*W ≤ z a ∧ z a ≤ z 0 + 10*j*W + 5 ∧
      ∀ i, i < a → z i < z 0 + 10*j*W := by
  let p := fun i => i ≤ R ∧ z 0 + 10*j*W ≤ z i
  have he : ∃ i, p i := ⟨R, by dsimp [p]; omega⟩
  let a := Nat.find he
  have ha : a ≤ R ∧ z 0 + 10*j*W ≤ z a := Nat.find_spec he
  have hl : ∀ i, i < a → z i < z 0 + 10*j*W := by
    intro i hi
    have h := Nat.find_min he hi
    dsimp [p] at h
    omega
  refine ⟨ha.1, ha.2, ?_, hl⟩
  change z a ≤ z 0 + 10*j*W + 5
  by_cases hz : a = 0
  · rw [hz]
    omega
  have hjump := jump (a-1) (by omega)
  have hlow := hl (a-1) (by omega)
  rw [show a-1+1 = a by omega] at hjump
  omega

theorem disjoint (z h : ℕ → ℕ) (R W j k : ℕ) (hw : 1 ≤ W)
    (jump : ∀ i, i < R → z (i+1) ≤ z i + 6)
    (near : ∀ i, i ≤ R → i + h i ≤ z i + W ∧ z i ≤ i + h i + W)
    (gain : z 0 + R ≤ z R)
    (hj : 10*j*W ≤ R) (hk : 10*k*W ≤ R) (hjk : j < k) :
    let a := first z R W j gain hj
    let b := first z R W k gain hk
    a + W ≤ b ∧ a + h a + W ≤ b + h b := by
  let a := first z R W j gain hj
  let b := first z R W k gain hk
  have ca := cross z R W j jump gain hj
  have cb := cross z R W k jump gain hk
  have hj' : 10*j*W + 10*W ≤ 10*k*W := by
    calc
      _ = 10*(j+1)*W := by ring
      _ ≤ _ := Nat.mul_le_mul_right W (Nat.mul_le_mul_left _ hjk)
  have ha : a ≤ R := ca.1
  have hb : b ≤ R := cb.1
  have au : z a ≤ z 0 + 10*j*W + 5 := ca.2.2.1
  have bl : z 0 + 10*k*W ≤ z b := cb.2.1
  have hab : a ≤ b := by
    by_contra hh
    have h' : z b < z 0 + 10*j*W := ca.2.2.2 b (by omega)
    omega
  have hg := stepBound z R jump a b hb hab
  have pa := near a ha
  have pb := near b hb
  change a + W ≤ b ∧ a + h a + W ≤ b + h b
  omega

theorem size (R W : ℕ) (hw : 1 ≤ W) :
    R ≤ 10 * ((R / (10*W) + 1) * W) := by
  have h : R < (10*W) * (R / (10*W) + 1) := Nat.lt_mul_div_succ R (show 0 < 10*W by omega)
  rw [show (10*W) * (R / (10*W) + 1) = 10 * ((R / (10*W) + 1) * W) by ring] at h
  omega

#print axioms cross
#print axioms disjoint
#print axioms size
end DynamicsWindows
