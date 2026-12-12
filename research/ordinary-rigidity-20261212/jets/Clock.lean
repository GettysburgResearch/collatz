import Wrap
namespace Wrap

/-- First-order binomial expansion with an integral remainder. -/
theorem expansion (p q u : Int) (hq : p ∣ q) (h : Nat) :
    ∃ r : Int, (1 + q*u)^h = 1 + q * ((h:Int)*u + p*r) := by
  obtain ⟨w,hw⟩ := hq
  induction h with
  | zero => exact ⟨0, by simp⟩
  | succ h ih =>
    obtain ⟨r,hr⟩ := ih
    refine ⟨r + w*u*((h:Int)*u+p*r), ?_⟩
    rw [Int.pow_succ,hr,hw,Int.natCast_succ]
    grind

theorem eight (k : Nat) :
    ∃ u : Int, (9:Int)^(2^k) = 1+2^(k+3)*u ∧ u%2 = 1 := by
  induction k with
  | zero => exact ⟨1, by decide⟩
  | succ k ih =>
    obtain ⟨u,e,od⟩ := ih
    refine ⟨u+4*2^k*u^2, ?_, ?_⟩
    · rw [Nat.pow_succ, Int.pow_mul, e, Int.pow_add,
        show k+1+3 = k+4 by omega, Int.pow_add]
      grind
    · rw [Int.mul_assoc]; omega

theorem three (k : Nat) :
    ∃ u : Int, (4:Int)^(3^k) = 1+3^(k+1)*u ∧ u%3 = 1 := by
  induction k with
  | zero => exact ⟨1, by decide⟩
  | succ k ih =>
    obtain ⟨u,e,od⟩ := ih
    refine ⟨u + 3*(3^k*u^2 + (3^k)^2*u^3), ?_, ?_⟩
    · rw [Nat.pow_succ, Int.pow_mul, e, Int.pow_add,
        show k+1+1 = k+2 by omega, Int.pow_add]
      grind
    · omega

theorem even_of_four {v x : Int} (hv : ¬4 ∣ v) (h : 4 ∣ x*v) : 2 ∣ x := by
  have hh := Int.emod_eq_zero_of_dvd h
  rw [Int.mul_emod] at hh
  have hx : x%4=0 ∨ x%4=1 ∨ x%4=2 ∨ x%4=3 := by omega
  rcases hx with hx|hx|hx|hx <;> rw [hx] at hh <;> omega

theorem triple_of_nine {v x : Int} (hv : ¬9 ∣ v) (h : 9 ∣ x*v) : 3 ∣ x := by
  have hh := Int.emod_eq_zero_of_dvd h
  rw [Int.mul_emod] at hh
  have hx : x%9=0 ∨ x%9=1 ∨ x%9=2 ∨ x%9=3 ∨ x%9=4 ∨ x%9=5 ∨ x%9=6 ∨ x%9=7 ∨ x%9=8 := by omega
  rcases hx with hx|hx|hx|hx|hx|hx|hx|hx|hx <;> rw [hx] at hh <;> omega

theorem ord_two (k h : Nat) {v : Int} (hv : ¬4 ∣ v)
    (hd : (2:Int)^(k+4) ∣ (9^h-1)*v) : 2^k ∣ h := by
  induction k with
  | zero => simp
  | succ k ih =>
    have small : (2:Int)^(k+4) ∣ (9^h-1)*v := by
      rw [show k+1+4=k+4+1 by omega, Int.pow_succ] at hd
      exact Int.dvd_trans (Int.dvd_mul_right ..) hd
    obtain ⟨t,ht⟩ := ih small
    obtain ⟨u,e,hu⟩ := eight k
    have hq : (2:Int) ∣ 2^(k+3) := by
      rw [show k+3=k+2+1 by omega, Int.pow_succ]
      exact Int.dvd_mul_left _ _
    obtain ⟨r,hr⟩ := expansion _ _ u hq t
    rw [ht,Int.pow_mul,e,hr,(show ∀ x : Int, 1+x-1=x by intro; omega),Int.mul_assoc,
        show k+1+4=k+3+2 by omega, Int.pow_add 2 (k+3)] at hd
    have dv := even_of_four hv (x:=(t:Int)*u+2*r)
      ((Int.mul_dvd_mul_iff_left (Int.pow_ne_zero (by decide : (2:Int) ≠ 0))).mp hd)
    have w : ((t:Int)*u)%2=0 := by omega
    rw [Int.mul_emod, hu, Int.mul_one] at w
    rw [ht,Nat.pow_succ]
    apply Nat.mul_dvd_mul_left
    omega

