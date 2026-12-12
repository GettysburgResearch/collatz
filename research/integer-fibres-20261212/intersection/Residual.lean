import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Logic.Function.Iterate

/-!
One signed remainder determines all parities on a homogeneous stretch.
The finite count assumes each tape has one such stretch, with a sparse
complement. It does not assume a bound on the initial integer.
-/

namespace Residual
open Finset

def T (x : ℕ) := if x%2 = 0 then x/2 else (3*x+1)/2

def S (D r : ℤ) : ℤ := if r%2 = 0 then r/2 else (3*r+D)/2

def bit (x i : ℕ) := (T^[i] x)%2

theorem read {D R : ℤ} {x : ℕ} (d : D%2 = 1) (h : ∃ k : ℤ, D*x = R+2*k) :
    R%2 = ↑(x%2) := by
  obtain ⟨k,hk⟩ := h
  have b := Int.mul_emod D (x:ℤ) 2
  rw [d,one_mul,hk] at b
  omega

/-- Dividing out an odd multiplier is unnecessary. -/
theorem propagate {D R : ℤ} {x : ℕ} (d : D%2 = 1)
    {u v : ℤ} (h : D*x = R+2*u)
    (a : 2*v = (if x%2 = 0 then (1:ℤ) else 3)*u) :
    D*(T x : ℕ) = S D R + 2*v := by
  have p := read d ⟨u,h⟩
  unfold T S
  split <;> rename_i hx
  · rw [ite_eq_left hx,one_mul] at a
    rw [ite_eq_left (by omega : R%2 = 0)]
    have r : (x:ℤ) = 2 * ((x/2:ℕ):ℤ) := by omega
    rw [r,← mul_assoc,mul_comm D, mul_assoc] at h
    omega
  · rw [ite_eq_right hx] at a
    rw [ite_eq_right (by omega : ¬ R%2 = 0)]
    have r : 3*(x:ℤ)+1 = 2 * (((3*x+1)/2:ℕ):ℤ) := by omega
    have q := congrArg (fun y => D*y) r
    change D*(3*(x:ℤ)+1) = D*(2*_) at q
    rw [mul_add,mul_one,mul_left_comm D 3, h,mul_left_comm D 2] at q
    omega

def Free (x a n : ℕ) (D r : ℤ) : Prop :=
  ∃ u : ℕ → ℤ, D * (T^[a] x : ℕ) = r + 2 * u 0 ∧
    ∀ i < n, 2*u (i+1) = (if bit x (a+i) = 0 then (1:ℤ) else 3)*u i

theorem determines {x a n : ℕ} {D r : ℤ} (d : D%2 = 1) (h : Free x a n D r) :
    ∀ j ≤ n, (S D)^[j] r % 2 = ↑(bit x (a+j)) := by
  obtain ⟨u,base,steps⟩ := h
  have f : ∀ j ≤ n, D * (T^[a+j] x : ℕ) = (S D)^[j] r + 2*u j := by
    intro j
    induction j with
    | zero => exact fun _ => base
    | succ j ih =>
      intro hj
      rw [← Nat.add_assoc,Function.iterate_succ_apply',Function.iterate_succ_apply']
      exact propagate d (ih (by omega)) (steps j hj)
  exact fun j hj => read d ⟨u j,f j hj⟩

