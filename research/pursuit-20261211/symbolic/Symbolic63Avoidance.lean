import Climb

/-!
Arithmetic for the proposed whole-orbit avoidance estimate. The length J
is the competing exit time. The first ell steps of the marked start
are compared with the competitor in the *same* binary source congruence.
This file contains no statement on discrepancy or asymptotic counts.
-/

namespace Symbolic63.Avoidance
open Climb

theorem factor_length (v n : Nat) : (factor v n).length = n := by
  induction n generalizing v with
  | zero => rfl
  | succ n ih => rw [factor,List.length_cons,ih]

theorem first (v n : Nat) : run v (n+1) = run (T v) n := by
  rw [Nat.add_comm,run_add]
  rfl

theorem factor_add (v n m : Nat) :
    factor v (n+m) = factor v n ++ factor (run v n) m := by
  induction n generalizing v with
  | zero => simp [factor,run]
  | succ n ih =>
    rw [Nat.succ_add,first,factor,ih,factor,List.cons_append]

theorem odds_append (p s : List Bool) :
    odds (p++s)=odds p+odds s := by
  induction p with
  | nil => simp [odds]
  | cons b p ih => rw [List.cons_append,odds,odds,ih]; omega

theorem carry_append (p s : List Bool) :
    carry (p++s)=3^odds s * carry p + 2^p.length * carry s := by
  induction p with
  | nil => simp [carry]
  | cons b p ih =>
    rw [List.cons_append,carry,carry,List.length_cons,ih,odds_append,Nat.pow_add,
      Nat.pow_succ]
    split <;> grind

/-- A shared terminal part fixes the numerator residue. -/
theorem tail_numerator (p q s : List Bool) (h : p.length=q.length)
    {k : Nat} (hk : k ≤ odds s) :
    carry (p++s)%3^k = carry (q++s)%3^k := by
  obtain ⟨a,ha⟩ := Nat.pow_dvd_pow 3 hk
  rw [carry_append,carry_append,h,ha,Nat.mul_assoc,Nat.mul_assoc,Nat.mul_add_mod,
      Nat.mul_add_mod]

private theorem cancel_int {m d : Nat} {x y : Int} (c : Nat.Coprime m d)
    (h : (m:Int) ∣ (d:Int)*(x-y)) : x%(m:Int)=y%(m:Int) := by
  rw [← Int.natAbs_dvd_natAbs,Int.natAbs_mul] at h
  exact Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
    (Int.emod_eq_zero_of_dvd (Int.natAbs_dvd_natAbs.mp (c.dvd_of_dvd_mul_left h)))

private theorem cancel_nat {m d x y : Nat} (c : Nat.Coprime m d)
    (h : d*x%m=d*y%m) : x%m=y%m := by
  have h' := congrArg (fun n : Nat => (n:Int)) h
  simp only [Int.natCast_emod,Int.natCast_mul] at h'
  have e := Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp h')
  rw [← Int.mul_sub] at e
  have eq := cancel_int c e
  omega

/-- In particular R in (18) can be read without the early positions.
    It suffices that the suffix contains k ones. -/
theorem tail_endpoint {v u ell k : Nat} {p q s : List Bool}
    (hv : factor v ell=p++s) (hu : factor u ell=q++s)
    (hk : k ≤ odds s) : run v ell%3^k=run u ell%3^k := by
  have len : p.length=q.length := by
    have h₁ := factor_length v ell
    have h₂ := factor_length u ell
    rw [hv,List.length_append] at h₁
    rw [hu,List.length_append] at h₂
    omega
  apply cancel_nat (((show Nat.Coprime 3 2 by decide).pow_left k).pow_right ell)
  have h₁ : k ≤ odds p+odds s := by omega
  have h₂ : k ≤ odds q+odds s := by omega
  obtain ⟨a,ha⟩ := Nat.pow_dvd_pow 3 h₁
  obtain ⟨b,hb⟩ := Nat.pow_dvd_pow 3 h₂
  rw [affine,affine,hv,hu,odds_append,odds_append,ha,hb,Nat.mul_assoc,Nat.mul_assoc,
      Nat.mul_add_mod,Nat.mul_add_mod]
  exact tail_numerator p q s len hk

