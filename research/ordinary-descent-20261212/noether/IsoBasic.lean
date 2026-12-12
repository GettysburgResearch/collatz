import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
Affine residuals for the shortcut map. Intercepts are signed so that all
relative offsets are literal integers. Words are read low digit first.
-/

namespace Iso

structure Arm where
  g : ℕ
  b : ℤ
  deriving DecidableEq, Repr

def ok (A : Arm) : Prop := 0 < A.g → A.b % 3 ≠ 0

def raw (A : Arm) (e : Bool) : ℤ := A.b + 3^A.g * e.toNat

def par (A : Arm) (e : Bool) : ℕ := (raw A e % 2).toNat

def step (A : Arm) (e : Bool) : Arm :=
  ⟨A.g + par A e, (3^(par A e) * raw A e + (par A e : ℤ)) / 2⟩

abbrev Word := List Bool

def run (A : Arm) : Word → Arm
  | [] => A
  | e :: w => run (step A e) w

def off (A B : Arm) : ℤ := B.b - 3^(B.g - A.g) * A.b

@[simp] lemma run_nil (A : Arm) : run A [] = A := rfl

@[simp] lemma run_cons (A : Arm) (e : Bool) (w : Word) :
    run A (e :: w) = run (step A e) w := rfl

@[simp] lemma run_append (A : Arm) (u v : Word) :
    run A (u ++ v) = run (run A u) v := by
  induction u generalizing A with
  | nil => rfl
  | cons e u ih => exact ih _

lemma par_le (A : Arm) (e : Bool) : par A e ≤ 1 := by unfold par; omega

lemma par_cases (A : Arm) (e : Bool) : par A e = 0 ∨ par A e = 1 := by
  have := par_le A e
  omega

lemma par_raw (A : Arm) (e : Bool) : (par A e : ℤ) = raw A e % 2 := by
  unfold par
  omega

lemma odd3 (a : ℕ) : (3 : ℤ)^a % 2 = 1 := by
  induction a with
  | zero => rfl
  | succ a ih => rw [pow_succ]; omega

lemma par_mod (A : Arm) (e : Bool) : (par A e : ℤ) = (A.b + e.toNat)%2 := by
  rw [par_raw, raw, Int.add_emod, Int.mul_emod, odd3]
  simp [Int.add_emod]

lemma flip (A : Arm) (e : Bool) : par A e + par A (!e) = 1 := by
  have h₁ := par_mod A true
  have h₀ := par_mod A false
  simp only [Bool.toNat_true, Bool.toNat_false] at h₁ h₀
  cases e <;> simp only [Bool.not_false, Bool.not_true] <;> omega

lemma choose (A : Arm) (t : ℕ) (ht : t ≤ 1) : ∃ e, par A e = t := by
  have h := flip A false
  by_cases hx : par A false = t
  · exact ⟨false,hx⟩
  · exact ⟨!false,by omega⟩

lemma grade (A : Arm) (e : Bool) : (step A e).g = A.g + par A e := rfl

lemma step_b (A : Arm) (e : Bool) :
    2*(step A e).b = 3^(par A e) * raw A e + (par A e : ℤ) := by
  have h := par_raw A e
  unfold step
  simp only
  rcases par_cases A e with hp|hp <;> rw [hp] at h ⊢ <;> norm_num <;> omega

lemma run_grade (A : Arm) (w : Word) :
    A.g ≤ (run A w).g ∧ (run A w).g ≤ A.g + w.length := by
  induction w generalizing A with
  | nil => exact ⟨le_rfl,le_rfl⟩
  | cons e w ih =>
    have h := ih (step A e)
    have hp := par_le A e
    rw [grade] at h
    rw [run_cons, List.length_cons]
    omega

lemma step_ok {A : Arm} (hA : ok A) (e : Bool) : ok (step A e) := by
  intro h
  rw [grade] at h
  have hb := step_b A e
  rcases par_cases A e with hp|hp
  · rw [hp] at h hb
    have ha := hA (by omega)
    have hpos : 0 < A.g := by omega
    obtain ⟨k,hk⟩ := Nat.exists_eq_succ_of_ne_zero (show A.g ≠ 0 by omega)
    unfold raw at hb
    rw [hk, pow_succ, mul_right_comm (3^k : ℤ) 3] at hb
    norm_num at hb
    omega
  · rw [hp] at hb
    norm_num at hb
    omega

