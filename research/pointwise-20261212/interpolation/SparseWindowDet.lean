import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
The determinant criterion used in SPARSE_WINDOW.md.
Rows are monomials and columns are samples. The two changes of basis,
coprimality step and Hadamard estimate are checked below. Selection of
a nonzero minor and the asymptotic rank calculation are on paper.
-/

namespace Collatz.SparseWindow

open Matrix
open scoped Matrix

variable {I : Type*} [Fintype I]

private def dot (A : Matrix I I ℚ) (i j : I) : ℚ := ∑ l, A i l * A j l

private theorem dot_nonneg (A : Matrix I I ℚ) (i : I) : 0 ≤ dot A i i :=
  Finset.sum_nonneg (fun _ _ => mul_self_nonneg _)

private theorem dot_comm (A : Matrix I I ℚ) (i j : I) :
    dot A i j = dot A j i :=
  Finset.sum_congr rfl (fun _ _ => mul_comm _ _)

variable [DecidableEq I]

private theorem orthogonalize (s : Finset I) (A : Matrix I I ℚ)
    (h : ∀ i, i ∉ s → ∀ j, i ≠ j → dot A i j = 0) :
    A.det ^ 2 ≤ ∏ i, dot A i i := by
  induction s using Finset.induction_on generalizing A with
  | empty =>
    have eq : A * Aᵀ = diagonal (fun i => dot A i i) := by
      ext i j
      change dot A i j = _
      by_cases ij : i = j
      · subst j
        simp
      · rw [h i (by simp) j ij, diagonal_apply_ne _ ij]
    rw [sq]
    have hd := congrArg det eq
    rw [det_mul, det_transpose, det_diagonal] at hd
    exact le_of_eq (by simpa using hd)
  | @insert k s hk ih =>
    by_cases hz : dot A k k = 0
    · have row : ∀ l, A k l = 0 := by
        intro l
        have z := (Finset.sum_eq_zero_iff_of_nonneg
          (fun j _ => mul_self_nonneg (A k j))).mp hz l (Finset.mem_univ _)
        exact mul_self_eq_zero.mp z
      rw [det_eq_zero_of_row_eq_zero k row, zero_pow (by decide)]
      exact Finset.prod_nonneg (fun _ _ => dot_nonneg _ _)
    let c (i : I) : ℚ := if i = k then 0 else -dot A i k / dot A k k
    let B : Matrix I I ℚ := of (fun i j => A i j + c i * A k j)
    have ck : c k = 0 := by simp [c]
    have det_eq : B.det = A.det :=
      det_eq_of_forall_row_eq_smul_add_const c k ck (fun _ _ => rfl)
    have formula (i j : I) :
        dot B i j = dot A i j + c i * dot A k j + c j * dot A i k +
                       c i * c j * dot A k k := by
      simp only [dot, Finset.mul_sum, ← Finset.sum_add_distrib, B, of_apply]
      apply Finset.sum_congr rfl
      intro l _
      ring
    have adjust (i : I) (ne : i ≠ k) : c i * dot A k k = -dot A i k := by
      simp [c, ne, div_mul_cancel₀ _ hz]
    have orth (i : I) (hi : i ∉ s) (j : I) (ne : i ≠ j) : dot B i j = 0 := by
      rw [formula]
      by_cases ik : i = k
      · subst i
        rw [ck, dot_comm A k j]
        simp [adjust j (Ne.symm ne)]
      have old := h i (by simp [ik, hi])
      have ci : c i = 0 := by simp [c, ik, old k ik]
      simp [ci, old k ik, old j ne]
    have shorter (i : I) : dot B i i ≤ dot A i i := by
      rw [formula]
      by_cases ik : i = k
      · subst i
        simp [ck]
      rw [dot_comm A k i]
      have pos := mul_nonneg (mul_self_nonneg (c i)) (dot_nonneg A k)
      have sub := congrArg (fun u => c i * u) (adjust i ik)
      linarith only [sub, pos]
    rw [← det_eq]
    exact (ih B orth).trans (Finset.prod_le_prod₀
      (fun i _ => dot_nonneg B i) (fun i _ => shorter i))