theorem ord_three (k h : Nat) {v : Int} (hv : ¬9 ∣ v)
    (hd : (3:Int)^(k+2) ∣ (4^h-1)*v) : 3^k ∣ h := by
  induction k with
  | zero => simp
  | succ k ih =>
    have small : (3:Int)^(k+2) ∣ (4^h-1)*v := by
      rw [show k+1+2=k+2+1 by omega, Int.pow_succ] at hd
      exact Int.dvd_trans (Int.dvd_mul_right ..) hd
    obtain ⟨t,ht⟩ := ih small
    obtain ⟨u,e,hu⟩ := three k
    have hq : (3:Int) ∣ 3^(k+1) := by
      rw [Int.pow_succ]
      exact Int.dvd_mul_left _ _
    obtain ⟨r,hr⟩ := expansion _ _ u hq t
    rw [ht,Int.pow_mul,e,hr,(show ∀ x : Int, 1+x-1=x by intro; omega),Int.mul_assoc,
        Int.pow_add 3 (k+1)] at hd
    have dv := triple_of_nine hv (x:=(t:Int)*u+3*r)
      ((Int.mul_dvd_mul_iff_left (Int.pow_ne_zero (by decide : (3:Int) ≠ 0))).mp hd)
    have w : ((t:Int)*u)%3=0 := by omega
    rw [Int.mul_emod, hu, Int.mul_one] at w
    rw [ht,Nat.pow_succ]
    apply Nat.mul_dvd_mul_left
    omega

/-- Two possible values of the prefix count, followed by the same
    labels and same wraps, coincide modulo a large power of two. -/
theorem binary_buffer {d v y y' : Int} {l : List Letter} {a b k : Nat}
    (hv : ¬4 ∣ v) (ha : Trace d l (3^a*v) y) (hb : Trace d l (3^b*v) y')
    (len : k+4 ≤ 2*T l) (ab : b ≤ a) : 2^k ∣ a-b := by
  obtain ⟨m,hm⟩ := Nat.exists_eq_add_of_le ab
  rw [hm] at ha ⊢
  rw [Nat.add_sub_cancel_left]
  have h := forward ha hb
  rw [Int.pow_add, show (3:Int)^b * 3^m * v - 3^b*v = 3^b*((3^m-1)*v) by grind] at h
  have cp : (4^T l).Coprime (3^b) :=
    ((show Nat.Coprime 4 3 from by decide).pow_left _).pow_right _
  have h' : (4:Int)^T l ∣ (3^m-1)*v := by
    have g := remove_factor (p:=4^T l) (b:=3^b) (a:=(3^m-1)*v)
      (by rw [Int.natAbs_pow]; exact cp)
    simpa using g (by simpa using h)
  have p : (2:Int)^(k+4) ∣ 4^T l := by
    have e : (4:Int)^T l = 2^(2*T l) := by rw [Int.pow_mul]; rfl
    obtain ⟨j,hj⟩ := Nat.exists_eq_add_of_le len
    rw [e,hj,Int.pow_add 2 (k+4)]
    exact Int.dvd_mul_right _ _
  apply ord_two k m hv
  rw [show (9:Int)^m = (3^m)^2 by rw [← Int.pow_mul, Nat.mul_comm, Int.pow_mul]; rfl,
      show ((3:Int)^m)^2-1 = (3^m+1)*(3^m-1) by grind, Int.mul_assoc]
  exact Int.dvd_mul_of_dvd_right (Int.dvd_trans p h')

/-- Two possible reverse exit times with a fixed remaining ternary
    exponent (absorbed in v) coincide modulo a large power of three. -/
theorem ternary_buffer {d v y y' : Int} {l : List Letter} {a b k : Nat}
    (hv : ¬9 ∣ v) (ha : Trace d l y (4^a*v)) (hb : Trace d l y' (4^b*v))
    (len : k+2 ≤ Q l) (ab : b ≤ a) : 3^k ∣ a-b := by
  obtain ⟨m,hm⟩ := Nat.exists_eq_add_of_le ab
  rw [hm] at ha ⊢
  rw [Nat.add_sub_cancel_left]
  have h := backward ha hb
  rw [Int.pow_add, show (4:Int)^b * 4^m * v - 4^b*v = 4^b*((4^m-1)*v) by grind] at h
  have cp : (3^Q l).Coprime (4^b) :=
    ((show Nat.Coprime 3 4 from by decide).pow_left _).pow_right _
  have h' : (3:Int)^Q l ∣ (4^m-1)*v := by
    have g := remove_factor (p:=3^Q l) (b:=4^b) (a:=(4^m-1)*v)
      (by rw [Int.natAbs_pow]; exact cp)
    simpa using g (by simpa using h)
  obtain ⟨j,hj⟩ := Nat.exists_eq_add_of_le len
  rw [hj,Int.pow_add] at h'
  exact ord_three k m hv (Int.dvd_trans (Int.dvd_mul_right ..) h')

#print axioms binary_buffer
#print axioms ternary_buffer
end Wrap
