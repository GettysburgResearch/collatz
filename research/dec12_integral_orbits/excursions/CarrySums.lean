import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Int.ModEq
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
Finite part of the argument in LOCAL.md. Variables are integers so signed
rounding is harmless. The index of a run starts at zero. The model allows
an arbitrary calendar of run lengths and odd counts, common across rows.
-/
namespace LocalQuotient

/-- The one-step carry vanishes when the two remainders are small. -/
theorem clear (M D x y v w a b e : ℤ)
    (hd : 0 ≤ D) (hm : 8 * D < M) (he : e = 0 ∨ e = 1)
    (ha : -M ≤ 8 * a ∧ 8 * a ≤ M) (hb : -M ≤ 8 * b ∧ 8 * b ≤ M)
    (hx : D * x = M * v + a) (hy : D * y = M * w + b)
    (ht : 2 * y = (1 + 2 * e) * x + e) :
    2 * w = (1 + 2 * e) * v := by
  have h : M * (2 * w - (1 + 2 * e) * v) =
      (1 + 2 * e) * a + D * e - 2 * b := by
    rw [show a = D * x - M * v by omega, show b = D * y - M * w by omega]
    linarith only [congrArg (fun t => D * t) ht]
  have hM : 0 < M := by omega
  have hh : -M < M * (2 * w - (1 + 2 * e) * v) ∧
      M * (2 * w - (1 + 2 * e) * v) < M := by
    rw [h]
    rcases he with h | h <;> subst e <;> constructor <;> linarith
  by_contra hn
  rcases lt_or_gt_of_ne hn with hlt | hgt
  · have hu := mul_le_mul_of_nonneg_left
      (show 2 * w - (1 + 2 * e) * v ≤ -1 by omega) hM.le
    linarith
  · have hu := mul_le_mul_of_nonneg_left
      (show 1 ≤ 2 * w - (1 + 2 * e) * v by omega) hM.le
    linarith