/-- A rational Hadamard bound, stated with the rowwise height estimates
that are available after centering the digit factors. -/
theorem arch_bound (C : Matrix I I ℚ) (u : I → ℚ)
    (bound : ∀ i j, |C i j| ≤ u i) :
    C.det ^ 2 ≤ (Fintype.card I : ℚ) ^ Fintype.card I * (∏ i, u i)^2 := by
  have h := orthogonalize Finset.univ C (fun i hi => (hi (Finset.mem_univ i)).elim)
  refine h.trans ?_
  have row (i : I) : dot C i i ≤ (Fintype.card I : ℚ) * (u i)^2 := by
    have hp (j : I) : C i j * C i j ≤ u i ^ 2 := by
      rw [← sq]
      exact sq_le_sq.mpr ((bound i j).trans (le_abs_self _))
    simpa [dot] using (Finset.sum_le_sum (s := Finset.univ) (fun j _ => hp j))
  have b := Finset.prod_le_prod₀ (s := Finset.univ)
    (fun i _ => dot_nonneg C i) (fun i _ => row i)
  simpa only [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ,
    Finset.prod_pow] using b

/-- Any strictly increasing index weight along the nonzero
off-diagonal entries is enough to identify the determinant. -/
theorem triangular (T : Matrix I I ℚ) (w : I → ℕ)
    (low : ∀ i j, i ≠ j → T i j ≠ 0 → w j < w i) :
    T.det = ∏ i, T i i := by
  rw [det_apply, Finset.sum_eq_single (1 : Equiv.Perm I)]
  · simp
  · intro σ _ ne
    by_cases more : ∃ i, T (σ i) i = 0
    · obtain ⟨i, hi⟩ := more
      rw [Finset.prod_eq_zero (f := fun j => T (σ j) j) (Finset.mem_univ i) hi, smul_zero]
    push Not at more
    have le (i : I) : w i ≤ w (σ i) := by
      by_cases e : σ i = i
      · rw [e]
      exact (low _ _ e (more i)).le
    have ex : ∃ i, σ i ≠ i := by
      by_contra! hh
      exact ne (Equiv.ext hh)
    obtain ⟨i, hi⟩ := ex
    have lt := Finset.sum_lt_sum (s := Finset.univ) (fun j _ => le j)
      ⟨i, Finset.mem_univ i, low _ _ hi (more i)⟩
    rw [Equiv.sum_comp] at lt
    exact (lt_irrefl _ lt).elim
  · simp

/-- Removing coprime factors in a rational determinant identity. -/
private theorem lower (d e : ℤ) (p q : ℕ) (co : q.Coprime p) (ne : d ≠ 0)
    (id : (q : ℚ) * (e : ℚ) = (p : ℚ) * (d : ℚ)) :
    (q : ℚ) ^ 2 ≤ (d : ℚ) ^ 2 := by
  have eq : (q : ℤ) * e = (p : ℤ) * d := by exact_mod_cast id
  have abs_eq := congrArg Int.natAbs eq
  rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_natCast,
    Int.natAbs_natCast] at abs_eq
  have le : q ≤ d.natAbs := Nat.le_of_dvd (Int.natAbs_pos.mpr ne)
    (co.dvd_of_dvd_mul_left ⟨_, abs_eq.symm⟩)
  have sqle : (q : ℤ)^2 ≤ d^2 := by
    rw [← Int.natAbs_sq d]
    exact_mod_cast Nat.pow_le_pow_left le 2
  exact_mod_cast sqle

