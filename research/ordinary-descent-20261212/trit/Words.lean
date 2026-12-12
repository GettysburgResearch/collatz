import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring

/-! Integer arithmetic of the binary words in INVERSE and UNIVERSAL.
Lists are read from the inside (lowest binary exponent) outward. -/
namespace OrdinaryDescent.Trit

def ones : List Bool → ℕ
  | [] => 0
  | b :: w => ones w + if b then 1 else 0

def num : List Bool → ℤ
  | [] => 0
  | b :: w => (if b then 3 ^ ones w else 0) + 2 * num w

theorem low_bit (b : Bool) (w : List Bool) :
    num (b :: w) ≡ (if b then 1 else 0) [ZMOD 2] := by
  rw [num,Int.add_modulus_mul_modEq_iff]
  cases b
  · exact Int.ModEq.rfl
  · simpa using (show (3 : ℤ) ≡ 1 [ZMOD 2] by decide).pow (ones w)

/-- At fixed length and weight the numerator modulo the binary modulus
determines the word. -/
theorem separate_words (u v : List Bool) (hlen : u.length = v.length)
    (hw : ones u = ones v) (h : num u ≡ num v [ZMOD 2 ^ u.length]) : u = v := by
  induction u generalizing v with
  | nil => cases v <;> simp_all
  | cons b w ih =>
    cases v with
    | nil => simp at hlen
    | cons c z =>
      simp only [List.length_cons, Nat.succ.injEq] at hlen
      rw [List.length_cons,pow_succ'] at h
      have h2 := h.of_dvd (dvd_mul_right 2 ((2 : ℤ)^w.length))
      have he := (low_bit b w).symm.trans (h2.trans (low_bit c z))
      have hb : b = c := by
        cases b <;> cases c <;> first | rfl | exact (by revert he; decide)
      subst c
      simp only [ones,Nat.add_right_cancel_iff] at hw
      cases b
      · simp only [num,Bool.false_eq_true,ite_false,zero_add] at h
        exact congrArg (List.cons false)
          (ih z hlen hw (Int.ModEq.mul_left_cancel' (by decide : (2:ℤ) ≠ 0) h))
      · -- The low term depends on the remaining weight.
        simp only [num,ite_true] at h
        rw [hw] at h
        have hh := Int.ModEq.add_left_cancel' _ h
        exact congrArg (List.cons true)
          (ih z hlen hw (Int.ModEq.mul_left_cancel' (by decide : (2:ℤ) ≠ 0) hh))

theorem cube_lift (r : ℕ) :
    ∃ z : ℤ, (2:ℤ)^(2*3^r) = 1 + 3^(r+1)*(1+3*z) := by
  induction r with
  | zero => exact ⟨0,rfl⟩
  | succ r ih =>
    obtain ⟨z,hz⟩ := ih
    refine ⟨z + 3^r*(1+3*z)^2 + (3^r)^2*(1+3*z)^3,?_⟩
    rw [pow_succ 3 r,← mul_assoc,pow_mul,hz]
    ring

theorem next_trit (r j i : ℕ) :
    (2 : ℤ)^(j+2*3^r*i) ≡
      2^j + 3^(r+1)*(2^j*(i:ℤ)) [ZMOD 3^(r+2)] := by
  obtain ⟨z,hz⟩ := cube_lift r
  rw [pow_add (2:ℤ) j,pow_mul,hz]
  induction i with
  | zero => simp
  | succ i ih =>
    rw [pow_succ _ i, ← mul_assoc]
    refine (ih.mul_right _).trans ?_
    apply Int.ModEq.symm
    rw [Int.modEq_iff_add_fac]
    refine ⟨2^j * (z + 3^r * i * (1 + 3*z)),?_⟩
    rw [Int.natCast_succ]
    ring

theorem two_unit (k : ℕ) : (2:ℤ)^k % 3 = 1 ∨ (2:ℤ)^k % 3 = 2 := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [pow_succ]
    omega

theorem digit_choice (x y : ℤ) (hx : x%3=1 ∨ x%3=2) :
    ∃ i : ℕ, i < 3 ∧ x*(i:ℤ) ≡ y [ZMOD 3] := by
  by_cases h : y%3 = 0
  · exact ⟨0,by decide,by simp [Int.ModEq,h]⟩
  by_cases g : y%3 = x%3
  · exact ⟨1,by decide,by simp [Int.ModEq,g]⟩
  refine ⟨2,by decide,?_⟩
  change x*2 % 3 = y % 3
  omega

/-- The outer position in a slow block can hit any prescribed unit. -/
theorem cover_units (r j : ℕ) (y : ℤ) (hy : y % 3 ≠ 0) :
    ∃ i : ℕ, i < 2*3^r ∧ (2:ℤ)^(j+i) ≡ y [ZMOD 3^(r+1)] := by
  induction r with
  | zero =>
    have h := two_unit j
    by_cases g : y%3 = 2^j%3
    · exact ⟨0,by decide,by simpa [Int.ModEq] using g.symm⟩
    refine ⟨1,by decide,?_⟩
    rw [pow_succ]
    change (2:ℤ)^j*2 % 3 = y%3
    omega
  | succ r ih =>
    obtain ⟨i,hi,ht⟩ := ih
    obtain ⟨t,ht⟩ := Int.modEq_iff_add_fac.mp ht
    obtain ⟨k,hk,hc⟩ := digit_choice _ t (two_unit (j+i))
    refine ⟨i+2*3^r*k,?_,?_⟩
    · have h := Nat.mul_le_mul_left (2*3^r) (show k ≤ 2 by omega)
      rw [pow_succ 3 r]
      omega
    rw [← add_assoc,ht]
    refine (next_trit r (j+i) k).trans ?_
    rw [pow_succ 3 (r+1)]
    exact (hc.mul_left' (c:=(3:ℤ)^(r+1))).add_left _

def edit (e : ℤ) : Prop := e = 0 ∨ e = 1 ∨ e = 5

theorem move_last (r : ℕ) (e : ℤ) (he : edit e) :
    ∃ h : ℕ, h ≤ 4 ∧ (3:ℤ)^r * 2^h = 3^r + 3^(r+1)*e := by
  rcases he with rfl|rfl|rfl
  · exact ⟨0,by decide,by ring⟩
  · exact ⟨2,by decide,by ring⟩
  · exact ⟨4,by decide,by ring⟩

/-- A delayed edit and an outer edit in the next slow block can
jointly force any target residue, whatever the uncorrected emission. -/
theorem slow_target (r j l : ℕ) (z t y : ℤ) :
    ∃ (e : ℤ) (i : ℕ), edit e ∧ i < 2*3^r ∧
      z + 2^l*e + (2^(j+i)-t) ≡ y [ZMOD 3^(r+1)] := by
  have hu : ∃ e : ℤ, edit e ∧ (y-z+t-2^l*e)%3 ≠ 0 := by
    have hh := two_unit l
    by_cases h : (y-z+t)%3 = 0
    · exact ⟨1,Or.inr (Or.inl rfl),by rw [mul_one]; omega⟩
    exact ⟨0,Or.inl rfl,by simpa using h⟩
  obtain ⟨e,he,hu⟩ := hu
  obtain ⟨i,hi,hh⟩ := cover_units r j _ hu
  refine ⟨e,i,he,hi,?_⟩
  exact ((hh.sub_right t).add_left (z+2^l*e)).trans
    (by rw [show z+2^l*e+(y-z+t-2^l*e-t)=y by ring])

end OrdinaryDescent.Trit

#print axioms OrdinaryDescent.Trit.separate_words
#print axioms OrdinaryDescent.Trit.cover_units
#print axioms OrdinaryDescent.Trit.move_last
#print axioms OrdinaryDescent.Trit.slow_target