/-- The number of possible integer translates in (18) is controlled
    by the normalized carries, with no factor 3^k. -/
private theorem translate_bound {x z q k C U A B : Nat}
    (h : 3^q*z+A = 3^(q+k)*x+B)
    (ha : A ≤ 3^(q+k)*C) (hb : B ≤ 3^(q+k)*U) :
    -(C:Int) ≤ (z/3^k:Nat) - (x:Int) ∧ (z/3^k:Nat) - (x:Int) ≤ U := by
  have p : 0 < (3:Nat)^q := Nat.pow_pos (by decide)
  have w : 0 < (3:Nat)^k := Nat.pow_pos (by decide)
  have lo : 3^(q+k)*x ≤ 3^q*z + 3^(q+k)*C := by omega
  have hi : 3^q*z ≤ 3^(q+k)*x + 3^(q+k)*U := by omega
  rw [Nat.pow_add,Nat.mul_assoc,Nat.mul_assoc,← Nat.mul_add] at lo hi
  have lo' := Nat.le_of_mul_le_mul_left lo p
  have hi' := Nat.le_of_mul_le_mul_left hi p
  have l : x-C ≤ z/3^k := by
    rw [Nat.le_div_iff_mul_le w,Nat.mul_comm,Nat.mul_sub]
    omega
  rw [← Nat.mul_add] at hi'
  have r := Nat.div_le_div_right (c:=3^k) hi'
  rw [Nat.mul_div_cancel_left _ w] at r
  omega

/-- A cleared form of (19). X represents the competitor through
    the extra l zero bits. The divisibility is a dyadic congruence. -/
def joint (v ell J l k B a R X : Nat) (j : Int) : Prop :=
  (2:Int)^(ell+(J+l)) ∣
    (3:Int)^a*v + B - (2:Int)^ell*(R + (3:Int)^k*(X+j))

private theorem joint_of_affine {v ell J l k B a z : Nat}
    (h : 2^ell*z=3^a*v+B) (x : Nat) :
    joint v ell J l k B a (z%3^k) (x%2^(J+l)) ((z/3^k:Nat)-(x:Int)) := by
  refine ⟨(3:Int)^k * (x/2^(J+l):Nat), ?_⟩
  have hx := congrArg (fun n : Nat => (n:Int)) (Nat.mod_add_div x (2^(J+l)))
  have hz := congrArg (fun n : Nat => (n:Int)) (Nat.mod_add_div z (3^k))
  have ha := congrArg (fun n : Nat => (n:Int)) h
  simp only [Int.natCast_add,Int.natCast_mul,Int.natCast_pow,Int.cast_ofNat_Int] at hx hz ha
  rw [Int.pow_add (2:Int) ell (J+l),← ha]
  grind

theorem joint_unique {v u ell J l k B a R X : Nat} {j : Int}
    (hv : joint v ell J l k B a R X j) (hu : joint u ell J l k B a R X j) :
    v%2^(ell+(J+l))=u%2^(ell+(J+l)) := by
  have h := Int.dvd_sub hv hu
  have drop (a b c d : Int) : a+c-d-(b+c-d)=a-b := by omega
  rw [drop,← Int.mul_sub] at h
  have c := ((show Nat.Coprime 2 3 by decide).pow_left (ell+(J+l))).pow_right a
  have e : (v:Int)%((2:Nat)^(ell+(J+l)):Nat)=(u:Int)%((2:Nat)^(ell+(J+l)):Nat) := by
    apply cancel_int c
    simpa using h
  omega

