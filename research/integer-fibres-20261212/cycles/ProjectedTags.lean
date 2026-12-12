import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Finite recurrence argument for ProjectedTags.md, §1.
A horizontal collision gives a bounded integer list after dividing
position j by 2 ^ (j * H / p). A local recurrence forces exact
dyadic repetition and pins down its exponent from the rank lag.
-/
namespace ProjectedTags
open Finset

abbrev Row := ℕ → ℤ
variable {d n : ℕ} {a : Fin (d + 1) → ℤ} {f : Row}

def Law (a : Fin (d + 1) → ℤ) (f : Row) (n : ℕ) : Prop :=
  ∀ i, i < n → ∑ j, a j * f (i + j.val) = 0

def Block (f : Row) (i d : ℕ) : Prop :=
  ∀ j, i ≤ j → j < i + d → f j = 0

theorem right (hl : Law a f n) (ha : a (Fin.last d) ≠ 0)
    {i : ℕ} (hi : i < n) (hz : Block f i d) : f (i+d) = 0 := by
  have h := hl i hi
  rw [sum_eq_single_of_mem (Fin.last d) (mem_univ _)] at h
  · exact (mul_eq_zero.mp h).resolve_left ha
  · intro j _ hj
    have hne : j.val ≠ d := fun h => hj (Fin.ext h)
    rw [hz (i + j.val) (by omega) (by omega), mul_zero]

theorem left (hl : Law a f n) (ha : a 0 ≠ 0)
    {i : ℕ} (hi : i < n) (hz : Block f (i+1) d) : f i = 0 := by
  have h := hl i hi
  rw [sum_eq_single_of_mem (0 : Fin (d+1)) (mem_univ _)] at h
  · exact (mul_eq_zero.mp h).resolve_left ha
  · intro j _ hj
    have hne : j.val ≠ 0 := fun h => hj (Fin.ext h)
    rw [hz (i + j.val) (by omega) (by omega), mul_zero]

/-- A block of d zeros fills the entire range of a reversible law. -/
theorem fill (hl : Law a f n) (ha : a 0 ≠ 0) (hb : a (Fin.last d) ≠ 0)
    {i : ℕ} (hi : i ≤ n) (hz : Block f i d) :
    ∀ j, j < n+d → f j = 0 := by
  have h0 : Block f 0 d := by
    induction i with
    | zero => exact hz
    | succ i ih =>
      apply ih (by omega)
      intro j hj hj'
      by_cases h : i = j
      · rw [← h]
        exact left hl ha (by omega) hz
      · exact hz j (by omega) (by omega)
  intro j
  induction j using Nat.strong_induction_on with
  | ind j ih =>
    intro hj
    by_cases hjd : j < d
    · exact h0 j (by omega) (by omega)
    have he : j - d + d = j := by omega
    have z : Block f (j-d) d := fun k _ hk => ih k (by omega) (by omega)
    simpa only [he] using right hl hb (show j-d < n by omega) z

/-- Shift-subtraction preserves the same law on the overlap. -/
theorem subtract (hl : Law a f n) (m : ℕ) (v : ℤ) :
    Law a (fun j => f (j+m) - v * f j) (n-m) := by
  intro i hi
  have h1 := hl (i+m) (by omega)
  have h2 := hl i (by omega)
  calc
    _ = ∑ j, (a j * f (i+m+j.val) - v * (a j * f (i+j.val))) := by
      apply sum_congr rfl
      intro j _
      dsimp only
      rw [show i+j.val+m = i+m+j.val by omega]
      ring
    _ = 0 := by rw [sum_sub_distrib, ← mul_sum, h1, h2]; ring

/-- Pigeonhole for normalized blocks in the integer box. -/
theorem repeat_block {R B : ℕ} (g : ℕ → Fin d → ℤ)
    (hbox : ∀ i, i ≤ R → ∀ j, |g i j| ≤ (B : ℤ))
    (hR : (2*B+1)^d ≤ R) :
    ∃ i m, 0 < m ∧ i+m ≤ R ∧ ∀ j, g (i+m) j = g i j := by
  let u (i : Fin (R+1)) (j : Fin d) := g i.val j + (B:ℤ)
  have hu (i : Fin (R+1)) (j : Fin d) :
      0 ≤ u i j ∧ u i j < (2*B+1:ℕ) := by
    have h := abs_le.mp (hbox i.val (by omega) j)
    unfold u
    omega
  let v (i : Fin (R+1)) (j : Fin d) : Fin (2*B+1) :=
    ⟨(u i j).toNat, by have := hu i j; omega⟩
  have hcard : Fintype.card (Fin d → Fin (2*B+1)) < Fintype.card (Fin (R+1)) := by
    simpa only [Fintype.card_fun, Fintype.card_fin] using Nat.lt_succ_of_le hR
  obtain ⟨i, k, hne, heq⟩ := Fintype.exists_ne_map_eq_of_card_lt v hcard
  have h (j : Fin d) : g i.val j = g k.val j := by
    have hval : (u i j).toNat = (u k j).toNat := congrArg Fin.val (congrFun heq j)
    have h1 := hu i j
    have h2 := hu k j
    unfold u at *
    omega
  have hn : i.val ≠ k.val := fun e => hne (Fin.ext e)
  rcases Nat.lt_or_gt_of_ne hn with hi|hk
  · refine ⟨i.val, k.val-i.val, by omega, by omega, fun j => ?_⟩
    rw [show i.val + (k.val-i.val) = k.val by omega, h]
  · refine ⟨k.val, i.val-k.val, by omega, by omega, fun j => ?_⟩
    rw [show k.val + (i.val-k.val) = i.val by omega, h]

