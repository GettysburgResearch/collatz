import Std

/-!
Equal-length, distinct shortcut words synchronizing an affine pair.
The transformations here are the two formal affine maps on the
real and 3-adic product space. No ordinary starting orbit is fixed.
-/

namespace Pointwise63.Join

def slope (e : Bool) : Int := if e then 3 else 1
def digit (e : Bool) : Int := if e then 1 else 0

def K : List Bool → Int
  | [] => 1
  | e::w => K w * slope e

def C : List Bool → Int
  | [] => 0
  | e::w => K w * digit e + 2 * C w

/-- The two affine words take X and 3^j X + a to the same endpoint. -/
def Fits (j : Nat) (a : Int) (w v : List Bool) : Prop :=
  w.length = v.length ∧ K w = K v * 3^j ∧ C w = K v * a + C v

def Meet (j : Nat) (a : Int) : Prop := ∃ w v, Fits j a w v

theorem step {j k : Nat} {a b : Int} (e d : Bool)
    (u : slope d * 3^j = (3:Int)^k * slope e)
    (r : slope d * a + digit d = (3:Int)^k * digit e + 2*b)
    (z : Meet k b) : Meet j a := by
  obtain ⟨w,v,hw,hk,hc⟩ := z
  refine ⟨e::w,d::v, by simp [hw], ?_, ?_⟩
  · simp only [K,hk,Int.mul_assoc,u]
  · simp only [C,K,hk,hc]
    have t := congrArg (fun a => K v * a) r
    rw [Int.mul_add,Int.mul_add,←Int.mul_assoc,←Int.mul_assoc,
      ←Int.mul_assoc (K v) 2 b,Int.mul_comm (K v) 2,Int.mul_assoc 2] at t
    rw [Int.mul_add 2]
    omega

theorem halves {j : Nat} {a : Int} (ne : a ≠ 0)
    (h : ∀ t : Int, t.natAbs ≤ a.natAbs → (0 ≤ a → 0 ≤ t) → t%2 = 1 → Meet j t) :
    Meet j a := by
  generalize g : a.natAbs = m
  rw [g] at h
  induction m using Nat.strongRecOn generalizing a with
  | ind m ih =>
    by_cases even : a%2 = 0
    · apply step (k:=j) (b:=a/2) false false (by simp [slope])
          (by simp [slope,digit]; omega)
      refine ih (a/2).natAbs (by omega) (a:=a/2) (by omega) ?_ rfl
      intro t ht hp ho
      exact h t (by omega) (by omega) ho
    · exact h a (by omega) (by omega) (by omega)

theorem positive (a : Int) (h : 0 ≤ a) : Meet 0 a := by
  generalize g : a.natAbs = m
  induction m using Nat.strongRecOn generalizing a with
  | ind m ih =>
    by_cases z : a = 0
    · exact ⟨[],[],by simp [Fits,z,K,C]⟩
    apply halves z
    intro t ht hp ho
    have u := hp h
    apply step (k:=1) (b:=(3*t+1)/2) false true (by decide)
      (by simp [slope,digit]; omega)
    apply halves (by omega)
    intro r hr hq hh
    have rr := hq (by omega)
    apply step (k:=0) (b:=(r-1)/2) true false (by decide)
      (by simp [slope,digit]; omega)
    exact ih _ (by omega) (a:=(r-1)/2) (by omega) rfl

theorem three (n : Nat) : (1:Int) ≤ 3^n ∧ (3:Int)^n % 2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [Int.pow_succ]; omega

theorem all_meet (j : Nat) (a : Int) : Meet j a := by
  induction j generalizing a with
  | zero =>
    by_cases h : 0 ≤ a
    · exact positive _ h
    obtain ⟨w,v,hw,hk,hc⟩ := positive (-a) (by omega)
    simp only [Int.pow_zero,Int.mul_one,Int.mul_neg] at hk hc
    exact ⟨v,w,hw.symm,by simp [hk],by rw [hk]; omega⟩
  | succ j ih =>
    have p := three j
    have go (a : Int) (ne : a ≠ 0) : Meet (j+1) a := by
      apply halves ne
      intro t _ _ h
      apply step (k:=j) (b:=(t-3^j)/2) true false
        (by simp [slope,Int.pow_succ]) (by simp [slope,digit]; omega)
      exact ih _
    by_cases h : a = 0
    · subst a
      have e := three (j+1)
      apply step (k:=j+1) (b:=(1-3^(j+1))/2) true true
        (by simp [slope,Int.mul_comm]) (by simp [slope,digit]; omega)
      apply go
      rw [Int.pow_succ]
      omega
    · exact go a h

theorem K_pos (w : List Bool) : 0 < K w := by
  induction w with
  | nil => decide
  | cons e w ih => exact Int.mul_pos ih (by cases e <;> decide)

theorem distinct (j : Nat) (a : Int) (nt : j ≠ 0 ∨ a ≠ 0) :
    ∃ w v, Fits j a w v ∧ w ≠ v := by
  obtain ⟨w,v,h⟩ := all_meet j a
  refine ⟨w,v,h,?_⟩
  intro same
  subst w
  have n : K v ≠ 0 := by have := K_pos v; omega
  have t := (Int.mul_eq_mul_left_iff n).mp
    (show K v * 1 = K v * 3^j by simpa using h.2.1)
  have s := (Int.mul_eq_mul_left_iff n).mp
    (show K v * a = K v * 0 by have := h.2.2; rw [Int.mul_zero]; omega)
  cases j with
  | zero => omega
  | succ j =>
    rw [Int.pow_succ] at t
    have := three j
    omega

theorem K_odd (w : List Bool) : K w % 2 = 1 := by
  induction w with
  | nil => decide
  | cons e w ih =>
    cases e <;> simp [K,slope] <;> omega

theorem C_bit (e : Bool) (w : List Bool) : C (e::w) % 2 = digit e := by
  have := K_odd w
  cases e <;> simp [C,digit] <;> omega

theorem unique {w v : List Bool} (hl : w.length = v.length)
    (hk : K w = K v) (hc : C w = C v) : w = v := by
  induction w generalizing v with
  | nil => simpa using hl.symm
  | cons e w ih =>
    cases v with
    | nil => simp at hl
    | cons d v =>
      have b := congrArg (fun x : Int => x%2) hc
      change C (e::w) % 2 = C (d::v) % 2 at b
      rw [C_bit,C_bit] at b
      have eq : d = e := by cases e <;> cases d <;> simp_all [digit]
      subst d
      have t : K w = K v := by
        cases e <;> simp [K,slope] at hk <;> omega
      rw [C,C,t] at hc
      exact congrArg (List.cons e) (ih (by simpa using hl) t (by omega))

end Pointwise63.Join

#print axioms Pointwise63.Join.step
#print axioms Pointwise63.Join.positive
#print axioms Pointwise63.Join.all_meet
#print axioms Pointwise63.Join.distinct

#print axioms Pointwise63.Join.unique