lemma run_ok {A : Arm} (hA : ok A) (w : Word) : ok (run A w) := by
  induction w generalizing A with
  | nil => exact hA
  | cons e _ ih => exact ih (step_ok hA e)

lemma off_ne {A B : Arm} (hb : ok B) (hle : A.g ≤ B.g) (hne : A ≠ B) :
    off A B ≠ 0 := by
  unfold off
  by_cases he : B.g = A.g
  · rw [he,Nat.sub_self,pow_zero,one_mul]
    intro h
    exact hne (by cases A; cases B; simp only [Arm.mk.injEq]; simp only at he h; omega)
  · have hm := hb (by omega)
    obtain ⟨k,hk⟩ := Nat.exists_eq_succ_of_ne_zero
      (show B.g - A.g ≠ 0 by omega)
    rw [hk, pow_succ, mul_right_comm (3^k : ℤ) 3]
    omega

lemma off_par (A B : Arm) (e : Bool) :
    off A B % 2 = ((par B e : ℤ) - (par A e : ℤ)) % 2 := by
  unfold off
  rw [Int.sub_emod, Int.mul_emod, odd3, one_mul, par_mod, par_mod]
  omega

lemma off_step {A B : Arm} (e : Bool) (h₀ : A.g ≤ B.g)
    (h₁ : (step A e).g ≤ (step B e).g) :
    2 * off (step A e) (step B e) =
    3^(par B e) * off A B + (par B e : ℤ) -
    3^((step B e).g - (step A e).g) * (par A e : ℤ) := by
  have hpow :
      (3:ℤ)^((step B e).g - (step A e).g) * 3^(par A e) =
      3^(par B e) * 3^(B.g - A.g) := by
    rw [← pow_add, ← pow_add]
    rw [grade,grade] at h₁ ⊢
    congr 1
    omega
  have hraw : raw B e - 3^(B.g - A.g) * raw A e = off A B := by
    unfold raw off
    rw [mul_add, ← mul_assoc ((3:ℤ)^(B.g-A.g)) (3^A.g), ← pow_add,
        Nat.sub_add_cancel h₀]
    ring
  rw [← hraw]
  unfold off
  rw [mul_sub, mul_left_comm (2:ℤ) _ (step A e).b, step_b, step_b,
      mul_add ((3:ℤ)^((step B e).g-(step A e).g)), ← mul_assoc, hpow]
  ring

/-- Link a formal arm to ordinary integer evaluation. -/
def value (A : Arm) (z : ℤ) : ℤ := 3^A.g*z + A.b

def shortcut (x : ℤ) : ℤ := if x%2 = 0 then x/2 else (3*x+1)/2

lemma step_value (A : Arm) (e : Bool) (z : ℤ) :
    value (step A e) z = shortcut (value A (2*z + e.toNat)) := by
  have hv : value A (2*z + e.toNat) = 2*(3^A.g*z) + raw A e := by
    unfold value raw
    ring
  have he := par_raw A e
  have hb := step_b A e
  rw [hv, value, grade, pow_add, shortcut]
  rcases par_cases A e with hp|hp <;> rw [hp] at he hb ⊢ <;> norm_num at he hb ⊢
  · rw [ite_eq_left (by omega)]
    omega
  · rw [ite_eq_right (by omega)]
    rw [mul_right_comm ((3:ℤ)^A.g) 3]
    omega

def bits : Word → ℤ
  | [] => 0
  | e :: w => (e.toNat : ℤ) + 2 * bits w

lemma bits_bound (w : Word) : 0 ≤ bits w ∧ bits w < 2^w.length := by
  induction w with
  | nil => norm_num [bits]
  | cons e w ih =>
    rw [bits, List.length_cons, pow_succ]
    cases e <;> simp only [Bool.toNat_true, Bool.toNat_false] <;> omega

lemma run_value (A : Arm) (w : Word) (z : ℤ) :
    value (run A w) z = shortcut^[w.length] (value A (2^w.length*z + bits w)) := by
  induction w generalizing A with
  | nil => simp [bits]
  | cons e w ih =>
    rw [run_cons, ih, step_value, List.length_cons, bits, Function.iterate_succ_apply,
      pow_succ]
    ring_nf

end Iso