def level (p H i : ℕ) : ℕ := i * H / p

theorem level_mono (p H : ℕ) {i j : ℕ} (h : i ≤ j) :
    level p H i ≤ level p H j :=
  Nat.div_le_div_right (Nat.mul_le_mul_right H h)

theorem level_add {p H : ℕ} (hH : H < p) (i j : ℕ) :
    level p H (i+j) ≤ level p H i + j := by
  have hp : 0 < p := by omega
  unfold level
  apply Nat.le_of_lt_succ
  rw [Nat.div_lt_iff_lt_mul hp]
  have ht := Nat.lt_div_mul_add (a := i*H) hp
  have hb := Nat.mul_le_mul_left j hH.le
  rw [Nat.add_mul, Nat.succ_mul, Nat.add_mul]
  omega

def Scaled (p H w : ℕ) (f u : Row) (N : ℕ) : Prop :=
  ∀ i, i < N → f i = 2 ^ level p H i * u i ∧ |u i| ≤ (2:ℤ)^w

variable {p H w R : ℕ} {u : Row}

/-- An integer collision in a recurrence gives a short exact dyadic period. -/
theorem short_period (hl : Law a f n) (ha : a 0 ≠ 0) (hb : a (Fin.last d) ≠ 0)
    (hH : H < p) (hs : Scaled p H w f u (n+d))
    (hR : (2*2^(d+w)+1)^d ≤ R) (hN : R ≤ n) :
    ∃ m b : ℕ, 0 < m ∧ m ≤ R ∧ ∀ j, j+m < n+d → f (j+m) = 2^b * f j := by
  let g (i : ℕ) (j : Fin d) :=
    (2:ℤ)^(level p H (i+j.val) - level p H i) * u (i+j.val)
  have hg (i : ℕ) (hi : i ≤ R) (j : Fin d) :
      f (i+j.val) = 2 ^ level p H i * g i j := by
    rw [(hs _ (by omega)).1]
    dsimp only [g]
    rw [← mul_assoc, ← pow_add,
        Nat.add_sub_of_le (level_mono p H (show i ≤ i + j.val by omega))]
  have bound (i : ℕ) (hi : i ≤ R) (j : Fin d) : |g i j| ≤ ((2^(d+w):ℕ):ℤ) := by
    have h := level_add hH i j.val
    dsimp only [g]
    rw [abs_mul, abs_of_nonneg (pow_nonneg (by norm_num : (0:ℤ) ≤ 2) _)]
    push_cast
    rw [pow_add]
    exact mul_le_mul (pow_le_pow_right₀ (by norm_num) (by omega))
      (hs _ (by omega)).2 (abs_nonneg _) (pow_nonneg (by norm_num) _)
  obtain ⟨i, m, hm, him, he⟩ := repeat_block g bound hR
  let b := level p H (i+m) - level p H i
  have hz : Block (fun j => f (j+m) - 2^b * f j) i d := by
    intro k hk hk'
    let j : Fin d := ⟨k-i, by omega⟩
    have hj : k = i+j.val := by dsimp only [j]; omega
    dsimp only
    rw [hj, show i+j.val+m = i+m+j.val by omega, hg _ him j, hg _ (by omega) j, he,
      ← mul_assoc ((2:ℤ)^b) ((2:ℤ)^level p H i), ← pow_add (2:ℤ) b (level p H i)]
    dsimp only [b]
    rw [Nat.sub_add_cancel (level_mono p H (show i ≤ i+m by omega)), sub_self]
  refine ⟨m, b, hm, by omega, fun j hj => ?_⟩
  exact sub_eq_zero.mp (fill (subtract hl m (2^b)) ha hb (by omega) hz j (by omega))

theorem multiple_period {m b : ℕ}
    (hr : ∀ j, j+m < n → f (j+m) = 2^b * f j) (k j : ℕ)
    (hj : j + k*m < n) : f (j+k*m) = 2^(k*b) * f j := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul] at hj
    rw [Nat.succ_mul, ← Nat.add_assoc, hr _ (by omega), ih (by omega), ← mul_assoc,
       ← pow_add, Nat.succ_mul, Nat.add_comm b]

theorem Scaled.bounds {N i : ℕ} (hs : Scaled p H w f u N)
    (hi : i < N) (hf : f i ≠ 0) :
    (2:ℤ)^level p H i ≤ |f i| ∧ |f i| ≤ (2:ℤ)^(level p H i+w) := by
  obtain ⟨he,hb⟩ := hs i hi
  have hn : u i ≠ 0 := fun h => hf (by rw [he, h, mul_zero])
  have hpos := pow_nonneg (show (0:ℤ) ≤ 2 by norm_num) (level p H i)
  rw [he, abs_mul, abs_of_nonneg hpos, pow_add]
  constructor
  · simpa only [mul_one] using mul_le_mul_of_nonneg_left (Int.one_le_abs hn) hpos
  · exact mul_le_mul_of_nonneg_left hb hpos

