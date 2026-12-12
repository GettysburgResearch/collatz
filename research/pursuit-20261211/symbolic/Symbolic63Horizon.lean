import Decode

/-!
Finite arithmetic used in Symbolic63Horizon.md and Symbolic63Transfer.md.
External renewal estimates and asymptotic Diophantine bounds remain written.
-/
namespace Symbolic63.Horizon
open Decode Fiber

def Positive (u : List Nat) : Prop := ∀ a ∈ u, 0 < a

theorem num_append (u v : List Nat) :
    num (u ++ v) = 2^v.sum * num u + 3^u.length * num v := by
  induction u with
  | nil => simp [num]
  | cons a u ih =>
    rw [List.cons_append,num,ih,List.sum_append,num,List.length_cons,
      Nat.pow_add,Nat.pow_succ]
    grind

/-- Leaving out the middle contribution, with all denominators cleared. -/
theorem middle (u v w : List Nat) :
    num ((u ++ v) ++ w) =
      (2^(v.sum+w.sum) * num u + 3^(u.length+v.length) * num w) +
        2^w.sum * 3^u.length * num v := by
  rw [num_append,num_append,List.length_append,Nat.pow_add 2]
  grind

private theorem two_lt {a : Nat} (h : 0 < a) : 2 ≤ 2^a :=
  Nat.pow_le_pow_right (n:=2) (i:=1) (by decide) h

private theorem odd_three (m : Nat) : 3^m % 2 = 1 := by
  induction m with
  | zero => decide
  | succ m ih => rw [Nat.pow_succ]; omega

private theorem odd_last {a : Nat} (ha : 0 < a) (u : List Nat) :
    num (u ++ [a]) % 2 = 1 := by
  have h := odd_three u.length
  obtain ⟨k,hk⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt ha)
  rw [num_append]
  simp only [List.sum_cons,List.sum_nil,Nat.add_zero,num,Nat.pow_zero,Nat.mul_zero,
    Nat.mul_one]
  rw [hk,Nat.pow_succ,Nat.mul_right_comm]
  omega

private theorem reverse_odd {u : List Nat} (hp : Positive u) (hu : u ≠ []) :
    num u.reverse % 2 = 1 := by
  cases u with
  | nil => contradiction
  | cons a u => rw [List.reverse_cons]; exact odd_last (hp a (by simp)) _

private theorem odd_coprime {x : Nat} (h : x%2=1) : Nat.Coprime 2 x := by
  rw [Nat.coprime_iff_gcd_eq_one,Nat.gcd_rec,h]
  decide

private theorem split_power {a b x y : Nat} (hx : x%2=1) (hy : y%2=1)
    (he : 2^a*x=2^b*y) : a=b := by
  have h₁ : 2^a ∣ 2^b :=
    ((odd_coprime hy).pow_left a).dvd_of_dvd_mul_right
      (by rw [← he]; exact Nat.dvd_mul_right ..)
  have h₂ : 2^b ∣ 2^a :=
    ((odd_coprime hx).pow_left b).dvd_of_dvd_mul_right
      (by rw [he]; exact Nat.dvd_mul_right ..)
  exact Nat.le_antisymm
    ((Nat.pow_dvd_pow_iff_le_right (by decide : 1<2)).mp h₁)
    ((Nat.pow_dvd_pow_iff_le_right (by decide : 1<2)).mp h₂)