/-- If the rows can be turned into integer rows by a triangular
change with the given denominators, the denominator loss is paid
by the original integer determinant. -/
theorem denominator (A B : Matrix I I ℤ) (T : Matrix I I ℚ)
    (w a : I → ℕ) (p q : ℕ) (co : q.Coprime p) (hq : q ≠ 0)
    (ne : A.det ≠ 0)
    (low : ∀ i j, i ≠ j → T i j ≠ 0 → w j < w i)
    (diag : ∀ i, T i i = ((p : ℚ) / q) ^ a i)
    (rep : B.map (fun x => (x : ℚ)) = T * A.map (fun x => (x : ℚ))) :
    ((q : ℚ) ^ ∑ i, a i)^2 ≤ (A.det : ℚ)^2 := by
  have eq := congrArg det rep
  rw [← Int.cast_det, det_mul, ← Int.cast_det, triangular T w low] at eq
  simp_rw [diag] at eq
  rw [Finset.prod_pow_eq_pow_sum, div_pow] at eq
  let t : ℕ := ∑ i, a i
  have c : (q ^ t).Coprime (p ^ t) := (co.pow_left t).pow_right t
  have id : ((q ^ t : ℕ) : ℚ) * (B.det : ℚ) =
      ((p ^ t : ℕ) : ℚ) * (A.det : ℚ) := by
    rw [Nat.cast_pow, Nat.cast_pow, eq]
    have nez : (q : ℚ) ^ t ≠ 0 := pow_ne_zero _ (by exact_mod_cast hq)
    change (q : ℚ)^t * ((p : ℚ)^t / (q : ℚ)^t * A.det) = _
    rw [← mul_assoc, mul_div_cancel₀ _ nez]
  simpa only [Nat.cast_pow, t] using lower A.det B.det _ _ c ne id

/-- Squared form of the finite interpolation inequality. The first
triangular change replaces state factors. The second centers the bits. -/
theorem determinant (A B : Matrix I I ℤ) (T U : Matrix I I ℚ)
    (w a m : I → ℕ) (p q : ℕ) (co : q.Coprime p) (hq : q ≠ 0)
    (ne : A.det ≠ 0)
    (low : ∀ i j, i ≠ j → T i j ≠ 0 → w j < w i)
    (diag : ∀ i, T i i = ((p : ℚ) / q) ^ a i)
    (rep : B.map (fun x => (x : ℚ)) = T * A.map (fun x => (x : ℚ)))
    (lowU : ∀ i j, i ≠ j → U i j ≠ 0 → w j < w i)
    (diagU : ∀ i, U i i = 1)
    (H : ℚ)
    (height : ∀ i j, |(U * A.map (fun x => (x : ℚ))) i j| ≤ H ^ a i / 2 ^ m i) :
    ((q : ℚ) ^ ∑ i, a i)^2 ≤
    (Fintype.card I : ℚ) ^ Fintype.card I * (H ^ (∑ i, a i) / 2 ^ (∑ i, m i)) ^ 2 := by
  refine (denominator A B T w a p q co hq ne low diag rep).trans ?_
  have up := arch_bound _ _ height
  rw [det_mul, triangular U w lowU, ← Int.cast_det] at up
  simp_rw [diagU] at up
  rw [Finset.prod_const_one, one_mul, Finset.prod_div_distrib,
    Finset.prod_pow_eq_pow_sum, Finset.prod_pow_eq_pow_sum] at up
  exact up


section Expansions

variable {K : Type*}

/-- The evaluation of a monomial is already in the span of cheaper rows. -/
def Earlier (A : Matrix I I ℚ) (w : I → ℕ) (i : I) (v : I → ℚ) : Prop :=
  ∃ c : I → ℚ, (∀ t, w i ≤ w t → c t = 0) ∧ ∀ j, v j = ∑ t, c t * A t j

omit [DecidableEq I] in
private theorem earlier_zero (A : Matrix I I ℚ) (w : I → ℕ) (i : I) :
    Earlier A w i (fun _ => 0) :=
  ⟨fun _ => 0, fun _ _ => rfl, by simp⟩

omit [DecidableEq I] in
private theorem earlier_add {A : Matrix I I ℚ} {w : I → ℕ} {i : I} {v z : I → ℚ}
    (hv : Earlier A w i v) (hz : Earlier A w i z) :
    Earlier A w i (fun j => v j + z j) := by
  obtain ⟨c, hcl, hc⟩ := hv
  obtain ⟨d, hdl, hd⟩ := hz
  refine ⟨fun t => c t + d t, fun t h => by simp [hcl t h, hdl t h], ?_⟩
  intro j
  simp only [hc j, hd j, add_mul, Finset.sum_add_distrib]