/-- Slope comparison at one nonzero repeated state. -/
theorem slope_at {M A t j N : ℕ} (hp : 0 < p) (ht : 4*(w+1) < t)
    (hs : Scaled p H w f u N) (hj : j+t*M < N)
    (hne : f j ≠ 0) (he : f (j+t*M) = 2^(t*A) * f j) :
    4*(M*H) < 4*(A*p)+p ∧ 4*(A*p) < 4*(M*H)+p := by
  let k := j+t*M
  have hk : f k ≠ 0 := by
    rw [show k = _ from rfl, he]
    exact mul_ne_zero (pow_ne_zero _ (by norm_num)) hne
  obtain ⟨hjlo,hjhi⟩ := hs.bounds (show j < N by omega) hne
  obtain ⟨hklo,hkhi⟩ := hs.bounds hj hk
  have hpos := pow_nonneg (show (0:ℤ) ≤ 2 by norm_num) (t*A)
  rw [he, abs_mul, abs_of_nonneg hpos] at hklo hkhi
  have h1 := le_trans hklo (mul_le_mul_of_nonneg_left hjhi hpos)
  have h2 := le_trans (mul_le_mul_of_nonneg_left hjlo hpos) hkhi
  rw [← pow_add, pow_le_pow_iff_right₀ (by norm_num : (1:ℤ) < 2)] at h1 h2
  unfold level at h1 h2
  have u1 := Nat.mul_le_mul_right p h1
  have u2 := Nat.mul_le_mul_right p h2
  have pj := Nat.div_mul_le_self (j*H) p
  have qj := Nat.lt_div_mul_add (a := j*H) hp
  have pk := Nat.div_mul_le_self ((j+t*M)*H) p
  have qk := Nat.lt_div_mul_add (a := (j+t*M)*H) hp
  have ht' := Nat.mul_lt_mul_of_pos_right ht hp
  have ht0 : 0 < t := by omega
  constructor
  · apply lt_of_mul_lt_mul_left (a:=t) _ (by omega)
    linarith only [u1, pj, qk, ht']
  · apply lt_of_mul_lt_mul_left (a:=t) _ (by omega)
    linarith only [u2, qj, pk, ht']

/-- The normalized integer list either vanishes, or has a dyadic
period of length M whose exponent is fixed by H and p. -/
theorem slope_period {M t : ℕ}
    (hl : Law a f (t*M)) (ha : a 0 ≠ 0) (hb : a (Fin.last d) ≠ 0)
    (hH : H < p) (hs : Scaled p H w f u (t*M+d))
    (hR : (2*2^(d+w)+1)^d ≤ R) (hM : R ≤ M)
    (hmul : ∀ m, 0 < m → m ≤ R → m ∣ M) (ht : 4*(w+1) < t) :
    (∀ j, j < t*M+d → f j = 0) ∨
      ∃ A : ℕ, (4*(M*H) < 4*(A*p)+p ∧ 4*(A*p) < 4*(M*H)+p) ∧
        ∀ j, j+M < t*M+d → f (j+M) = 2^A * f j := by
  by_cases h0 : Block f 0 d
  · exact Or.inl (fill hl ha hb (by omega) h0)
  have hN : R ≤ t*M := by
    have he := Nat.mul_le_mul_right M (show 1 ≤ t by omega)
    simpa only [one_mul] using hM.trans (by simpa only [one_mul] using he)
  obtain ⟨m,b,hm,hmR,hr⟩ := short_period hl ha hb hH hs hR hN
  obtain ⟨k,hk⟩ := hmul m hm hmR
  have hrep (j : ℕ) (hj : j+M < t*M+d) : f (j+M) = 2^(k*b) * f j := by
    have hkm : k*m = M := (Nat.mul_comm _ _).trans hk.symm
    simpa only [hkm] using multiple_period hr k j (by rw [hkm]; exact hj)
  unfold Block at h0
  push Not at h0
  obtain ⟨j,_,hj,hne⟩ := h0
  refine Or.inr ⟨k*b, ?_, hrep⟩
  exact slope_at (by omega) ht hs (by omega) hne (multiple_period hrep t j (by omega))

theorem unique_slope {p M H A D : ℕ}
    (ha : 4*(M*H) < 4*(A*p)+p ∧ 4*(A*p) < 4*(M*H)+p)
    (hd : 4*(M*H) < 4*(D*p)+p ∧ 4*(D*p) < 4*(M*H)+p) :
    A = D := by
  by_contra h
  rcases Nat.lt_or_gt_of_ne h with h|h
  · have hi := Nat.mul_le_mul_right p h
    rw [Nat.succ_mul] at hi
    omega
  · have hi := Nat.mul_le_mul_right p h
    rw [Nat.succ_mul] at hi
    omega

end ProjectedTags
