import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card

/-!
# Multiplicity of a bounded real carry word

The finite branch in RIGIDITY §3. The initial and terminal states
determine the path, and even the affine offset alone has very small
multiplicity. We construct a bounded integral index for the different
carry lists giving the same offset.
-/
namespace BoundedLift
open Finset

structure Clock where
  p : ℕ
  q : ℕ
  r : ℝ
  hq : 0 < q
  scale : (q:ℝ) * r = p
  fast : 4 < r
  prime : Nat.Coprime p q

structure Path (c : Clock) (n : ℕ) where
  x : ℕ → ℝ
  e : ℕ → ℤ
  low : ∀ i ≤ n, -(1/2:ℝ) ≤ x i
  high : ∀ i ≤ n, x i < (1/2:ℝ)
  edge : ∀ i < n, (c.q:ℝ)*x (i+1) = (c.p:ℝ)*x i + (e i:ℝ)

variable {c : Clock} {n : ℕ}

def offset (x : Path c n) : ℝ := c.r^n * x.x 0 - x.x n

def drift (x y : Path c n) (i : ℕ) : ℝ :=
  c.r^i * (y.x 0 - x.x 0)

def err (x y : Path c n) (i : ℕ) : ℝ :=
  y.x i - x.x i - drift x y i

theorem err_step (x y : Path c n) {i : ℕ} (hi : i < n) :
    (c.q:ℝ)*err x y (i+1) =
         (c.p:ℝ)*err x y i + ((y.e i - x.e i : ℤ):ℝ) := by
  have ht : (c.q:ℝ)*drift x y (i+1) = (c.p:ℝ)*drift x y i := by
    simp only [drift, pow_succ]
    rw [← c.scale]
    ring
  simp only [err, mul_sub, Int.cast_sub, y.edge i hi, x.edge i hi, ht]
  ring

lemma prefix_integral (x y : Path c n) (i : ℕ) (hi : i ≤ n) :
    ∃ z : ℤ, (c.q:ℝ)^i * err x y i = z := by
  induction i with
  | zero =>
    use 0
    simp [err, drift]
  | succ i ih =>
    obtain ⟨z,hz⟩ := ih (by omega)
    refine ⟨c.p*z + c.q^i*(y.e i - x.e i), ?_⟩
    rw [pow_succ, mul_assoc, err_step x y (show i < n by omega)]
    push_cast
    rw [← hz]
    ring

lemma suffix (x y : Path c n) (h : offset x = offset y)
    (i d : ℕ) (hd : i+d=n) :
    ∃ z : ℤ, (c.p:ℝ)^d * err x y i = z := by
  induction d generalizing i with
  | zero =>
    simp only [Nat.add_zero] at hd
    subst i
    use 0
    simp only [err, drift, pow_zero, one_mul, Int.cast_zero]
    unfold offset at h
    linarith
  | succ d ih =>
    obtain ⟨z,hz⟩ := ih (i+1) (by omega)
    refine ⟨c.q*z - c.p^d*(y.e i - x.e i), ?_⟩
    have hh := err_step x y (show i < n by omega)
    push_cast at hh ⊢
    rw [← hz, pow_succ]
    linear_combination -(c.p:ℝ)^d * hh

