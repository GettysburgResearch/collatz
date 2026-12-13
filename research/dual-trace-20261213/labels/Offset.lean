import Std

/-! A bounded odd count on a rational offset forces an exact carry.
The denominator is 3^r*m. The count bound is the input obtained
from the spatial estimate in VECTOR_ROTATIONS §1. -/

namespace Collatz.Offset

def count (b : Nat → Bool) : Nat → Nat
  | 0 => 0
  | t+1 => if b t then count b t + 1 else count b t

def carry (b : Nat → Bool) : Nat → Int
  | 0 => 0
  | t+1 => if b t then 3 * carry b t + (2 : Int)^t else carry b t

def Path (b : Nat → Bool) (N : Nat → Int) (D : Int) :=
  ∀ t, 2 * N (t+1) = if b t then 3 * N t + D else N t

theorem affine (b : Nat → Bool) (N : Nat → Int) (D : Int)
    (hp : Path b N D) (t : Nat) :
    (2 : Int)^t * N t = 3^(count b t) * N 0 + D * carry b t := by
  induction t with
  | zero => simp [count,carry]
  | succ t ih =>
    rw [Int.pow_succ,Int.mul_assoc,hp t,count,carry]
    split
    · rw [Int.mul_add,Int.pow_succ',Int.mul_add]
      rw [show (2 : Int)^t * (3*N t) = 3*(2^t*N t) by ac_rfl, ih]
      rw [Int.mul_add,Int.mul_assoc]
      rw [show D*(3*carry b t) = 3*(D*carry b t) by ac_rfl,
        Int.mul_comm D ((2:Int)^t)]
      omega
    · exact ih

private theorem stable (b : Nat → Bool) (M : Nat)
    (ub : ∀ i, count b i ≤ M) : ∃ t, ∀ i ≥ t, b i = false := by
  apply Classical.byContradiction
  intro H
  have high : ∀ k : Nat, ∃ t, k ≤ count b t := by
    intro k
    induction k with
    | zero => exact ⟨0,Nat.zero_le _⟩
    | succ k ih =>
      obtain ⟨t,ht⟩ := ih
      have e : ∃ i ≥ t, b i = true := by
        apply Classical.byContradiction
        intro he
        apply H
        refine ⟨t,fun i hi => ?_⟩
        cases h : b i with
        | true => exact False.elim (he ⟨i,hi,h⟩)
        | false => rfl
      obtain ⟨i,hi,h⟩ := e
      have grow : ∀ a, t ≤ a → count b t ≤ count b a := by
        intro a ha
        induction a with
        | zero => have : t=0 := by omega
                  simp [this]
        | succ a ih =>
          by_cases h' : t=a+1
          · simp [h']
          have : count b t ≤ count b a := ih (by omega)
          rw [count]
          split <;> omega
      refine ⟨i+1,?_⟩
      have := grow i hi
      rw [count,h]
      simp only [ite_true]
      omega
  obtain ⟨t,ht⟩ := high (M+1)
  have := ub t
  omega

theorem stop (b : Nat → Bool) (N : Nat → Int) (D : Int) (hp : Path b N D)
    (M : Nat) (ub : ∀ i, count b i ≤ M) : ∃ t, N t = 0 := by
  obtain ⟨t,ht⟩ := stable b M ub
  have halve : ∀ d : Nat, N t = 2^d * N (t+d) := by
    intro d
    induction d with
    | zero => simp
    | succ d ih =>
      have e := hp (t+d)
      simp [ht (t+d) (by omega)] at e
      rw [Int.pow_succ, Int.mul_assoc]
      change N t = 2^d * (2 * N (t+d+1))
      rw [e]
      exact ih
  refine ⟨t,?_⟩
  apply Classical.byContradiction
  intro h
  have hd : (2 : Int)^(N t).natAbs ∣ N t := ⟨_, halve _⟩
  have hb := Int.natAbs_dvd_natAbs.mpr hd
  rw [Int.natAbs_pow] at hb
  have hi : 2^(N t).natAbs ≤ (N t).natAbs :=
    Nat.le_of_dvd (Int.natAbs_pos.mpr h) hb
  exact Nat.not_le_of_lt Nat.lt_two_pow_self hi

private theorem powerUnit (t : Nat) : ¬(3 : Int) ∣ 2^t := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [Int.pow_succ]
    omega

private theorem residue (b : Nat → Bool) (t : Nat) :
    carry b t = 0 ∨ ¬(3 : Int) ∣ carry b t := by
  induction t with
  | zero => simp [carry]
  | succ t ih =>
    rw [carry]
    split
    · have := powerUnit t
      omega
    · exact ih

private theorem unitProduct {m c : Int} (hm : ¬3 ∣ m) (hc : ¬3 ∣ c) :
    ¬3 ∣ m*c := by
  have h := Int.mul_emod m c 3
  have a : m%3=1 ∨ m%3=2 := by omega
  have b : c%3=1 ∨ c%3=2 := by omega
  rcases a with a|a <;> rcases b with b|b <;> rw [a,b] at h <;> omega

private theorem compare {a c : Int} (ha : ¬3 ∣ a) (hc : ¬3 ∣ c) (j r : Nat)
    (eq : 3^j*a = 3^r*c) : j=r ∧ a=c := by
  have eqj : j = r := by
    have step : ∀ (x y : Int) (u v : Nat), ¬3 ∣ x → 3^u*x = 3^v*y → u ≥ v := by
      intro x y u v hx he
      apply Classical.byContradiction
      intro huv
      obtain ⟨d,hd⟩ : ∃ d, v=u+(d+1) := ⟨v-u-1,by omega⟩
      rw [hd,Int.pow_add,Int.mul_assoc] at he
      have he' := Int.eq_of_mul_eq_mul_left
          (Int.ne_of_gt (Int.pow_pos (m := u) (show (0:Int) < 3 by decide))) he
      rw [Int.pow_succ',Int.mul_assoc] at he'
      exact hx ⟨_,he'⟩
    exact Nat.le_antisymm (step c a _ _ hc eq.symm) (step a c _ _ ha eq)
  subst r
  exact ⟨rfl,Int.eq_of_mul_eq_mul_left
        (Int.ne_of_gt (Int.pow_pos (m := j) (show (0:Int)<3 by decide))) eq⟩

theorem exactResidual (b : Nat → Bool) (N : Nat → Int) (m : Int) (r M : Nat)
    (hp : Path b N (3^r * m)) (ub : ∀ i, count b i ≤ M)
    (hm : ¬3 ∣ m) (hn : ¬3 ∣ N 0) :
    ∃ t, N t = 0 ∧ count b t = r ∧ -N 0 = m*carry b t := by
  obtain ⟨t,ht⟩ := stop b N _ hp M ub
  have eq := affine b N _ hp t
  rw [ht,Int.mul_zero,Int.mul_assoc ((3:Int)^r)] at eq
  have ha : ¬3 ∣ -N 0 := by omega
  have e : 3^(count b t) * (-N 0) = 3^r * (m*carry b t) := by
    rw [Int.mul_neg]
    omega
  have hc : ¬3 ∣ carry b t := by
    rcases residue b t with h|h
    · rw [h, Int.mul_zero,Int.mul_zero] at e
      have h0 := Int.eq_of_mul_eq_mul_left
        (Int.ne_of_gt (Int.pow_pos (m := count b t) (show (0:Int)<3 by decide)))
        (show 3^(count b t) * (-N 0) = 3^(count b t) * 0 by simpa using e)
      omega
    · exact h
  exact ⟨t,ht,compare ha (unitProduct hm hc) _ _ e⟩

end Collatz.Offset
