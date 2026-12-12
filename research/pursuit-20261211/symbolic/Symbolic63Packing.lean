import Climb

/-!
Finite word implications in Symbolic63Packing.md. The asymptotic part
uses Diophantine approximation outside Lean. These lemmas check how
matches on either side of a cut enter as divisibilities, and exactly when
one can put a second copy of a prescribed run before an even descent.
-/

namespace Symbolic63.Packing
open Climb

/-- Lift a word on a complete binary progression. -/
theorem lift (x p k : Nat) :
    factor (x+2^p*k) p = factor x p ∧
      run (x+2^p*k) p = run x p + 3^odds (factor x p)*k := by
  induction p generalizing x k with
  | zero => simp [factor,run,odds]
  | succ p ih =>
    have hr (z : Nat) : run z (p+1) = run (T z) p := by
      rw [Nat.add_comm,run_add]; rfl
    let a := if x%2=1 then 3 else 1
    have he : T (x+2^(p+1)*k) = T x + 2^p*(a*k) := by
      rw [Nat.pow_succ,Nat.mul_right_comm,Nat.mul_left_comm (2^p)]
      unfold T a
      split <;> split <;> split <;> omega
    have hm : (x+2^(p+1)*k)%2=x%2 := by
      rw [Nat.pow_succ,Nat.mul_right_comm]
      omega
    obtain ⟨h₁,h₂⟩ := ih (T x) (a*k)
    rw [hr,hr x,he,h₂,factor,factor,he,hm,h₁]
    refine ⟨rfl,?_⟩
    by_cases h : x%2=1
    · simp [odds,h,a,Nat.pow_succ,Nat.mul_assoc]
    · simp [odds,h,a]

theorem future {x y p : Nat} (h : factor x p = factor y p) :
    2^p ∣ y-x := by
  have hx := affine x p
  rw [h] at hx
  have hy := affine y p
  apply Nat.Coprime.dvd_of_dvd_mul_left
    ((Nat.Coprime.pow_left p (show Nat.Coprime 2 3 by decide)).pow_right (odds (factor y p)))
  have t : 2^p ∣ 2^p*run y p - 2^p*run x p :=
    Nat.dvd_sub (Nat.dvd_mul_right ..) (Nat.dvd_mul_right ..)
  rw [hx,hy,Nat.add_sub_add_right,← Nat.mul_sub] at t
  exact t

theorem past {x y p : Nat} (h : factor x p = factor y p) :
    3^odds (factor y p) ∣ run y p - run x p := by
  have hx := affine x p
  rw [h] at hx
  have hy := affine y p
  apply Nat.Coprime.dvd_of_dvd_mul_left
    ((Nat.Coprime.pow_left _ (show Nat.Coprime 3 2 by decide)).pow_right p)
  rw [Nat.mul_sub,hx,hy,Nat.add_sub_add_right,← Nat.mul_sub]
  exact Nat.dvd_mul_right ..

private theorem same_word_mod {x y p : Nat} (h : factor x p = factor y p) :
    run x p % 3^odds (factor x p) = run y p % 3^odds (factor x p) := by
  rcases Nat.le_total x y with hxy|hyx
  · obtain ⟨k,hk⟩ := future h
    rw [show y = x + 2^p*k by omega,(lift ..).2,Nat.add_mul_mod_self_left]
  · obtain ⟨k,hk⟩ := future h.symm
    rw [h,show x = y + 2^p*k by omega,(lift ..).2,Nat.add_mul_mod_self_left]

theorem zeros (x l : Nat) : run (2^l*x) l = x ∧
    factor (2^l*x) l = List.replicate l false := by
  induction l with
  | zero => simp [run,factor]
  | succ l ih =>
    have hr (z : Nat) : run z (l+1) = run (T z) l := by
      rw [Nat.add_comm,run_add]; rfl
    rw [hr,factor]
    have he : T (2^(l+1)*x) = 2^l*x ∧ (2^(l+1)*x)%2=0 := by
      rw [Nat.pow_succ,Nat.mul_right_comm]; unfold T; split <;> omega
    simp [he,List.replicate_succ,ih]

private theorem word_append (x a b : Nat) :
    factor x (a+b) = factor x a ++ factor (run x a) b := by
  induction a generalizing x with
  | zero => simp [factor,run]
  | succ a ih =>
    have hr (z : Nat) : run z (a+1) = run (T z) a := by
      rw [Nat.add_comm,run_add]; rfl
    rw [Nat.succ_add,factor,factor,List.cons_append,ih,hr]

/-- A second copy of the same run, ending in a specified power-of-two lift
    of x. The first p steps from x need have no special structure. -/
theorem padding_consequences {x p l z : Nat}
    (hf : factor z p = factor x p) (hr : run z p = 2^l*x) :
    2^l*x % 3^odds (factor x p) = run x p % 3^odds (factor x p) ∧
      factor z (p+l+p) = (factor x p ++ List.replicate l false) ++ factor x p ∧
      run z (p+l+p) = run x p := by
  have hs := same_word_mod hf.symm
  rw [hr] at hs
  refine ⟨hs.symm,?_,?_⟩
  · rw [word_append,word_append z p l,run_add z p l,hr,hf,
      (zeros ..).1,(zeros ..).2]
  · rw [run_add,run_add z p l,hr,(zeros ..).1]

theorem padding_of_mod (x p l : Nat)
    (h : 2^l*x % 3^odds (factor x p) = run x p % 3^odds (factor x p))
    (hb : run x p ≤ 2^l*x) :
    ∃ z, factor z p = factor x p ∧ run z p = 2^l*x := by
  let d := 3^odds (factor x p)
  have hm := Nat.mod_add_div (run x p) d
  have hm' := Nat.mod_add_div (2^l*x) d
  let k := 2^l*x/d - run x p/d
  refine ⟨x+2^p*k,(lift ..).1,?_⟩
  rw [(lift ..).2]
  change run x p + d * (2^l*x/d - run x p/d) = 2^l*x
  rw [Nat.mul_sub]
  change 2^l*x % d = run x p % d at h
  omega

theorem padding_iff {x p l : Nat} (hb : run x p ≤ 2^l*x) :
    (∃ z, factor z p = factor x p ∧ run z p = 2^l*x) ↔
    2^l*x % 3^odds (factor x p) = run x p % 3^odds (factor x p) := by
  constructor
  · rintro ⟨z,hf,hr⟩
    exact (padding_consequences hf hr).1
  · exact fun h => padding_of_mod x p l h hb

end Symbolic63.Packing

#print axioms Symbolic63.Packing.future
#print axioms Symbolic63.Packing.past
#print axioms Symbolic63.Packing.padding_iff
#print axioms Symbolic63.Packing.padding_consequences