private theorem inj_rev {u v : List Nat} (hu : Positive u) (hv : Positive v)
    (hl : u.length=v.length) (hs : u.sum=v.sum)
    (hc : num u.reverse = num v.reverse) : u=v := by
  induction u generalizing v with
  | nil => symm; exact List.eq_nil_of_length_eq_zero hl.symm
  | cons a u ih =>
    cases v with
    | nil => simp at hl
    | cons b v =>
      simp only [List.length_cons,Nat.succ.injEq] at hl
      simp only [List.sum_cons] at hs
      by_cases hn : u = []
      · have hm := List.eq_nil_of_length_eq_zero (hl.symm.trans (by simp [hn]))
        simp [hn,hm] at hs ⊢
        exact hs
      have hm : v ≠ [] := by
        intro eq
        exact hn (List.eq_nil_of_length_eq_zero (hl.trans (by simp [eq])))
      have hpu : Positive u := fun i hi => hu i (by simp [hi])
      have hpv : Positive v := fun i hi => hv i (by simp [hi])
      rw [List.reverse_cons,List.reverse_cons,num_append,num_append,
        List.length_reverse,List.length_reverse,hl] at hc
      simp only [List.sum_cons,List.sum_nil,Nat.add_zero,num,Nat.pow_zero,
        Nat.mul_zero,Nat.mul_one,Nat.add_right_cancel_iff] at hc
      have hab := split_power (reverse_odd hpu hn) (reverse_odd hpv hm) hc
      subst b
      have huv := ih hpu hpv hl (by omega)
        (Nat.eq_of_mul_eq_mul_left (Nat.pow_pos (by decide)) hc)
      rw [huv]

/-- A fixed length and sum give an injective code before modular reduction. -/
theorem num_injective {u v : List Nat} (hu : Positive u) (hv : Positive v)
    (hl : u.length=v.length) (hs : u.sum=v.sum) (hc : num u=num v) : u=v := by
  have hu' : Positive u.reverse := fun i hi => hu i (List.mem_reverse.mp hi)
  have hv' : Positive v.reverse := fun i hi => hv i (List.mem_reverse.mp hi)
  apply List.reverse_inj.mp
  exact inj_rev hu' hv' (by simpa using hl) (by simpa using hs) (by simpa using hc)

/-- The real offset obeys Z_q + 1 ≤ (3/2)^q for each positive gap word. -/
theorem numerator_bound {u : List Nat} (hu : Positive u) :
    2^u.length * (num u + 2^u.sum) ≤ 3^u.length * 2^u.sum := by
  induction u with
  | nil => simp [num]
  | cons a u ih =>
    have h := ih (fun i hi => hu i (by simp [hi]))
    have ha := two_lt (hu a (by simp))
    have h₁ := Nat.mul_le_mul_right (2^u.length * (2^u.sum+3*num u)) ha
    have h₂ := Nat.mul_le_mul_left (3*2^a) h
    rw [num,List.length_cons,List.sum_cons,Nat.pow_succ,Nat.pow_succ,Nat.pow_add]
    grind

/-- If an input is away from the upper endpoint, its output lies in
    the homogeneous interval, including when there are no odd departures. -/
theorem window {Y x t q y c X L : Nat} (h : Path Y x t q y c)
    (hx : X ≤ x) (he : x+2^(t-q) ≤ X+L) :
    3^q*X ≤ 2^t*y ∧ 2^t*y < 3^q*(X+L) := by
  obtain ⟨g,hg,hl,hs,hc⟩ := encode h
  have hw : q ≤ t := by
    have aux (u : List Nat) (hu : Positive u) : u.length ≤ u.sum := by
      induction u with
      | nil => simp
      | cons a u ih =>
        have h₁ := ih (fun i hi => hu i (by simp [hi]))
        have h₂ := hu a (by simp)
        rw [List.length_cons,List.sum_cons]
        omega
    rw [← hl]
    exact Nat.le_trans (aux g hg) hs
  have small : c+2^t ≤ 3^q * 2^(t-q) := by
    have ha := Nat.mul_le_mul_left (2^(t-g.sum)) (numerator_bound hg)
    rw [hl] at ha
    have hb : 2^(t-g.sum)*2^g.sum=2^t := by rw [← Nat.pow_add,Nat.sub_add_cancel hs]
    have hd : 2^q*2^(t-q)=2^t := by rw [← Nat.pow_add,Nat.add_sub_of_le hw]
    apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (by decide) : 0 < (2:Nat)^q)
    rw [Nat.mul_left_comm (2^(t-g.sum)) (2^q), Nat.mul_add (2^(t-g.sum)),
      Nat.mul_left_comm (2^(t-g.sum)) (3^q),hb,← hc] at ha
    rw [Nat.mul_left_comm (2^q) (3^q),hd]
    exact ha
  have h₁ := Nat.mul_le_mul_left (3^q) he
  have h₂ := Nat.mul_le_mul_left (3^q) hx
  have ht : 0 < (2:Nat)^t := Nat.pow_pos (by decide)
  rw [affine h]
  rw [Nat.mul_add] at h₁
  omega