theorem residue {x y n : ℕ} (h : ∀ i < n, bit x i = bit y i) :
    2^n ∣ x-y := by
  induction n generalizing x y with
  | zero => simp
  | succ n ih =>
    have p := h 0 (by omega)
    change x%2 = y%2 at p
    have w := ih (x:=T x) (y:=T y) (by
      intro i hi
      have b := h (i+1) (by omega)
      unfold bit at *
      simpa only [Function.iterate_succ_apply] using b)
    have w' : 2^(n+1) ∣ 2*(T x-T y) := by
      rw [pow_succ',mul_dvd_mul_iff_left (by decide : (2:ℕ) ≠ 0)]
      exact w
    by_cases a : x%2=0
    · rwa [show 2*(T x-T y) = x-y by unfold T; split <;> split <;> omega] at w'
    · rw [show 2*(T x-T y) = 3*(x-y) by unfold T; split <;> split <;> omega] at w'
      exact ((show Nat.Coprime 2 3 by decide).pow_left _).dvd_of_dvd_mul_left w'

def room (l s : ℕ) := (range l).powerset.filter (fun v => v.card ≤ s)

def leftovers (x l a b : ℕ) :=
  (range l).filter (fun i => (i < a ∨ b ≤ i) ∧ bit x i = 1)

def Covered (x l s H : ℕ) (D : ℤ) : Prop :=
  ∃ a b : ℕ, ∃ r : ℤ, a ≤ b ∧ b ≤ l ∧ -(H:ℤ) ≤ r ∧ r ≤ H ∧
    Free x a (b-a) D r ∧ (leftovers x l a b).card ≤ s

theorem same {x y a b l : ℕ} {D r : ℤ} (d : D%2 = 1)
    (fx : Free x a (b-a) D r) (fy : Free y a (b-a) D r)
    (h : leftovers x l a b = leftovers y l a b) :
    ∀ i < l, bit x i = bit y i := by
  intro i hi
  by_cases g : i < a ∨ b ≤ i
  · have e : (i ∈ leftovers x l a b) ↔ i ∈ leftovers y l a b := by rw [h]
    simp only [leftovers,mem_filter,mem_range,hi,g,true_and] at e
    unfold bit at *
    omega
  · have xx := determines d fx (i-a) (by omega)
    have yy := determines d fy (i-a) (by omega)
    rw [show a+(i-a)=i by omega] at xx yy
    omega

theorem count (l s H : ℕ) (D : ℤ) (d : D%2 = 1) (xs : Finset ℕ)
    (sep : ∀ x ∈ xs, ∀ y ∈ xs, 2^l ∣ x-y → 2^l ∣ y-x → x=y)
    (cover : ∀ x ∈ xs, Covered x l s H D) :
    xs.card ≤ (l+1)*((l+1)*((2*H+1)*(room l s).card)) := by
  classical
  let Codes := range (l+1) ×ˢ (range (l+1) ×ˢ (range (2*H+1) ×ˢ room l s))
  have pick : ∀ x : ℕ, ∃ z : ℕ × ℕ × ℕ × Finset ℕ,
      x ∈ xs → z ∈ Codes ∧
       Free x z.1 (z.2.1-z.1) D ((z.2.2.1:ℤ)-H) ∧
       leftovers x l z.1 z.2.1 = z.2.2.2 := by
    intro x
    by_cases hx : x ∈ xs
    · obtain ⟨a,b,r,ha,hb,hr,hr',hc,hs⟩ := cover x hx
      refine ⟨(a,b,(r+H).toNat,leftovers x l a b),fun _ => ⟨?_,?_,rfl⟩⟩
      · simp only [Codes,room,mem_product,mem_range,mem_filter,mem_powerset]
        exact ⟨by omega,by omega,by omega,filter_subset _ _,hs⟩
      · simpa only [show ((r+H).toNat:ℤ)-(H:ℤ) = r by omega] using hc
    · exact ⟨(0,0,0,∅),fun h => (hx h).elim⟩
  choose f hf using pick
  have h : xs.card ≤ Codes.card := by
    apply card_le_card_of_injOn f (fun x hx => (hf x hx).1)
    intro x hx y hy he
    obtain ⟨_,fx,ex⟩ := hf x hx
    obtain ⟨_,fy,ey⟩ := hf y hy
    rw [he] at fx ex
    have e := same d fx fy (ex.trans ey.symm)
    exact sep x hx y hy (residue e) (residue (fun i hi => (e i hi).symm))
  simpa only [Codes, card_product,card_range] using h

#print axioms Residual.determines
#print axioms Residual.count
end Residual
