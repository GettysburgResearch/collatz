import Mathlib.Data.Int.ModEq
import Mathlib.Algebra.Ring.Int.Parity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Zify

namespace ContactGap

set_option maxHeartbeats 1000000

/-- The integer data produced by a meeting of triangles in Section 4 of
STRICT_TRIANGLES.md. The bound uses a rounded-up power of two. -/
structure Contact (n : ℕ) where
  k : ℕ
  K : ℤ
  D : ℤ
  scale : 3*n < 2*k
  oddK : Odd K
  oddD : Odd D
  boundK : |K| ≤ (2:ℤ)^(n/100+1)
  boundD : |D| ≤ (2:ℤ)^(n/100+1)
  div : (2:ℤ)^k ∣ 3^n * K - D

namespace Contact

variable {n m : ℕ}

def U (P : Contact n) : ℤ := 3^n * P.K

theorem congr (P : Contact n) : P.D ≡ P.U [ZMOD (2:ℤ)^P.k] :=
  Int.modEq_iff_dvd.mpr P.div

end Contact

private theorem cancel {c x : ℤ} (hc : Odd c) {k : ℕ}
    (hd : (2:ℤ)^k ∣ c*x) : (2:ℤ)^k ∣ x := by
  induction k generalizing x with
  | zero => simp
  | succ k ih =>
    have hx : (2:ℤ) ∣ c*x := by
      simpa only [pow_one] using (pow_dvd_pow _ (show 1 ≤ k+1 by omega)).trans hd
    have hx2 : (2:ℤ) ∣ x := by
      rw [Int.dvd_iff_emod_eq_zero, Int.mul_emod, Int.odd_iff.mp hc, one_mul,
        Int.emod_emod] at hx
      exact Int.dvd_of_emod_eq_zero hx
    obtain ⟨y, rfl⟩ := hx2
    rw [pow_succ', ← mul_assoc, mul_comm c, mul_assoc] at hd
    rw [pow_succ']
    exact mul_dvd_mul_left _ (ih (Int.dvd_of_mul_dvd_mul_left (by decide) hd))

private theorem linear {u d M : ℤ} (h : d ≡ u [ZMOD M]) (b : ℕ) :
    M^2 ∣ u^(b+1) - d^(b+1) - ((b:ℤ)+1)*d^b*(u-d) := by
  induction b with
  | zero => simp
  | succ b ih =>
    have h₂ : M^2 ∣ (u^(b+1)-d^(b+1))*(u-d) := by
      rw [sq]
      exact mul_dvd_mul (h.pow (b+1)).dvd h.dvd
    convert dvd_add (dvd_mul_of_dvd_left ih d) h₂ using 1
    push_cast
    ring

private theorem eq_small {x : ℤ} {k : ℕ} (hd : (2:ℤ)^k ∣ x) (hs : |x| < (2:ℤ)^k) :
    x = 0 := by
  apply Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd
  rw [Int.abs_eq_natAbs, ← Int.natAbs_of_nonneg (show 0 ≤ (2:ℤ)^k by positivity)] at hs
  exact_mod_cast hs

private theorem rounded {n m : ℕ} (h₁ : 5*n ≤ 4*m) (h₂ : m ≤ 6*n) :
    ∃ b, 1 ≤ b ∧ b ≤ 6 ∧ 2*(b*n-m) ≤ n ∧ 2*(m-b*n) ≤ n := by
  by_cases a₁ : 2*m ≤ 3*n
  · exact ⟨1, by omega⟩
  by_cases a₂ : 2*m ≤ 5*n
  · exact ⟨2, by omega⟩
  by_cases a₃ : 2*m ≤ 7*n
  · exact ⟨3, by omega⟩
  by_cases a₄ : 2*m ≤ 9*n
  · exact ⟨4, by omega⟩
  by_cases a₅ : 2*m ≤ 11*n
  · exact ⟨5, by omega⟩
  exact ⟨6, by omega⟩

private theorem tri_le (a : ℕ) :
    (3:ℤ)^a ≤ (2:ℤ)^(2*a) := by
  rw [pow_mul]
  exact pow_le_pow_left₀ (by decide) (by decide) _

private theorem tri_tight (n : ℕ) :
    (3:ℤ)^n ≤ (2:ℤ)^(5*(n/3+1)) := by
  calc
    _ ≤ (3:ℤ)^(3*(n/3+1)) := pow_le_pow_right₀ (by decide) (by omega)
    _ ≤ (2:ℤ)^(5*(n/3+1)) := by
      rw [pow_mul, pow_mul]
      exact pow_le_pow_left₀ (by decide) (by decide) _

private theorem small_product {n m a b : ℕ} {x y : ℤ}
    (ha : 2*a ≤ n) (hb : b ≤ 6)
    (hx : |x| ≤ (2:ℤ)^(n/100+1)) (hy : |y| ≤ (2:ℤ)^(m/100+1)) :
    |(3:ℤ)^a*x^b*y| ≤ (2:ℤ)^(n + 6*(n/100+1) + (m/100+1)) := by
  rw [abs_mul, abs_mul, abs_of_nonneg (show 0 ≤ (3:ℤ)^a by positivity), abs_pow]
  have hx' : |x|^b ≤ (2:ℤ)^(6*(n/100+1)) := by
    rw [mul_comm 6, pow_mul]
    exact (pow_le_pow_left₀ (abs_nonneg _) hx b).trans (pow_le_pow_right₀ (by
      have : (2:ℤ)^0 ≤ 2^(n/100+1) := pow_le_pow_right₀ (by decide) (by omega)
      simpa using this) hb)
  rw [pow_add, pow_add]
  exact mul_le_mul (mul_le_mul ((tri_le a).trans (pow_le_pow_right₀ (by decide) ha))
      hx' (by positivity) (by positivity)) hy (by positivity) (by positivity)

private theorem close {n m : ℕ} (P : Contact n) (Q : Contact m)
    (hn : 100 ≤ n) (hl : 5*n ≤ 4*m) (hu : m ≤ 6*n)
    {b a a' : ℕ} (hb : b ≤ 6) (ha : 2*a ≤ n) (ha' : 2*a' ≤ n)
    (hab : a+m = a'+n*b) :
    (2:ℤ)^Q.k ∣ P.U^b - P.D^b := by
  let A := (3:ℤ)^a * P.K^b
  let B := (3:ℤ)^a' * Q.K
  have hB : Odd B := Odd.mul (show Odd (3:ℤ) by decide).pow Q.oddK
  have he : A*Q.U = B*P.U^b := by
    unfold A B Contact.U
    rw [mul_pow, ← pow_mul]
    calc
      _ = (3:ℤ)^(a+m) * P.K^b * Q.K := by rw [pow_add]; ring
      _ = _ := by rw [hab, pow_add]; ring
  let k := min P.k Q.k
  have h₁ := (Q.congr.of_dvd (pow_dvd_pow _ (show k ≤ Q.k from min_le_right _ _))).mul_left A
  have h₂ := ((P.congr.of_dvd (pow_dvd_pow _ (show k ≤ P.k from min_le_left _ _))).pow b).mul_left B
  rw [he] at h₁
  have hd := (h₂.trans h₁.symm).dvd
  have hs : |A*Q.D - B*P.D^b| < (2:ℤ)^k := by
    apply lt_of_le_of_lt (abs_sub _ _)
    have hx := small_product ha hb P.boundK Q.boundD
    have hy := small_product ha' hb P.boundD Q.boundK
    have hy' : |B * P.D^b| ≤ (2:ℤ)^(n + 6*(n/100+1) + (m/100+1)) := by
      unfold B
      rw [mul_right_comm]
      exact hy
    apply lt_of_le_of_lt (add_le_add hx hy')
    rw [← two_mul, ← pow_succ']
    have hp := P.scale
    have hq := Q.scale
    exact pow_lt_pow_right₀ (by decide) (by unfold k; omega)
  have ez := sub_eq_zero.mp (eq_small hd hs)
  have hm := (Q.congr.mul_left A).dvd
  rw [he, ez, ← mul_sub] at hm
  exact cancel hB hm

private theorem small_difference {n m b : ℕ} (P : Contact n) (Q : Contact m)
    (hn : 100 ≤ n) (hl : 5*n ≤ 4*m) (hb : b ≤ 6) :
    |(b:ℤ)*(P.U-P.D)| < (2:ℤ)^min Q.k (2*P.k) := by
  let u := 5*(n/3+1) + (n/100+1)
  have hx : |P.U| ≤ (2:ℤ)^u := by
    unfold Contact.U u
    rw [abs_mul, abs_of_nonneg (show 0 ≤ (3:ℤ)^n by positivity), pow_add]
    exact mul_le_mul (tri_tight n) P.boundK (by positivity) (by positivity)
  have hy : |P.D| ≤ (2:ℤ)^u :=
    P.boundD.trans (pow_le_pow_right₀ (by decide) (by unfold u; omega))
  have hz : |P.U-P.D| ≤ (2:ℤ)^(u+1) := by
    rw [pow_succ', two_mul]
    exact (abs_sub _ _).trans (add_le_add hx hy)
  have hb' : |(b:ℤ)| ≤ (2:ℤ)^3 := by
    rw [abs_of_nonneg (by positivity)]
    norm_num
    omega
  rw [abs_mul]
  apply lt_of_le_of_lt (mul_le_mul hb' hz (by positivity) (by positivity))
  rw [← pow_add]
  have hp := P.scale
  have hq := Q.scale
  exact pow_lt_pow_right₀ (by decide) (by unfold u; omega)

private theorem nonzero {n : ℕ} (P : Contact n) (hn : 100 ≤ n) : P.U - P.D ≠ 0 := by
  have hk := Int.odd_iff.mp P.oddK
  have hK : 1 ≤ |P.K| := by
    rw [Int.abs_eq_natAbs]
    omega
  have hu : (3:ℤ)^n ≤ |P.U| := by
    unfold Contact.U
    rw [abs_mul, abs_of_nonneg (show 0 ≤ (3:ℤ)^n by positivity)]
    exact le_mul_of_one_le_right (by positivity) hK
  have hd : |P.D| < (3:ℤ)^n :=
    P.boundD.trans_lt ((pow_lt_pow_right₀ (show (1:ℤ)<2 by decide)
        (show n/100+1 < n by omega)).trans_le (pow_le_pow_left₀ (by decide) (by decide) _))
  exact sub_ne_zero.mpr (fun h => (hd.trans_le hu).ne (congrArg abs h.symm))

/-- The two-contact obstruction. No pair of integer approximations as in
Section 4 can occur at comparable, separated exponents. -/
theorem no_pair {n m : ℕ} (P : Contact n) (Q : Contact m)
    (hn : 100 ≤ n) (hl : 5*n ≤ 4*m) (hu : m ≤ 6*n) : False := by
  obtain ⟨b, hb, hb6, ha, ha'⟩ := rounded hl hu
  have hab : b*n-m + m = m-b*n + n*b := by rw [mul_comm n]; omega
  have hd := close P Q hn hl hu hb6 ha ha' hab
  obtain ⟨b, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show b ≠ 0 by omega)
  let j := min Q.k (2*P.k)
  have hj : (2:ℤ)^j ∣ P.U^(b+1)-P.D^(b+1) :=
    (pow_dvd_pow _ (min_le_left _ _)).trans hd
  have hg := linear P.congr b
  rw [← pow_mul, mul_comm P.k] at hg
  have ht := dvd_sub hj ((pow_dvd_pow _ (show j ≤ 2*P.k from min_le_right _ _)).trans hg)
  rw [sub_sub_cancel, mul_comm ((b:ℤ)+1), mul_assoc] at ht
  have hw : (2:ℤ)^j ∣ ((b+1:ℕ):ℤ)*(P.U-P.D) := by
    push_cast
    exact cancel P.oddD.pow ht
  have he := eq_small hw (small_difference P Q hn hl hb6)
  exact (mul_ne_zero (by positivity) (nonzero P hn)) he

end ContactGap

#print axioms ContactGap.no_pair