theorem same_source {x y N : Nat} (hw : factor x N=factor y N) :
    x%2^N=y%2^N := by
  have hx := affine x N
  rw [hw] at hx
  have eq : 3^odds (factor y N)*x % 2^N = 3^odds (factor y N)*y % 2^N := by
    have e :
        ((3:Int)^odds (factor y N)*x+carry (factor y N)) -
          ((3:Int)^odds (factor y N)*y+carry (factor y N)) =
        (2:Int)^N * ((run x N:Int)-run y N) := by
      have hl := congrArg (fun m : Nat => (m:Int)) hx
      have hr := congrArg (fun m : Nat => (m:Int)) (affine y N)
      simp only [Int.natCast_add,Int.natCast_mul,Int.natCast_pow,Int.cast_ofNat_Int] at hl hr
      rw [Int.mul_sub,← hl,← hr]
    have drop (a b c : Int) : a+c-(b+c)=a-b := by omega
    rw [drop] at e
    have he := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
      (Int.emod_eq_zero_of_dvd (show (2:Int)^N ∣ _ from ⟨_,e⟩))
    apply Int.ofNat_inj.mp
    simpa using he
  exact cancel_nat (((show Nat.Coprime 2 3 by decide).pow_left N).pow_right _) eq

/-- The integer conditions from (16), with k = a-t, force a bounded
    translation and a single joint source residue. B is the full
    carry before normalization, and C and U bound normalized carries. -/
theorem paired_residue {v x ell J t k C U : Nat} (l : Nat)
    (meet : run v (ell+J) = run x J)
    (hp : odds (factor v ell) = t+k)
    (hq : odds (factor x J) = odds (factor (run v ell) J)+k)
    (rise : 3^t ≤ 2^ell)
    (hv : carry (factor v (ell+J)) ≤ 3^odds (factor v (ell+J))*C)
    (hx : carry (factor x J) ≤ 3^odds (factor x J)*U) :
    ∃ j : Int, -(C:Int) ≤ j ∧ j ≤ U ∧
      joint v ell J l k (carry (factor v ell)) (odds (factor v ell))
        (run v ell%3^k) (x%2^(J+l)) j := by
  let z := run v ell
  let q := odds (factor z J)
  have bound : carry (factor z J) ≤ 3^(q+k)*C := by
    apply Nat.le_of_mul_le_mul_left (c:=2^ell) _ (Nat.pow_pos (by decide))
    calc
      2^ell*carry (factor z J) ≤ carry (factor v (ell+J)) := by
        rw [factor_add,carry_append,factor_length]
        exact Nat.le_add_left ..
      _ ≤ 3^odds (factor v (ell+J))*C := hv
      _ = 3^t*(3^(q+k)*C) := by
        rw [factor_add,odds_append,hp,show t+k+odds (factor (run v ell) J)=t+(q+k)
          by unfold q z;omega,Nat.pow_add,Nat.mul_assoc]
      _ ≤ 2^ell*(3^(q+k)*C) := Nat.mul_le_mul_right _ rise
  rw [run_add] at meet
  have h := congrArg (fun y => 2^J*y) meet
  change 2^J*run z J=2^J*run x J at h
  rw [affine,affine,hq] at h
  rw [hq] at hx
  have he := translate_bound h bound hx
  exact ⟨_,he.1,he.2,joint_of_affine (affine v ell) x⟩

/-- (11) before taking any source residues. -/
theorem pad {x P : Nat} (h : factor x P=List.replicate P true) :
    2^P*(run x P + 1) = 3^P*(x+1) := by
  induction P generalizing x with
  | zero => simp [run]
  | succ P ih =>
    rw [factor,List.replicate_succ,List.cons.injEq] at h
    have odd : x%2=1 := beq_iff_eq.mp h.1
    have e : 2*(T x+1)=3*(x+1) := by unfold T; split <;> omega
    rw [first,Nat.pow_succ,Nat.pow_succ]
    calc
      2^P*2*(run (T x) P+1) = 2*(2^P*(run (T x) P+1)) := by ac_rfl
      _ = 3^P*(2*(T x+1)) := by rw [ih h.2]; ac_rfl
      _ = 3^P*3*(x+1) := by rw [e]; ac_rfl

private theorem even_iter (x n : Nat) : run (2^n*x) n=x := by
  induction n with
  | zero => simp [run]
  | succ n ih =>
    rw [first,Nat.pow_succ,Nat.mul_comm (2^n),Nat.mul_assoc]
    have h (a : Nat) : T (2*a)=a := by unfold T; split <;> omega
    rw [h,ih]

