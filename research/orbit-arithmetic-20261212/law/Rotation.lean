import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
A threshold crossing at each upper rational approximation. The map
is given by the ordinary odd recurrence, with the valuation recorded
explicitly. Injectivity is needed only to preclude ties and ensure a
late block above the threshold.
-/
namespace OddRotation
open Finset
noncomputable section

structure Path where
  y : ℕ → ℕ
  g : ℕ → ℕ
  odd : ∀ i, y i % 2 = 1
  step : ∀ i, 2 ^ g i * y (i+1) = 3 * y i + 1

theorem odd_unique {a b x z : ℕ} (hx : x%2=1) (hz : z%2=1)
    (h : 2^a*x = 2^b*z) : x = z := by
  induction a generalizing b with
  | zero =>
    cases b with
    | zero => simpa using h
    | succ b =>
      rw [pow_zero, one_mul, pow_succ', mul_assoc] at h
      omega
  | succ a ih =>
    cases b with
    | zero =>
      rw [pow_zero, one_mul, pow_succ', mul_assoc] at h
      omega
    | succ b =>
      rw [pow_succ', pow_succ' 2 b, mul_assoc, mul_assoc] at h
      exact ih (Nat.eq_of_mul_eq_mul_left (by decide) h)

namespace Path
variable (P : Path)

theorem pos (n : ℕ) : 0 < P.y n := by have := P.odd n; omega

def clock (n q : ℕ) : ℕ := ∑ k ∈ range q, P.g (n+k)

def tilt (n q : ℕ) := (2:ℝ) ^ P.clock n q * (P.y (n+q):ℝ) / P.y n

theorem tilt_zero (n : ℕ) : P.tilt n 0 = 1 := by
  have := P.pos n
  simp [tilt, clock, (show (P.y n:ℝ) ≠ 0 by positivity)]

theorem clock_slide (n q : ℕ) :
    P.clock (n+1) q + P.g n = P.clock n q + P.g (n+q) := by
  suffices h : P.clock (n+1) q + P.g n = P.clock n (q+1) by
    rw [h, clock, sum_range_succ]
    rfl
  rw [clock, clock, sum_range_succ']
  simp only [Nat.add_zero, add_assoc n 1, Nat.add_comm 1]

theorem tilt_step (n q : ℕ) :
    P.tilt n (q+1) = P.tilt n q * (3+1/(P.y (n+q):ℝ)) := by
  have h := P.pos n
  have h' := P.pos (n+q)
  have he : (2:ℝ) ^ P.g (n+q) * (P.y (n+q+1):ℝ) = 3*P.y (n+q)+1 := by
    exact_mod_cast P.step (n+q)
  unfold tilt clock
  rw [sum_range_succ, pow_add, ← add_assoc n q, mul_assoc, he]
  field_simp

theorem tilt_pos (n q : ℕ) : 0 < P.tilt n q := by
  have := P.pos n
  have := P.pos (n+q)
  unfold tilt
  positivity

theorem tilt_above (n q : ℕ) {X : ℝ} (hX : 0 < X)
    (h : ∀ i < q, (P.y (n+i):ℝ) ≤ X) :
    (3+1/X)^q ≤ P.tilt n q := by
  induction q with
  | zero => rw [pow_zero, tilt_zero]
  | succ q ih =>
    rw [pow_succ, tilt_step]
    exact mul_le_mul (ih (fun i hi => h i (by omega)))
      (add_le_add_right (one_div_le_one_div_of_le
        (Nat.cast_pos.mpr (P.pos _)) (h q (by omega))) _)
      (by positivity) (P.tilt_pos _ _).le

theorem tilt_below (n q : ℕ) {X : ℝ} (hX : 0 < X)
    (h : ∀ i < q, X ≤ (P.y (n+i):ℝ)) :
    P.tilt n q ≤ (3+1/X)^q := by
  induction q with
  | zero => rw [pow_zero, tilt_zero]
  | succ q ih =>
    rw [pow_succ, tilt_step]
    exact mul_le_mul (ih (fun i hi => h i (by omega)))
      (add_le_add_right (one_div_le_one_div_of_le hX (h q (by omega))) _)
      (by positivity) (by positivity)

theorem tilt_ne (hinj : Function.Injective P.y) (n p : ℕ) {q : ℕ} (hq : 0 < q) :
    P.tilt n q ≠ 2^p := by
  have hy := P.pos n
  intro he
  rw [tilt, div_eq_iff (by positivity)] at he
  have h : 2 ^ P.clock n q * P.y (n+q) = 2 ^ p * P.y n := by exact_mod_cast he
  have := hinj (odd_unique (P.odd _) (P.odd _) h)
  omega

theorem crossed {n p q : ℕ} (hi : 2^p < P.tilt n q)
    (lo : P.tilt (n+1) q < 2^p) :
    ∃ d v : ℕ, 3 ≤ d ∧ v % 2 = 1 ∧ 3*v+1 < 2^d ∧
                    P.y (n+q) = 2^d * P.y n + v := by
  have h : 2 ^ p * P.y n < 2 ^ P.clock n q * P.y (n+q) := by
    exact_mod_cast (lt_div_iff₀ (Nat.cast_pos.mpr (P.pos n))).mp hi
  have h' : 2 ^ P.clock (n+1) q * P.y (n+1+q) < 2 ^ p * P.y (n+1) := by
    exact_mod_cast (div_lt_iff₀ (Nat.cast_pos.mpr (P.pos (n+1)))).mp lo
  have hh : 2 ^ P.clock n q * (3*P.y (n+q)+1) < 2 ^ p * (3*P.y n+1) := by
    rw [← P.step _, ← P.step n, ← mul_assoc, ← mul_assoc, ← pow_add, ← P.clock_slide,
        pow_add, Nat.mul_comm (2 ^ P.clock (n+1) q), Nat.mul_comm (2 ^ p),
        mul_assoc, mul_assoc, show n+q+1=n+1+q by omega]
    exact Nat.mul_lt_mul_of_pos_left h' (by positivity)
  have hlt : P.clock n q < p := (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp
     (by nlinarith)
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hlt.le
  have hp : 1 ≤ d := by omega
  rw [hd, pow_add, mul_assoc, Nat.mul_lt_mul_left (by positivity)] at h
  rw [hd, pow_add, mul_assoc (2 ^ P.clock n q) (2 ^ d),
    Nat.mul_lt_mul_left (by positivity)] at hh
  obtain ⟨v,hv⟩ := Nat.exists_eq_add_of_le h.le
  have hw : 0 < v := by omega
  have hv' : v%2=1 := by
    obtain ⟨a,ha⟩ := Nat.exists_eq_add_of_le hp
    rw [ha, pow_add, pow_one, mul_assoc] at hv
    have := P.odd (n+q)
    omega
  have h2 : 3*v+1 < 2^d := by rw [hv] at hh; nlinarith
  exact ⟨d,v,(Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp
    (show 2^2 < 2^d by norm_num; omega),hv',h2,hv⟩

/-- If the upper partner equals 8x+1, its next odd states are
6x+1 and 9x+2. Larger exponents give the bound immediately. -/
theorem ascend {n j d v : ℕ} (hd : 3 ≤ d) (hv : v%2 = 1)
    (hs : 3*v+1 < 2^d) (he : P.y j = 2^d * P.y n + v) :
    ∃ r ∈ ({0,2}:Finset ℕ), 9*P.y n+2 ≤ P.y (j+r) := by
  by_cases h : d = 3
  · rw [h] at hs he
    norm_num at hs he
    have hv' : v = 1 := by omega
    rw [hv'] at he
    have he₁ : P.y (j+1) = 6 * P.y n + 1 := by
      apply odd_unique (a:=P.g j) (b:=2) (P.odd _) (by omega)
      rw [P.step, he]
      ring
    refine ⟨2, by simp, le_of_eq ?_⟩
    apply odd_unique (a:=1) (b:=P.g (j+1)) (by have := P.odd n; omega) (P.odd _)
    rw [show j + 2 = j+1+1 from rfl, P.step, he₁]
    ring
  · have h16 : 16 ≤ 2^d := Nat.pow_le_pow_right (by decide : 2 > 0) (show 4 ≤ d by omega)
    have := P.pos n
    refine ⟨0, by simp, ?_⟩
    change 9 * P.y n + 2 ≤ P.y j
    rw [he]
    nlinarith

theorem escapes (hinj : Function.Injective P.y) (X : ℝ) :
    ∃ N : ℕ, ∀ i ≥ N, X ≤ (P.y i:ℝ) := by
  obtain ⟨k,hk⟩ := exists_nat_gt X
  obtain ⟨n,hn⟩ := ((Set.finite_Iic k).preimage hinj.injOn).bddAbove
  refine ⟨n+1,fun i hi => ?_⟩
  by_contra! h
  have hy : P.y i < k := by exact_mod_cast h.trans hk
  have := hn (a:=i) hy.le
  omega

theorem last_crossing (hinj : Function.Injective P.y) {p q : ℕ} {X : ℝ}
    (hq : 0 < q) (hX : 0 < X) (hclock : (3+1/X)^q = 2^p)
    (a : ℕ) (ha : ∀ i < q, (P.y (a+i):ℝ) ≤ X) :
    ∃ n ≥ a, 2^p < P.tilt n q ∧ ∀ i > n, P.tilt i q < 2^p := by
  classical
  let S := {n : ℕ | 2^p < P.tilt n q}
  have ha' : a ∈ S := by
    have hh := P.tilt_above a q hX ha
    rw [hclock] at hh
    exact hh.lt_of_ne (P.tilt_ne hinj a p hq).symm
  obtain ⟨N,hN⟩ := P.escapes hinj X
  have hf : S.Finite := by
    apply (Set.finite_Iic N).subset
    intro n hn
    show n ≤ N
    by_contra! h
    have he := P.tilt_below n q hX (fun i _ => hN _ (by omega))
    rw [hclock] at he
    exact he.not_gt hn
  have hne : hf.toFinset.Nonempty := ⟨a,hf.mem_toFinset.mpr ha'⟩
  let n := hf.toFinset.max' hne
  have hn : n ∈ S := hf.mem_toFinset.mp (Finset.max'_mem _ hne)
  have hbound : ∀ i ∈ S, i ≤ n :=
    fun i hi => Finset.le_max' _ i (hf.mem_toFinset.mpr hi)
  refine ⟨n,hbound a ha',hn,fun i hi => ?_⟩
  apply lt_of_le_of_ne _ (P.tilt_ne hinj i p hq)
  exact le_of_not_gt (fun hh => hi.not_ge (hbound i hh))

/-- At the last crossing the lag-q pair has an explicit arithmetic
form. Its upper partner, or the state two dates later, is at least
nine times the lower state plus two. The nearby block straddles X. -/
theorem inversion (hinj : Function.Injective P.y) {p q : ℕ} {X : ℝ}
    (hq : 0 < q) (hX : 0 < X) (hclock : (3+1/X)^q = 2^p)
    (a : ℕ) (ha : ∀ i < q, (P.y (a+i):ℝ) ≤ X) :
    ∃ n ≥ a,
      (∃ i < q, (P.y (n+i):ℝ) < X) ∧
      (∃ i < q, X < (P.y (n+1+i):ℝ)) ∧
      (∃ d v : ℕ, 3 ≤ d ∧ v % 2 = 1 ∧ 3*v+1 < 2^d ∧
          P.y (n+q) = 2^d * P.y n + v) ∧
      (∃ r ∈ ({0,2}:Finset ℕ), 9*P.y n+2 ≤ P.y (n+q+r)) ∧
      ∀ i > n, P.tilt i q < 2^p := by
  obtain ⟨n,hn,hup,hdown⟩ := P.last_crossing hinj hq hX hclock a ha
  have hd := hdown (n+1) (by omega)
  obtain ⟨d,v,h₁,h₂,h₃,h₄⟩ := P.crossed hup hd
  refine ⟨n,hn,?_,?_,⟨d,v,h₁,h₂,h₃,h₄⟩,P.ascend h₁ h₂ h₃ h₄,hdown⟩
  · by_contra! h
    have he := P.tilt_below n q hX h
    rw [hclock] at he
    exact he.not_gt hup
  · by_contra! h
    have he := P.tilt_above (n+1) q hX h
    rw [hclock] at he
    exact hd.not_ge he

end Path

#print axioms Path.crossed
#print axioms Path.ascend
#print axioms Path.inversion

end
end OddRotation
