import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite ordered and valuation arguments of Coincidences.md.
For real powers of 2 with a fixed common denominator w, the
value on a monomial is its exponent times w. The needed minimum
property on differences follows in the written argument from
Eisenstein. This file abstracts the scale properties.
-/

namespace ThreeShifts

structure Scale where
  carrier : ℝ → Prop
  member : ℝ → Prop
  within : ∀ {x}, member x → carrier x
  twoIn : carrier 2
  sub : ∀ {x y}, carrier x → carrier y → carrier (x-y)
  mul : ∀ {x y}, carrier x → carrier y → carrier (x*y)
  val : ℝ → ℤ
  one : member 1
  two : 0 < val 2
  reflect : ∀ {x y}, member x → member y → val x < val y → x < y
  prod : ∀ {x y : ℝ}, carrier x → carrier y → x ≠ 0 → y ≠ 0 → val (x*y) = val x + val y
  gap : ∀ {x y}, member x → member y → x ≠ y →
    val (x-y) = min (val x) (val y)

lemma pairing (a b c d : ℤ) (h : min b d ≤ max a c) (k : min a c ≤ max b d) :
    min a c + min b d ≤ min a d + min b c := by
  simp only [min_def, max_def] at *
  split_ifs at * <;> omega

lemma rigid {a b c : ℝ} (S : Scale) (ha : S.member a) (hb : S.member b)
    (hc : S.member c) (hac : a ≠ c) (hb1 : b ≠ 1) (ha1 : a ≠ 1)
    (hbc : b ≠ c)
    (eqn : (a-c)*(b-1) = 2*((a-1)*(b-c))) : False := by
  have sign : (a-b)*(c-1) = (a-1)*(b-c) := by linarith only [eqn]
  have left : min (S.val b) (S.val 1) ≤ max (S.val a) (S.val c) := by
    by_contra! hn
    have hab := S.reflect ha hb ((le_max_left _ _).trans_lt
      (hn.trans_le (min_le_left _ _)))
    have hce := S.reflect hc S.one ((le_max_right _ _).trans_lt
      (hn.trans_le (min_le_right _ _)))
    have hae := S.reflect ha S.one ((le_max_left _ _).trans_lt
      (hn.trans_le (min_le_right _ _)))
    have hcb := S.reflect hc hb ((le_max_right _ _).trans_lt
      (hn.trans_le (min_le_left _ _)))
    have hp := mul_pos_of_neg_of_neg (sub_neg.mpr hab) (sub_neg.mpr hce)
    have hq := mul_neg_of_neg_of_pos (sub_neg.mpr hae) (sub_pos.mpr hcb)
    exact (ne_of_gt (lt_trans hq hp)) sign
  have right : min (S.val a) (S.val c) ≤ max (S.val b) (S.val 1) := by
    by_contra! hn
    have hba := S.reflect hb ha ((le_max_left _ _).trans_lt
      (hn.trans_le (min_le_left _ _)))
    have hec := S.reflect S.one hc ((le_max_right _ _).trans_lt
      (hn.trans_le (min_le_right _ _)))
    have hea := S.reflect S.one ha ((le_max_right _ _).trans_lt
      (hn.trans_le (min_le_left _ _)))
    have hbc' := S.reflect hb hc ((le_max_left _ _).trans_lt
      (hn.trans_le (min_le_right _ _)))
    have hp := mul_pos (sub_pos.mpr hba) (sub_pos.mpr hec)
    have hq := mul_neg_of_pos_of_neg (sub_pos.mpr hea) (sub_neg.mpr hbc')
    exact (ne_of_gt (lt_trans hq hp)) sign
  have hmin := pairing _ _ _ _ left right
  have hval := congrArg S.val eqn
  have ha' := S.within ha
  have hb' := S.within hb
  have hc' := S.within hc
  have h1 := S.within S.one
  rw [S.prod (S.sub ha' hc') (S.sub hb' h1) (sub_ne_zero.mpr hac) (sub_ne_zero.mpr hb1),
    S.prod S.twoIn (S.mul (S.sub ha' h1) (S.sub hb' hc')) (by norm_num) (mul_ne_zero (sub_ne_zero.mpr ha1) (sub_ne_zero.mpr hbc)),
    S.prod (S.sub ha' h1) (S.sub hb' hc') (sub_ne_zero.mpr ha1) (sub_ne_zero.mpr hbc),
    S.gap ha hc hac, S.gap hb S.one hb1, S.gap ha S.one ha1, S.gap hb hc hbc] at hval
  have ht := S.two
  omega

theorem three {x y a b c : ℝ} (S : Scale)
    (ha : S.member a) (hb : S.member b) (hc : S.member c)
    (h1 : y+1 = a*(x+1)) (h2 : y+2 = b*(x+2)) (h3 : y+3 = c*(x+3)) :
    x = y := by
  by_contra hxy
  have ha1 : a ≠ 1 := by intro h; rw [h] at h1; apply hxy; linarith
  have hb1 : b ≠ 1 := by intro h; rw [h] at h2; apply hxy; linarith
  have hac : a ≠ c := by intro h; rw [← h] at h3; apply ha1; linarith
  have hbc : b ≠ c := by intro h; rw [← h] at h3; apply hb1; linarith
  apply rigid S ha hb hc hac hb1 ha1 hbc
  have hab : (a-b)*x = 2*b-a-1 := by linarith
  have hbc' : (b-c)*x = 3*c-2*b-1 := by linarith
  calc
    _ = 2*((a-1)*(b-c)) + (a-b)*(3*c-2*b-1) - (b-c)*(2*b-a-1) := by ring
    _ = _ := by rw [← hab, ← hbc']; ring

#print axioms three
end ThreeShifts

namespace ThreeShifts

/-- A point where the two shortcut branches agree cannot be carried
to another such point after a positive number of formal steps. -/
theorem two_mismatches {x y : ℝ} {a c j : ℕ}
    (ha : a%2=1) (hj : 0 < j)
    (hx : x / 2 = (3*x+1)/2) (hy : y / 2 = (3*y+1)/2)
    (h : (2:ℝ)^j*y = a*x+c) : False := by
  have hx' : x = -1/2 := by linarith
  have hy' : y = -1/2 := by linarith
  rw [hx', hy'] at h
  have h' : (a:ℝ) = 2^j + 2*c := by linarith
  have hh : a = 2^j + 2*c := by exact_mod_cast h'
  cases j with
  | zero => omega
  | succ j => rw [pow_succ] at hh; omega

#print axioms two_mismatches
end ThreeShifts