private theorem invert {u a : Nat} (hu : 0<u) (ha : 0<a)
    (h : 2^a*u%3=1) :
    ∃ z, 0<z ∧ z%2=1 ∧ 2^a*u=3*z+1 ∧ run z a=u := by
  obtain ⟨b,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt ha)
  have ee : 2^(b+1)*u=2*(2^b*u) := by rw [Nat.pow_succ]; ac_rfl
  have hb : 0<2^b*u := Nat.mul_pos (Nat.pow_pos (by decide)) hu
  let z := (2^(b+1)*u-1)/3
  change 2^(b+1)*u%3=1 at h
  have he : 2^(b+1)*u=3*z+1 := by unfold z;omega
  have ho : z%2=1 := by omega
  have st : T z=2^b*u := by unfold T;split <;> omega
  exact ⟨z,by omega,ho,he,by rw [first,st,even_iter]⟩

private theorem power_mod_three (n : Nat) : 2^n%3=2^(n%2)%3 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Nat.pow_succ,Nat.mul_mod,ih]
    rcases (show n%2=0 ∨ n%2=1 by omega) with h|h
    · rw [h,show (n+1)%2=1 by omega]
    · rw [h,show (n+1)%2=0 by omega]

private theorem choose_gap {u : Nat} (h : u%3≠0) (q : Nat) :
    ∃ a : Nat, 0<a ∧ a≤6 ∧
      (2^a*u%9=4 ∧ a%2=q%2 ∨ 2^a*u%9=7 ∧ a%2≠q%2) := by
  have table : ∀ n : Fin 9, n.val%3≠0 → ∀ r : Fin 2,
      ∃ a : Fin 7, 0<a.val ∧
        (2^a.val*n.val%9=4 ∧ a.val%2=r.val ∨ 2^a.val*n.val%9=7 ∧ a.val%2≠r.val) := by
    decide +kernel
  obtain ⟨a,ha,he⟩ := table ⟨u%9,by omega⟩ (by simp;omega) ⟨q%2,by omega⟩
  refine ⟨a,ha,by omega,?_⟩
  simpa only [Nat.mul_mod (2^a.val) u 9,Nat.mul_mod (2^a.val) (u%9) 9,
      Nat.mod_mod] using he

theorem prescribe {u q : Nat} (hu : 0<u) (h : u%3≠0) (hq : 7≤q) :
    ∃ v, 0<v ∧ v%2=1 ∧ run v q=u ∧ v≤2^q*u := by
  obtain ⟨a,ha,ua,he⟩ := choose_gap h q
  obtain ⟨z,hz,_,ez,rz⟩ := invert hu ha (by omega)
  have hm : 2^(q-a)*z%3=1 := by
    rw [Nat.mul_mod,power_mod_three]
    rcases he with h₀|h₁
    · rw [show z%3=1 by omega,show (q-a)%2=0 by omega]
    · rw [show z%3=2 by omega,show (q-a)%2=1 by omega]
  obtain ⟨v,hv,ov,ev,rv⟩ := invert hz (by omega : 0<q-a) hm
  refine ⟨v,hv,ov,?_,?_⟩
  · rw [← Nat.sub_add_cancel (show a≤q by omega),run_add,rv,rz]
  · calc
      v ≤ 2^(q-a)*z := by omega
      _ ≤ 2^(q-a)*(2^a*u) := Nat.mul_le_mul_left _ (by omega)
      _ = 2^q*u := by rw [← Nat.mul_assoc,← Nat.pow_add,Nat.sub_add_cancel (by omega)]

end Symbolic63.Avoidance

#print axioms Symbolic63.Avoidance.pad
#print axioms Symbolic63.Avoidance.tail_endpoint
#print axioms Symbolic63.Avoidance.same_source
#print axioms Symbolic63.Avoidance.paired_residue
#print axioms Symbolic63.Avoidance.joint_unique
#print axioms Symbolic63.Avoidance.prescribe