omit [DecidableEq I] in
private theorem earlier_smul {A : Matrix I I ℚ} {w : I → ℕ} {i : I} {v : I → ℚ}
    (b : ℚ) (hv : Earlier A w i v) :
    Earlier A w i (fun j => b * v j) := by
  obtain ⟨c, hcl, hc⟩ := hv
  refine ⟨fun t => b * c t, fun t h => by simp [hcl t h], ?_⟩
  intro j
  simp only [hc j, Finset.mul_sum, mul_assoc]

omit [DecidableEq I] in
private theorem earlier_sum {A : Matrix I I ℚ} {w : I → ℕ} {i : I}
    {J : Type*} (s : Finset J) (f : J → I → ℚ)
    (h : ∀ t ∈ s, Earlier A w i (f t)) :
    Earlier A w i (fun j => ∑ t ∈ s, f t j) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using earlier_zero A w i
  | @insert t s ht ih =>
    simp only [Finset.sum_insert ht]
    exact earlier_add (h t (Finset.mem_insert_self _ _))
      (ih (fun a ha => h a (Finset.mem_insert_of_mem ha)))

/-- Assemble lower-weight representations to make a triangular change. -/
private theorem assemble (A C : Matrix I I ℚ) (w : I → ℕ) (l : I → ℚ)
    (h : ∀ i, Earlier A w i (fun j => C i j - l i * A i j)) :
    ∃ T : Matrix I I ℚ,
      (∀ i j, i ≠ j → T i j ≠ 0 → w j < w i) ∧
      (∀ i, T i i = l i) ∧ C = T * A := by
  unfold Earlier at h
  choose c low eq using h
  let T : Matrix I I ℚ := of (fun i j => (if i = j then l i else 0) + c i j)
  refine ⟨T, ?_, ?_, ?_⟩
  · intro i j ne nz
    by_contra! fail
    exact nz (by simp [T, ne, low i j fail])
  · intro i
    simp [T, low i i (le_refl _)]
  · ext i j
    simp only [Matrix.mul_apply, T, Matrix.of_apply, add_mul, ite_mul, zero_mul,
      Finset.sum_add_distrib, Fintype.sum_ite_eq]
    exact (sub_eq_iff_eq_add'.mp (eq i j))

def wt (a m : ℕ) := 2 * (a + m) + a

def word (W : K → I → ℤ) (s : Finset K) (j : I) : ℚ := ∏ k ∈ s, (W k j : ℚ)

def mono (x : I → ℤ) (W : K → I → ℤ) (a : ℕ) (s : Finset K) (j : I) : ℚ :=
  (x j : ℚ)^a * word W s j

def rows (x : I → ℤ) (W : K → I → ℤ) (a : I → ℕ) (s : I → Finset K) :
    Matrix I I ℤ := of (fun i j => x j ^ a i * ∏ k ∈ s i, W k j)

def mat (x : I → ℤ) (W : K → I → ℤ) (a : I → ℕ) (s : I → Finset K) :
    Matrix I I ℚ := (rows x W a s).map (fun z => (z : ℚ))

omit [Fintype I] [DecidableEq I] in
private theorem mat_apply (x : I → ℤ) (W : K → I → ℤ) (a : I → ℕ)
    (s : I → Finset K) (i j : I) : mat x W a s i j = mono x W (a i) (s i) j := by
  simp only [mat, rows, mono, word, Matrix.map_apply, Matrix.of_apply, Int.cast_mul,
    Int.cast_pow, Int.cast_prod]

variable [DecidableEq K]

omit [Fintype I] [DecidableEq I] in
private theorem bit_insert (W : K → I → ℤ) (bits : ∀ k j, W k j = 0 ∨ W k j = 1)
    (s : Finset K) (k : K) (j : I) :
    word W (insert k s) j = (W k j : ℚ) * word W s j := by
  unfold word
  by_cases h : k ∈ s
  · rw [Finset.insert_eq_of_mem h]
    rcases bits k j with z | o
    · have hv : (W k j : ℚ) = 0 := by simp [z]
      rw [Finset.prod_eq_zero (f := fun t => (W t j : ℚ)) h hv, mul_zero]
    · simp [o]
  exact Finset.prod_insert h

/-- The greedy property is needed only for strictly lower weights. -/
def Greedy (x : I → ℤ) (W : K → I → ℤ) (a : I → ℕ) (s : I → Finset K) :=
  ∀ i b (t : Finset K), b ≤ 1 → wt b t.card < wt (a i) (s i).card →
    Earlier (mat x W a s) (fun j => wt (a j) (s j).card) i (mono x W b t)

variable [Fintype K]

omit [DecidableEq I] in
private theorem change_state (x y : I → ℤ) (W : K → I → ℤ) (a : I → ℕ)
    (s : I → Finset K) (bits : ∀ k j, W k j = 0 ∨ W k j = 1)
    (ha : ∀ i, a i ≤ 1) (hg : Greedy x W a s) (l d : ℚ) (c : K → ℚ)
    (state : ∀ j, (y j : ℚ) = l * (x j : ℚ) + d + ∑ k, c k * (W k j : ℚ)) :
    ∀ i, Earlier (mat x W a s) (fun j => wt (a j) (s j).card) i
      (fun j => mat y W a s i j - l ^ a i * mat x W a s i j) := by
  intro i
  have aa := ha i
  by_cases z : a i = 0
  · simpa [mat_apply, mono, z] using
      earlier_zero (mat x W a s) (fun j => wt (a j) (s j).card) i
  have one : a i = 1 := by omega
  have pure := hg i 0 (s i) (by decide) (by unfold wt; omega)
  have lifted (k : K) := hg i 0 (insert k (s i)) (by decide) (by
    have := Finset.card_insert_le k (s i)
    unfold wt
    omega)
  have repr := earlier_add (earlier_smul d pure)
    (earlier_sum Finset.univ (fun k j => c k * mono x W 0 (insert k (s i)) j)
      (fun k _ => earlier_smul (c k) (lifted k)))
  convert repr using 1
  funext j
  simp only [mat_apply, mono, one, pow_one, state j, Finset.sum_mul, add_mul, pow_zero,
    one_mul, bit_insert W bits, mul_assoc]
  ring

def centered (x : I → ℤ) (W : K → I → ℤ) (a : I → ℕ) (s : I → Finset K) :
    Matrix I I ℚ :=
  of (fun i j => (x j : ℚ) ^ a i * ∏ k ∈ s i, ((W k j : ℚ) + (-1 / 2)))

omit [Fintype K] [DecidableEq I] in
private theorem change_bits (x : I → ℤ) (W : K → I → ℤ) (a : I → ℕ)
    (s : I → Finset K) (ha : ∀ i, a i ≤ 1) (hg : Greedy x W a s) :
    ∀ i, Earlier (mat x W a s) (fun j => wt (a j) (s j).card) i
      (fun j => centered x W a s i j - 1 * mat x W a s i j) := by
  intro i
  let F (t : Finset K) (j : I) := (-1 / 2 : ℚ) ^ ((s i) \ t).card * mono x W (a i) t j
  have repr : Earlier (mat x W a s) (fun j => wt (a j) (s j).card) i
      (fun j => ∑ t ∈ (s i).powerset.erase (s i), F t j) := by
    apply earlier_sum
    intro t ht
    have ht' := Finset.mem_erase.mp ht
    have lt := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr
      ⟨Finset.mem_powerset.mp ht'.2, ht'.1⟩)
    exact earlier_smul _ (hg i (a i) t (ha i) (by unfold wt; omega))
  convert repr using 1
  funext j
  have eq : centered x W a s i j = ∑ t ∈ (s i).powerset, F t j := by
    simp only [centered, Matrix.of_apply, Finset.prod_add (fun k => (W k j : ℚ))
      (fun _ => (-1 / 2 : ℚ)), Finset.prod_const, Finset.mul_sum, F, mono, word]
    apply Finset.sum_congr rfl
    intro t _
    ring
  rw [eq, ← Finset.sum_erase_add _ (fun t => F t j)
      (Finset.mem_powerset.mpr (Finset.Subset.refl (s i)))]
  simp [F, mat_apply]

