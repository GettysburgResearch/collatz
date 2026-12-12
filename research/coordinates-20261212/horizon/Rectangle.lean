import Samples

/-!
Integer array version of the obstruction in NET.md.

The d columns advance together from row j to row j+1, with a
rational slope depending on j. Across the last row alone use
the rational slopes aᵢ / bᵢ. No assumption that different slopes
are powers of a common ratio is required.
-/

namespace Horizon.Rectangle

open Finset

def prod (a : ℕ → ℕ) : ℕ → ℕ
  | 0 => 1
  | i+1 => prod a i * a i

def value (c y : ℕ → ℤ) (d : ℕ) : ℤ :=
  ∑ i ∈ range d, c i * y i

def coeff (c : ℕ → ℤ) (a b : ℕ → ℕ) : ℕ → ℤ
  | 0 => 0
  | i+1 => (coeff c a b i + c i * prod a i) * b i

theorem prod_le {a b : ℕ → ℕ} {n : ℕ} (le : ∀ i < n, b i ≤ a i) :
    prod b n ≤ prod a n := by
  induction n with
  | zero => simp [prod]
  | succ n ih =>
    exact Nat.mul_le_mul (ih fun i hi => le _ (by omega)) (le _ (by omega))

theorem coeff_zero {c : ℕ → ℤ} {a b : ℕ → ℕ} {n R : ℕ}
    (rp : 0 < R) (range_ : ∀ i < n, R ≤ b i)
    (cop : ∀ i, i+1 < n → IsCoprime (b i : ℤ) (prod a (i+1) : ℤ))
    (bound : ∀ i < n, |c i| < (R : ℤ))
    (zero : coeff c a b n = 0) : ∀ i < n, c i = 0 := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [coeff] at zero
    have bn := range_ n (by omega)
    have prev := (mul_eq_zero.mp zero).resolve_right (by omega)
    have last : c n = 0 := by
      cases n with
      | zero => simpa [prod, coeff] using prev
      | succ n =>
        have div : (b n : ℤ) ∣ c (n+1) * prod a (n+1) := by
          rw [eq_neg_of_add_eq_zero_right prev, coeff]
          exact dvd_neg.mpr (dvd_mul_left _ _)
        apply Samples.small_dvd ((cop n (by omega)).dvd_of_dvd_mul_right div)
        exact (bound _ (by omega)).trans_le (by exact_mod_cast range_ n (by omega))
    rw [last, zero_mul, add_zero] at prev
    intro i hi
    by_cases eq : i = n
    · exact eq ▸ last
    exact ih (fun j hj => range_ j (by omega)) (fun j hj => cop j (by omega))
      (fun j hj => bound j (by omega)) prev i (by omega)

theorem propagate {d R M m : ℕ} {c : ℕ → ℤ} {y : ℕ → ℕ → ℤ} {A B : ℕ → ℕ}
    (err : ∀ j < m, ∀ i < d,
      |(B j : ℤ) * y (j+1) i - A j * y j i| ≤ (M : ℤ))
    (small : ∀ j < m, d * R * M < B j)
    (bound : ∀ i < d, |c i| < (R : ℤ))
    (zero : value c (y 0) d = 0) : value c (y m) d = 0 := by
  induction m with
  | zero => exact zero
  | succ j ih =>
    have prev := ih (fun k hk => err k (by omega)) (fun k hk => small k (by omega))
    have step : |(B j : ℤ) * value c (y (j+1)) d - A j * value c (y j) d| ≤
        ((d*R*M : ℕ) : ℤ) := by
      rw [value, value, mul_sum, mul_sum, ← sum_sub_distrib, Nat.cast_mul,
        Nat.cast_mul, mul_assoc (d : ℤ)]
      apply Samples.abs_sum
      intro i hi
      rw [show (B j : ℤ) * (c i * y (j+1) i) - A j * (c i * y j i) =
        c i * (B j * y (j+1) i - A j * y j i) by ring, abs_mul]
      exact mul_le_mul (bound i hi).le (err j (by omega) i hi) (abs_nonneg _) (by positivity)
    rw [prev, mul_zero, sub_zero] at step
    have lt : ((d*R*M : ℕ) : ℤ) < (B j : ℤ) := by exact_mod_cast small j (by omega)
    have nz : (B j : ℤ) ≠ 0 := by omega
    exact (mul_eq_zero.mp (Samples.small_dvd (dvd_mul_right _ _) (step.trans_lt lt))).resolve_left nz