private theorem remove_two {a : Int} {d m : Nat}
    (h : (3:Int)^m ∣ (2:Int)^d*a) : (3:Int)^m ∣ a := by
  rw [← Int.natAbs_dvd_natAbs,Int.natAbs_mul,Int.natAbs_pow,Int.natAbs_pow] at h
  rw [← Int.natAbs_dvd_natAbs,Int.natAbs_pow]
  exact ((Nat.Coprime.pow_left m (show Nat.Coprime 3 2 by decide)).pow_right d).dvd_of_dvd_mul_left h

/-- Exact reduction from the difference of two complementary pairs
    to the planar congruence lattice. The differences may have either sign. -/
theorem reduce_lattice {A B : Int} {h k d : Nat}
    (hc : (3:Int)^(k+h) ∣ (2:Int)^d*A + 3^k*B) :
    ∃ a : Int, A = 3^k*a ∧ (3:Int)^h ∣ (2:Int)^d*a+B := by
  rw [Int.pow_add] at hc
  have hm := Int.dvd_trans (Int.dvd_mul_right ..) hc
  have hd := remove_two ((Int.dvd_add_left (Int.dvd_mul_right ..)).mp hm)
  obtain ⟨a,ha⟩ := hd
  refine ⟨a,ha,?_⟩
  apply (Int.mul_dvd_mul_iff_left (Int.ne_of_gt
    (Int.pow_pos (by decide) : 0 < (3:Int)^k))).mp
  rw [ha,Int.mul_left_comm] at hc
  rw [Int.mul_add]
  exact hc

/-- Affine source-residue test at all extra ternary depths. -/
theorem lift_test {Y x t q y c : Nat} (h : Path Y x t q y c) (r d : Nat) :
    (3:Int)^(q+d) ∣ ((2:Int)^t*y - c - 3^q*r) ↔ (3:Int)^d ∣ (x:Int)-r := by
  have a := congrArg (fun n : Nat => (n:Int)) (affine h)
  simp only [Int.natCast_mul,Int.natCast_add,Int.natCast_pow] at a
  change (2:Int)^t*y=3^q*x+c at a
  rw [a,Int.add_sub_cancel,← Int.mul_sub,Int.pow_add]
  exact Int.mul_dvd_mul_iff_left (Int.ne_of_gt (Int.pow_pos (by decide)))

/-- A separated least binary exponent prevents any fixed relation.
    Here r represents the sum of all terms at higher exponents. -/
theorem separated {a y r : Int} {b d : Nat} (ha : a ≠ 0)
    (hs : a.natAbs < 2^d) (hy : y.natAbs%2=1) (hr : (2:Int)^(b+d) ∣ r) :
    (2:Int)^b*(a*y)+r ≠ 0 := by
  intro eq
  have h : (2:Int)^(b+d) ∣ (2:Int)^b*(a*y) := by
    rw [show (2:Int)^b*(a*y) = -r by omega]
    exact Int.dvd_neg.mpr hr
  rw [Int.pow_add,Int.mul_dvd_mul_iff_left (Int.ne_of_gt
    (Int.pow_pos (by decide) : 0 < (2:Int)^b)),← Int.natAbs_dvd_natAbs,
    Int.natAbs_mul,Int.natAbs_pow] at h
  have hh : 2^d ∣ a.natAbs := ((odd_coprime hy).pow_left d).dvd_of_dvd_mul_right h
  exact Nat.ne_of_gt (Int.natAbs_pos.mpr ha) (Nat.eq_zero_of_dvd_of_lt hh hs)

end Symbolic63.Horizon

#print axioms Symbolic63.Horizon.middle
#print axioms Symbolic63.Horizon.num_injective
#print axioms Symbolic63.Horizon.window
#print axioms Symbolic63.Horizon.reduce_lattice
#print axioms Symbolic63.Horizon.lift_test
#print axioms Symbolic63.Horizon.separated