/-- A list of totals for adjacent runs. -/
def total (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => total f j + f j

theorem cancelThree (a b : ℤ) (u v : ℕ)
    (h : (3:ℤ)^u * a ≡ 3^u * b [ZMOD (2:ℤ)^v]) :
    a ≡ b [ZMOD (2:ℤ)^v] := by
  have hc : Int.gcd ((2:ℤ)^v) ((3:ℤ)^u) = 1 := by
    have hc' : Nat.Coprime 2 3 := by decide
    simpa using (show Int.gcd (↑((2:ℕ)^v)) (↑((3:ℕ)^u)) = 1 by
      rw [Int.gcd_natCast_natCast]
      exact (hc'.pow v u).gcd_eq_one)
  have h' := Int.ModEq.cancel_left_div_gcd (by positivity) h
  simpa [hc] using h'

/-- Two lists with matching carries have matching initial quotients
modulo two to the full number of steps, even with negative carries. -/
theorem recover (v w : ℕ → ℤ) (l q : ℕ → ℕ) (m : ℕ)
    (h : ∀ i < m, (2:ℤ)^(l i) * (v (i+1) - w (i+1)) =
                   3^(q i) * (v i - w i)) :
    v 0 ≡ w 0 [ZMOD (2:ℤ)^(total l m)] := by
  have hmul : (2:ℤ)^(total l m) * (v m - w m) = 3^(total q m) * (v 0 - w 0) := by
    induction m with
    | zero => simp [total]
    | succ m ih =>
      specialize ih (fun i hi => h i (by omega))
      rw [total, total, pow_add, pow_add, mul_assoc, h m (by omega)]
      rw [mul_left_comm, ih]
      ring
  apply cancelThree _ _ (total q m)
  rw [Int.modEq_iff_dvd]
  refine ⟨w m - v m, ?_⟩
  linarith only [hmul]

/-- Addition preserves the affine equations. -/
theorem added {α : Type} (r : ℕ) (s : Fin r → α)
    (v k : α → ℕ → ℤ) (l q : ℕ → ℕ) (j : ℕ)
    (h : ∀ a, (2:ℤ)^l j * v a (j+1) = 3^q j * v a j + k a j) :
    (2:ℤ)^l j * (∑ i, v (s i) (j+1)) =
       3^q j * (∑ i, v (s i) j) + ∑ i, k (s i) j := by
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => h (s i)

/-- Encode a signed integer in a finite interval. -/
def asDigit (a : ℤ) (R : ℕ) (h : -(R:ℤ) ≤ a ∧ a ≤ R) : Fin (2 * R + 1) :=
  ⟨(a + R).toNat, by omega⟩

theorem eq_digit {a b : ℤ} {R : ℕ} {ha : -(R:ℤ) ≤ a ∧ a ≤ R}
    {hb : -(R:ℤ) ≤ b ∧ b ≤ R}
    (h : asDigit a R ha = asDigit b R hb) : a = b := by
  have h' := congrArg Fin.val h
  simp only [asDigit] at h'
  omega

/-- Finite counting step of (4). One index in β for each distinct
scaled sum Z. B i bounds the absolute value of a *summed* run carry,
R bounds the absolute value of the sum of the initial remainders.
H bounds the number of possible top quotients. -/
theorem counting {β : Type} [Fintype β] (m b R H : ℕ)
    (l q B : ℕ → ℕ) (v k : β → ℕ → ℤ) (Z d : β → ℤ)
    (hinj : Function.Injective Z)
    (hr : ∀ a, Z a = 2^b * v a 0 + d a)
    (hd : ∀ a, -(R:ℤ) ≤ d a ∧ d a ≤ R)
    (hk : ∀ a i, i < m → -(B i:ℤ) ≤ k a i ∧ k a i ≤ B i)
    (hv : ∀ a i, i < m →
      (2:ℤ)^l i * v a (i+1) = 3^q i * v a i + k a i)
    (hz : ∀ a, 0 ≤ Z a ∧ Z a < H * (2:ℤ)^(b + total l m)) :
    Fintype.card β ≤ H * (2 * R + 1) * ∏ i : Fin m, (2 * B i.val + 1) := by
  let M : ℤ := 2^(b + total l m)
  have hp : 0 < M := by unfold M; positivity
  let head (a : β) : Fin H :=
    ⟨(Z a / M).toNat, by
      have p : Z a / M < H := (Int.ediv_lt_iff_lt_mul hp).mpr (hz a).2
      have u := Int.ediv_nonneg (hz a).1 hp.le
      omega⟩
  let f : β → (Fin H × Fin (2 * R + 1)) × ((i : Fin m) → Fin (2 * B i.val + 1)) :=
    fun a => ((head a, asDigit (d a) R (hd a)), fun i => asDigit (k a i.val)
        (B i.val) (hk a i.val i.isLt))
  have hf : Function.Injective f := by
    intro a a' he
    have ht : Z a / M = Z a' / M := by
      have h := congrArg (fun y => y.1.1.val) he
      simp only [f, head] at h
      have p := Int.ediv_nonneg (hz a).1 hp.le
      have p' := Int.ediv_nonneg (hz a').1 hp.le
      omega
    have hd' : d a = d a' := eq_digit (ha := hd a) (hb := hd a') (congrArg (fun y => y.1.2) he)
    have hc := recover (v a) (v a') l q m (by
      intro i hi
      have hh : k a i = k a' i := eq_digit (ha := hk a i hi) (hb := hk a' i hi) (congrArg (fun y => y.2 ⟨i, hi⟩) he)
      rw [mul_sub, hv a i hi, hv a' i hi, hh, mul_sub]
      ring)
    have hr' : Z a ≡ Z a' [ZMOD M] := by
      rw [hr a, hr a', hd']
      unfold M
      rw [pow_add]
      exact (Int.ModEq.mul_left' (c := (2:ℤ)^b) hc).add_right _
    apply hinj
    change Z a % M = Z a' % M at hr'
    calc
      _ = M * (Z a / M) + Z a % M := (Int.mul_ediv_add_emod _ _).symm
      _ = Z a' := by rw [ht, hr', Int.mul_ediv_add_emod]
  simpa only [Fintype.card_prod, Fintype.card_fin, Fintype.card_pi] using
    Fintype.card_le_of_injective f hf

#print axioms clear
#print axioms recover
#print axioms added
#print axioms counting

end LocalQuotient