theorem delay {a b : ℕ → ℕ} {M d : ℕ} {y : ℕ → ℤ}
    (le : ∀ i < d, 1 ≤ b i ∧ b i ≤ a i)
    (err : ∀ i, i+1 < d → |(b i : ℤ) * y (i+1) - a i * y i| ≤ (M : ℤ))
    {i : ℕ} (lt : i < d) :
    |(prod b i : ℤ) * y i - prod a i * y 0| ≤ (i : ℤ) * M * prod a i := by
  induction i with
  | zero => simp [prod]
  | succ i ih =>
    have prev := ih (by omega)
    have p := prod_le (a := a) (b := b) (n := i) (fun t ht => (le t (by omega)).2)
    have ai : 1 ≤ a i := (le i (by omega)).1.trans (le i (by omega)).2
    have l : (prod b i : ℤ) ≤ prod a (i+1) := by
      exact_mod_cast p.trans (Nat.le_mul_of_pos_right _ ai)
    have id : (prod b (i+1) : ℤ) * y (i+1) - prod a (i+1) * y 0 =
        prod b i * ((b i : ℤ) * y (i+1) - a i * y i) +
        a i * ((prod b i : ℤ) * y i - prod a i * y 0) := by
      rw [prod, prod]
      push_cast
      ring
    rw [id]
    apply le_trans (abs_add_le _ _)
    rw [abs_mul, abs_mul (a i : ℤ), abs_of_nonneg (show 0 ≤ (prod b i : ℤ) by positivity),
      abs_of_nonneg (show 0 ≤ (a i : ℤ) by positivity)]
    apply le_trans (add_le_add (mul_le_mul l (err i lt) (abs_nonneg _) (by positivity))
      (mul_le_mul_of_nonneg_left prev (by positivity)))
    rw [prod]
    push_cast
    exact le_of_eq (by ring)

theorem late {a b : ℕ → ℕ} {R M d : ℕ} {y c : ℕ → ℤ}
    (le : ∀ i < d, 1 ≤ b i ∧ b i ≤ a i)
    (err : ∀ i, i+1 < d → |(b i : ℤ) * y (i+1) - a i * y i| ≤ (M : ℤ))
    (bound : ∀ i < d, |c i| < (R : ℤ)) {i : ℕ} (hi : i ≤ d) :
    |coeff c a b i * y 0 - prod b i * value c y i| ≤
      (i : ℤ)^2 * R * M * prod a i := by
  induction i with
  | zero => simp [coeff, value]
  | succ i ih =>
    have prev := ih (by omega)
    have diff := delay le err (show i < d from hi)
    rw [abs_sub_comm] at diff
    have id : coeff c a b (i+1) * y 0 - prod b (i+1) * value c y (i+1) =
        (b i : ℤ) * ((coeff c a b i * y 0 - prod b i * value c y i) +
              c i * ((prod a i : ℤ) * y 0 - prod b i * y i)) := by
      rw [coeff, prod, value, value, sum_range_succ]
      push_cast
      ring
    rw [id, abs_mul, abs_of_nonneg (show 0 ≤ (b i : ℤ) by positivity)]
    have p := abs_add_le (coeff c a b i * y 0 - prod b i * value c y i)
      (c i * ((prod a i : ℤ) * y 0 - prod b i * y i))
    rw [abs_mul (c i)] at p
    apply le_trans (mul_le_mul (by exact_mod_cast (le i hi).2 : (b i : ℤ) ≤ a i)
      (p.trans (add_le_add prev (mul_le_mul (bound i hi).le diff (abs_nonneg _) (by positivity))))
      (abs_nonneg _) (by positivity))
    rw [prod]
    push_cast
    have inc : (0 : ℤ) ≤ (i+1) * (R : ℤ) * M * prod a i * a i := by positivity
    linarith

/-- Finite rectangle obstruction. Only the first row, common
rational transfers between rows, and transfers along the last
row are needed. The final numerical bound uses a product including
the last numerator a(d-1), for which a(d-1) = b(d-1) = R is allowed. -/
theorem obstruction {d R M m Y : ℕ} {y : ℕ → ℕ → ℤ} {A B a b : ℕ → ℕ}
    (row : ∀ j < m, ∀ i < d,
      |(B j : ℤ) * y (j+1) i - A j * y j i| ≤ (M : ℤ))
    (small : ∀ j < m, d * R * M < B j)
    (rp : 0 < R)
    (size : 2*d*R*Y+1 < R^d)
    (bound : ∀ i < d, |y 0 i| ≤ (Y : ℤ))
    (le : ∀ i < d, R ≤ b i ∧ b i ≤ a i)
    (cop : ∀ i, i+1 < d → IsCoprime (b i : ℤ) (prod a (i+1) : ℤ))
    (last : ∀ i, i+1 < d → |(b i : ℤ) * y m (i+1) - a i * y m i| ≤ (M : ℤ)) :
    |y m 0| ≤ (d : ℤ)^2 * R * M * prod a d := by
  obtain ⟨c,cb,⟨i,hi,ne⟩,z⟩ := Samples.short_relation size bound
  have z' : value c (y 0) d = 0 := by simpa [value, Samples.val] using z
  have result := propagate row small cb z'
  have nz : coeff c a b d ≠ 0 := by
    intro bad
    exact ne (coeff_zero rp (fun i hi => (le i hi).1) cop cb bad i hi)
  have lower (i : ℕ) (hi : i < d) : 1 ≤ b i ∧ b i ≤ a i :=
    ⟨rp.trans_le (le i hi).1, (le i hi).2⟩
  have v := late lower last cb (i := d) le_rfl
  rw [result, mul_zero, sub_zero, abs_mul] at v
  apply le_trans _ v
  have pos : (1 : ℤ) ≤ |coeff c a b d| := by
    have := abs_pos.mpr nz
    omega
  exact le_mul_of_one_le_left (abs_nonneg _) pos

end Horizon.Rectangle
