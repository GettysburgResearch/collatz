import Samples

/-!
An explicit integral sampling scale. The numerical margins here use
blocks of length 64 h and 8 d + 1 positive samples. They are a convenient
specialization of the estimates in SAMPLES.md.
-/

namespace Horizon.Scale

theorem powers {h : ℕ} (hp : 0 < h) :
    2^(64*h) * 2^(32*h) ≤ (3 : ℕ)^(64*h) ∧
    3^(64*h) + 2^(10*h) ≤ (2 : ℕ)^(64*h) * 2^(40*h) := by
  have lo : (2 : ℕ)^(96*h) ≤ 3^(64*h) := by
    rw [pow_mul, pow_mul]
    exact Nat.pow_le_pow_left (by decide) _
  have hi : (3 : ℕ)^(64*h) ≤ 2^(102*h) := by
    rw [pow_mul, pow_mul]
    exact Nat.pow_le_pow_left (by decide) _
  constructor
  · rwa [← pow_add, show 64*h+32*h = 96*h by omega]
  · have a : (2 : ℕ)^(10*h) ≤ 2^(102*h) :=
      Nat.pow_le_pow_right (by decide) (by omega)
    have c : (2 : ℕ)^(102*h+1) ≤ 2^(64*h+40*h) :=
      Nat.pow_le_pow_right (by decide) (by omega)
    rw [pow_succ] at c
    rw [← pow_add]
    omega

def Moves (h d : ℕ) (y : ℕ → ℕ) : Prop :=
  ∀ i < 8*d, 3^(64*h) * y i ≤ 2^(64*h) * y (i+1) ∧
    2^(64*h) * y (i+1) ≤ 3^(64*h) * y i + 2^(10*h)

theorem growth {h d : ℕ} {y : ℕ → ℕ} (hp : 0 < h)
    (move : Moves h d y) (yp : 0 < y 0) {i : ℕ} (hi : i ≤ 8*d) :
    2^(32*h*i) ≤ y i ∧ y i ≤ y 0 * 2^(40*h*i) := by
  induction i with
  | zero => simp; omega
  | succ i ih =>
    obtain ⟨low, high⟩ := ih (by omega)
    obtain ⟨lo, up⟩ := move i (by omega)
    obtain ⟨pl, ph⟩ := powers hp
    have pos : 0 < 2^(64*h) := by positivity
    have y1 : 1 ≤ y i := le_trans (Nat.one_le_pow _ _ (by decide)) low
    constructor
    · apply Nat.le_of_mul_le_mul_left _ pos
      rw [Nat.mul_succ, pow_add, mul_comm (2^(32*h*i)), ← mul_assoc]
      exact le_trans (Nat.mul_le_mul pl low) lo
    · apply Nat.le_of_mul_le_mul_left _ pos
      calc
        2^(64*h) * y (i+1) ≤ 3^(64*h) * y i + 2^(10*h) := up
        _ ≤ (3^(64*h) + 2^(10*h)) * y i := by
          rw [add_mul]
          exact Nat.add_le_add_left (by simpa using Nat.mul_le_mul_left (2^(10*h)) y1) _
        _ ≤ 2^(64*h) * 2^(40*h) * (y 0 * 2^(40*h*i)) := Nat.mul_le_mul ph high
        _ = 2^(64*h) * (y 0 * 2^(40*h*(i+1))) := by
          rw [Nat.mul_succ, pow_add]
          ring

theorem impossible {d h : ℕ} {y : ℕ → ℕ} (hp : 0 < h)
    (d1 : 128 ≤ d) (d2 : d ≤ 2^h) (yp : 0 < y 0)
    (y0 : y 0 ≤ 2^(2*d*h)) (move : Moves h d y) : False := by
  let A := (3 : ℕ)^(64*h)
  let B := (2 : ℕ)^(64*h)
  let R := (2 : ℕ)^(48*h)
  let M := (2 : ℕ)^(10*h)
  let Y := (2 : ℕ)^(42*d*h)
  have dh : 128*h ≤ d*h := Nat.mul_le_mul_right h d1
  have err (i : ℕ) (hi : i+1 < 7*d+d) :
      |(B : ℤ) * y (i+1) - (A : ℤ) * y i| ≤ (M : ℤ) := by
    obtain ⟨lo, up⟩ := move i (by omega)
    have low : (A : ℤ) * y i ≤ (B : ℤ) * y (i+1) := by exact_mod_cast lo
    rw [abs_of_nonneg (sub_nonneg.mpr low), sub_le_iff_le_add, add_comm (M : ℤ)]
    exact_mod_cast up
  have early (i : ℕ) (hi : i < d) : |(y i : ℤ)| ≤ (Y : ℤ) := by
    have g := (growth hp move yp (show i ≤ 8*d by omega)).2
    rw [abs_of_nonneg (by positivity)]
    suffices y i ≤ Y by exact_mod_cast this
    apply le_trans g
    apply le_trans (Nat.mul_le_mul_right _ y0)
    rw [← pow_add]
    apply Nat.pow_le_pow_right (by decide)
    have := Nat.mul_le_mul_left (40*h) hi.le
    nlinarith
  have cop : IsCoprime (B : ℤ) (A : ℤ) := by
    unfold A B
    push_cast
    exact (show IsCoprime (2 : ℤ) 3 from ⟨-1,1,rfl⟩).pow
  have ba : B ≤ A := Nat.pow_le_pow_left (by decide) _
  have rb : R ≤ B := Nat.pow_le_pow_right (by decide) (by omega)
  have small : d * R * M < B := by
    apply lt_of_le_of_lt (Nat.mul_le_mul_right M (Nat.mul_le_mul_right R d2))
    unfold R M B
    rw [← pow_add, ← pow_add]
    exact Nat.pow_lt_pow_right (by decide) (by omega)
  have size : 2*d*R*Y+1 < R^d := by
    have aa : 2*d*R*Y ≤ 2^(1+h+48*h+42*d*h) := by
      rw [pow_add _ _ (42*d*h), pow_add _ _ (48*h), pow_add, pow_one]
      exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left 2 d2))
    have bb : (2 : ℕ)^(1+h+48*h+42*d*h+1) < R^d := by
      unfold R
      rw [← pow_mul]
      apply Nat.pow_lt_pow_right (by decide)
      nlinarith
    rw [pow_succ] at bb
    have := Nat.one_le_pow (1+h+48*h+42*d*h) 2 (by decide)
    omega
  have last := Samples.obstruction (y := fun i => (y i : ℤ)) (m := 7*d) cop ba
    err small rb size early
  rw [abs_of_nonneg (by positivity)] at last
  have bad : y (7*d) ≤ d^2 * R * M * A^d := by exact_mod_cast last
  have ah : A ≤ 2^(102*h) := by
    unfold A
    rw [pow_mul, pow_mul]
    exact Nat.pow_le_pow_left (by decide) _
  have large : d^2 * R * M * A^d < 2^(32*h*(7*d)) := by
    apply lt_of_le_of_lt (Nat.mul_le_mul (Nat.mul_le_mul_right M
      (Nat.mul_le_mul_right R (Nat.pow_le_pow_left d2 2))) (Nat.pow_le_pow_left ah d))
    unfold R M
    rw [← pow_mul, ← pow_mul, ← pow_add, ← pow_add, ← pow_add]
    apply Nat.pow_lt_pow_right (by decide)
    nlinarith
  exact (Nat.not_lt_of_le ((growth hp move yp (show 7*d ≤ 8*d by omega)).1.trans bad)) large

end Horizon.Scale
