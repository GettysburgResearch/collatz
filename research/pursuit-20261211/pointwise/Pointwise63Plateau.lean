import Std

/-!
Positive integer shifts of the real and ternary diagonal.
The residue tested is the binary remainder of an affine offset,
plus a translated high part. The bit test reads the parity of the
high part after subtracting that translation.
-/
namespace Pointwise63.Plateau

def test (m d a B : Nat) : Prop :=
  a < B / 2^m ∧ (B / 2^m - a) % 2 = 1 ∧
  3^d ∣ B % 2^m + 2^m * a

instance (m d a B : Nat) : Decidable (test m d a B) := by
  unfold test
  infer_instance

theorem translated (m d a B : Nat) :
    test m d a B ↔
    ∃ y : Nat, 0 < y ∧ y % 2 = 1 ∧
      B / 2^m = y+a ∧ B % 3^d = (2^m * y) % 3^d := by
  constructor
  · rintro ⟨ha,hbit,hdiv⟩
    let y := B / 2^m - a
    have hy : B / 2^m = y+a := by unfold y; omega
    have e : B = (B % 2^m + 2^m * a) + 2^m*y := by
      have := Nat.mod_add_div B (2^m)
      rw [hy,Nat.mul_add] at this
      omega
    refine ⟨y,by omega,hbit,hy,?_⟩
    calc
      B % 3^d = ((B % 2^m + 2^m * a) + 2^m*y) % 3^d :=
        congrArg (fun t => t % 3^d) e
      _ = _ := by rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd hdiv, Nat.zero_add, Nat.mod_mod]
  · rintro ⟨y,hy,hbit,he,hmod⟩
    have e : B % 2^m + 2^m * a = B - 2^m*y := by
      have := Nat.mod_add_div B (2^m)
      rw [he,Nat.mul_add] at this
      omega
    refine ⟨by omega,by omega,?_⟩
    rw [e]
    have t : B - 2^m*y = 3^d * (B / 3^d - (2^m*y) / 3^d) := by
      rw [Nat.mul_sub]
      have p := Nat.mod_add_div B (3^d)
      have q := Nat.mod_add_div (2^m*y) (3^d)
      omega
    exact ⟨_,t⟩

theorem zero (m d B : Nat) :
    test m d 0 B ↔ B / 2^m % 2 = 1 ∧ 3^d ∣ B % 2^m := by
  simp only [test,Nat.sub_zero,Nat.mul_zero,Nat.add_zero]
  constructor
  · exact And.right
  · intro h
    refine ⟨Nat.pos_of_ne_zero ?_,h⟩
    intro e
    simp [e] at h

theorem advance {k q x y B Y : Nat}
    (small : x ≤ Y)
    (edge : 2^k*y = 3^q*x + B)
    (low : 4*3^q ≤ 2^k)
    (carry : 4*B ≤ 2^k*Y) :
    2*y ≤ Y := by
  have a : 4*(3^q*x) ≤ 2^k*Y := by
    rw [← Nat.mul_assoc]
    exact Nat.mul_le_mul low small
  have c : 4*(2^k*y) ≤ 2*(2^k*Y) := by omega
  have d : 2^k*(2*y) ≤ 2^k*Y := by
    rw [Nat.mul_left_comm]
    omega
  exact Nat.le_of_mul_le_mul_left d (by exact Nat.pow_pos (by decide))

end Pointwise63.Plateau

#print axioms Pointwise63.Plateau.translated
#print axioms Pointwise63.Plateau.zero
#print axioms Pointwise63.Plateau.advance