theorem integral (x y : Path c n) (h : offset x = offset y)
    (i : ℕ) (hi : i ≤ n) : ∃ z : ℤ, err x y i = z := by
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hi
  obtain ⟨a,ha⟩ := prefix_integral x y i hi
  obtain ⟨b,hb⟩ := suffix x y h i d hd.symm
  have eq : (c.p:ℤ)^d * a = (c.q:ℤ)^i * b := by
    apply Int.cast_injective (α:=ℝ)
    push_cast
    rw [← ha, ← hb]
    ring
  have hg : Int.gcd ((c.q:ℤ)^i) ((c.p:ℤ)^d) = 1 := by
    simpa [Int.gcd, Nat.Coprime] using (c.prime.symm.pow_left i).pow_right d
  have hh : (c.q:ℤ)^i ∣ (c.p:ℤ)^d * a := ⟨b,eq⟩
  obtain ⟨z,hz⟩ := Int.dvd_of_dvd_mul_right_of_gcd_one hh hg
  refine ⟨z, mul_left_cancel₀ (pow_ne_zero i (show (c.q:ℝ) ≠ 0 by exact_mod_cast c.hq.ne')) ?_⟩
  rw [ha, hz]
  push_cast
  rfl


lemma drift_small (x y : Path c n) (h : offset x = offset y)
    {i : ℕ} (hi : i < n) : |drift x y i| < 1/4 := by
  have hr : 1 ≤ c.r := by linarith [c.fast]
  have hn : drift x y n = y.x n - x.x n := by
    unfold drift
    unfold offset at h
    linarith
  have hb : |drift x y n| < 1 := by
    rw [hn, abs_lt]
    constructor <;> linarith [x.high n le_rfl, x.low n le_rfl,
      y.high n le_rfl, y.low n le_rfl]
  have he : c.r * |drift x y i| ≤ |drift x y n| := by
    simp only [drift, abs_mul, abs_pow, abs_of_pos (show 0 < c.r by linarith)]
    rw [← mul_assoc, ← pow_succ']
    exact mul_le_mul_of_nonneg_right (pow_le_pow_right₀ hr hi) (abs_nonneg _)
  nlinarith [abs_nonneg (drift x y i), c.fast]

lemma small_state (x : Path c n) {i : ℕ} (hi : i < n) (he : x.e i = 0) :
    |x.x i| < 1/4 := by
  have hh := x.edge i hi
  rw [he, Int.cast_zero, add_zero, ← c.scale, mul_assoc] at hh
  have heq := mul_left_cancel₀ (show (c.q:ℝ) ≠ 0 by exact_mod_cast c.hq.ne') hh
  have hbs : |x.x (i+1)| ≤ 1/2 :=
    abs_le.mpr ⟨x.low _ hi, (x.high _ hi).le⟩
  rw [heq, abs_mul, abs_of_pos (show 0 < c.r by linarith [c.fast])] at hbs
  nlinarith [abs_nonneg (x.x i), c.fast]

noncomputable def jump (x y : Path c n) (i : ℕ) : ℤ :=
  ⌊err x y i⌋

lemma jump_eq (x y : Path c n) (h : offset x = offset y)
    {i : ℕ} (hi : i ≤ n) : (jump x y i:ℝ) = err x y i := by
  obtain ⟨z,hz⟩ := integral x y h i hi
  simp [jump, hz]

lemma jump_range (x y : Path c n) (h : offset x = offset y)
    {i : ℕ} (hi : i < n) : -1 ≤ jump x y i ∧ jump x y i ≤ 1 := by
  have hd := abs_lt.mp (drift_small x y h hi)
  have hh : (-2:ℝ) < (jump x y i:ℝ) ∧ (jump x y i:ℝ) < 2 := by
    rw [jump_eq x y h hi.le, err]
    constructor <;> linarith [x.low _ hi.le, x.high _ hi.le,
      y.low _ hi.le, y.high _ hi.le]
  have hj : (-2:ℤ) < jump x y i ∧ jump x y i < 2 := by exact_mod_cast hh
  omega

lemma jump_zero (x y : Path c n) (h : offset x = offset y)
    {i : ℕ} (hi : i < n) (he : x.e i = 0) : jump x y i = 0 := by
  have hd := abs_lt.mp (drift_small x y h hi)
  have hs := abs_lt.mp (small_state x hi he)
  have hh : (-1:ℝ) < (jump x y i:ℝ) ∧ (jump x y i:ℝ) < 1 := by
    rw [jump_eq x y h hi.le, err]
    constructor <;> linarith [y.low _ hi.le, y.high _ hi.le]
  have hj : (-1:ℤ) < jump x y i ∧ jump x y i < 1 := by exact_mod_cast hh
  omega


lemma jump_mono (x y z : Path c n) (hy : offset x = offset y)
    (hz : offset x = offset z) (hle : y.x 0 ≤ z.x 0)
    {i : ℕ} (hi : i ≤ n) : jump x z i ≤ jump x y i := by
  have hp : 0 ≤ c.r := by linarith [c.fast]
  have hle' : drift x y i ≤ drift x z i :=
    mul_le_mul_of_nonneg_left (sub_le_sub_right hle _) (pow_nonneg hp i)
  have h : (jump x z i:ℝ) < (jump x y i:ℝ) + 1 := by
    rw [jump_eq x z hz hi, jump_eq x y hy hi, err, err]
    linarith [y.low _ hi, z.high _ hi]
  have h' : jump x z i < jump x y i + 1 := by exact_mod_cast h
  omega

def active (x : Path c n) := (range n).filter (fun i => x.e i ≠ 0)

noncomputable def code (x y : Path c n) : ℕ :=
  (∑ i ∈ active x, (jump x y i + 1)).toNat

lemma code_value (x y : Path c n) (h : offset x = offset y) :
    (code x y:ℤ) = ∑ i ∈ active x, (jump x y i + 1) := by
  apply Int.toNat_of_nonneg
  apply Finset.sum_nonneg
  intro i hi
  have hlt := mem_range.mp (mem_filter.mp hi).1
  have hh := jump_range x y h hlt
  omega

theorem code_bound (x y : Path c n) (h : offset x = offset y) :
    code x y ≤ 2*(active x).card := by
  have he : (code x y:ℤ) ≤ ∑ _i ∈ active x, (2:ℤ) := by
    rw [code_value x y h]
    apply Finset.sum_le_sum
    intro i hi
    have hlt := mem_range.mp (mem_filter.mp hi).1
    have hh := jump_range x y h hlt
    omega
  simpa [mul_comm] using (show code x y ≤ (active x).card * 2 by
    have hh : (code x y:ℤ) ≤ ((active x).card:ℤ) * 2 := by simpa using he
    exact_mod_cast hh)

theorem code_complete (x y z : Path c n)
    (hy : offset x = offset y) (hz : offset x = offset z)
    (h : code x y = code x z) : ∀ i < n, y.e i = z.e i := by
  wlog hle : y.x 0 ≤ z.x 0 generalizing y z
  · exact fun i hi => (this z y hz hy h.symm (le_of_not_ge hle) i hi).symm
  have hj : ∀ i ≤ n, err x y i = err x z i := by
    intro i hi
    rcases eq_or_lt_of_le hi with hni|hlt
    · subst i
      unfold offset at hy hz
      unfold err drift
      linarith
    rw [← jump_eq x y hy hi, ← jump_eq x z hz hi]
    by_cases ha : x.e i = 0
    · rw [jump_zero x y hy hlt ha, jump_zero x z hz hlt ha]
    have hm := jump_mono x y z hy hz hle hi
    by_contra he
    have hh : jump x z i < jump x y i :=
      lt_of_le_of_ne hm (by intro heq; rw [heq] at he; exact he rfl)
    have hc : (code x z:ℤ) < (code x y:ℤ) := by
      rw [code_value x z hz, code_value x y hy]
      apply Finset.sum_lt_sum
      · intro j hm'
        exact add_le_add_left (jump_mono x y z hy hz hle (mem_range.mp
          (mem_filter.mp hm').1).le) 1
      · exact ⟨i, mem_filter.mpr ⟨mem_range.mpr hlt, ha⟩, by omega⟩
    omega
  intro i hi
  have h1 := err_step x y hi
  have h2 := err_step x z hi
  rw [hj (i+1) hi, hj i hi.le] at h1
  push_cast at h1 h2
  exact Int.cast_injective (α:=ℝ) (by linarith)

/-- Count a set with pairwise distinct carry words at a common affine offset. -/
theorem multiplicity (x : Path c n) (S : Finset (Path c n))
    (ho : ∀ y ∈ S, offset x = offset y)
    (hd : ∀ y ∈ S, ∀ z ∈ S, (∀ i < n, y.e i = z.e i) → y = z) :
    S.card ≤ 2 * (active x).card + 1 := by
  have hc : S.card ≤ (range (2*(active x).card+1)).card := by
    apply Finset.card_le_card_of_injOn (code x)
    · intro y hy
      exact mem_range.mpr (Nat.lt_succ_of_le (code_bound x y (ho y hy)))
    · intro y hy z hz h
      exact hd y hy z hz (code_complete x y z (ho y hy) (ho z hz) h)
  simpa using hc

#print axioms integral
#print axioms code_complete
#print axioms multiplicity

end BoundedLift