omit [Fintype K] [DecidableEq K] [Fintype I] [DecidableEq I] in
private theorem centered_height (x : I → ℤ) (W : K → I → ℤ) (a : I → ℕ)
    (s : I → Finset K) (bits : ∀ k j, W k j = 0 ∨ W k j = 1)
    (H : ℚ) (hx : ∀ j, |(x j : ℚ)| ≤ H) (i j : I) :
    |centered x W a s i j| ≤ H ^ a i / 2 ^ (s i).card := by
  have half (k : K) : |(W k j : ℚ) + (-1 / 2)| = (1 : ℚ) / 2 := by
    rcases bits k j with z | o
    · rw [z, Int.cast_zero, zero_add, abs_of_nonpos (by norm_num)]
      norm_num
    · rw [o, Int.cast_one, abs_of_nonneg (by norm_num)]
      norm_num
  simp only [centered, Matrix.of_apply, abs_mul, abs_pow, Finset.abs_prod, half,
    Finset.prod_const, div_pow, one_pow, ← mul_div_assoc, mul_one]
  exact div_le_div_of_nonneg_right
    (pow_le_pow_left₀ (abs_nonneg _) (hx j) _) (by positivity)

/-- Finite arithmetic interpolation inequality for a nonzero greedy
minor, with at most one state factor per row. Both endpoints are
integer-valued. The scalar multiplying the initial state is p/q. -/
theorem digit_bound (x y : I → ℤ) (W : K → I → ℤ) (a : I → ℕ) (s : I → Finset K)
    (bits : ∀ k j, W k j = 0 ∨ W k j = 1)
    (ha : ∀ i, a i ≤ 1) (hg : Greedy x W a s)
    (p q : ℕ) (co : q.Coprime p) (hq : q ≠ 0) (d : ℚ) (c : K → ℚ)
    (state : ∀ j, (y j : ℚ) = (p : ℚ) / q * (x j : ℚ) + d + ∑ k, c k * (W k j : ℚ))
    (H : ℚ) (hx : ∀ j, |(x j : ℚ)| ≤ H)
    (ne : (rows x W a s).det ≠ 0) :
    ((q : ℚ) ^ ∑ i, a i)^2 ≤
    (Fintype.card I : ℚ) ^ Fintype.card I *
      (H ^ (∑ i, a i) / 2 ^ (∑ i, (s i).card)) ^ 2 := by
  let w (i : I) := wt (a i) (s i).card
  obtain ⟨T, tlow, tdiag, trep⟩ := assemble (mat x W a s) (mat y W a s) w
    (fun i => ((p : ℚ) / q)^a i) (change_state x y W a s bits ha hg _ _ _ state)
  obtain ⟨U, ulow, udiag, urep⟩ := assemble (mat x W a s) (centered x W a s) w
    (fun _ => 1) (change_bits x W a s ha hg)
  refine determinant (rows x W a s) (rows y W a s) T U w a (fun i => (s i).card)
    p q co hq ne tlow tdiag trep ulow udiag H ?_
  intro i j
  change |(U * mat x W a s) i j| ≤ _
  rw [← urep]
  exact centered_height x W a s bits H hx i j

end Expansions

set_option exponentiation.threshold 100000 in
/-- Exact comparisons used to leave room below the cube-root scale.
The first one is the binary entropy bound at 1/128 after clearing
denominators and exponentiating. -/
theorem constants :
    128 ^ (128 * 500) < 127 ^ (127 * 500) * 2 ^ (128 * 33) ∧
    2 ^ 198 < 3 ^ 125 ∧
    1500 * (56621 - 128 * 403) > 128 * 56621 ∧
    3000 ^ 2 < 10000000 := by
  decide +kernel

#print axioms digit_bound
#print axioms constants

end Collatz.SparseWindow
