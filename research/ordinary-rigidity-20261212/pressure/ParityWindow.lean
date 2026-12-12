import Charge

/-!
# A telescoping estimate for one parity observation

The test at physical date n is a single sum up to 2^n. Anti-periodicity
allows a uniform enlargement to an arbitrary cutoff above 2^n. A choice of
three consecutive slices then converts the difference in dates to the
logarithmic seed, with an exponentially small error.
-/
noncomputable section
namespace OneDate

open Finset OrdinaryWindow OrdinaryCharge
open OrdinaryHardy (b Tail mass)

def sign (x : ℕ) : ℝ := if x % 2 = 0 then 1 else -1
def label (j x : ℕ) : ℝ := sign (run j x)
def term (j x : ℕ) : ℝ := label j x / (x : ℝ)
def obs (j m : ℕ) := total (term j) m
def trace (j : ℕ) := obs j (2^j)
def score (j m : ℕ) := total (fun x => b x * label j x) m
def base (j : ℕ) := obs j (4^j)

lemma sign_abs (x : ℕ) : |sign x| = 1 := by
  unfold sign
  split <;> norm_num

lemma label_abs (j x : ℕ) : |label j x| = 1 := sign_abs _

theorem flip (j x : ℕ) : label j (x + 2^j) = -label j x := by
  have h := (OrdinaryWindow.lift j x 1).2.2
  simp only [mul_one] at h
  have ho : ∀ r : ℕ, 3^r % 2 = 1 := by
    intro r
    induction r with
    | zero => rfl
    | succ r ih => rw [pow_succ, Nat.mul_mod, ih]
  unfold label sign
  rw [h]
  have hh := ho (grade j x)
  split <;> split <;> first | omega | norm_num

def cost (x : ℕ) := 1 / (x:ℝ)
def Hm (n : ℕ) := total cost n

lemma mass_window (p r : ℕ) (hr : 0 < r) :
    Hm (r+p) - Hm r ≤ (p:ℝ) / r := by
  induction p with
  | zero => simp
  | succ p ih =>
    have h : cost (r+p+1) ≤ (1:ℝ) / r :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast (show r ≤ r+p+1 by omega))
    unfold Hm at *
    rw [← Nat.add_assoc, more]
    push_cast
    rw [add_div]
    linarith

lemma obs_abs (j r p : ℕ) :
    |obs j (r+p) - obs j r| ≤ Hm (r+p) - Hm r := by
  induction p with
  | zero => simp
  | succ p ih =>
    unfold obs Hm at *
    rw [← Nat.add_assoc, more, more cost,
        show total (term j) (r+p) + term j (r+p+1) - total (term j) r =
        (total (term j) (r+p) - total (term j) r) + term j (r+p+1) by ring]
    have h : |term j (r+p+1)| = cost (r+p+1) := by
      rw [term, cost, abs_div, label_abs, abs_of_nonneg (Nat.cast_nonneg _)]
    exact (abs_add_le _ _).trans (by linarith)

lemma shift_abs (j r m : ℕ) (_hr : 0 < r) (hm : r ≤ m) :
    |(obs j m - obs j r) + (obs j (m+2^j) - obs j (r+2^j))| ≤
     (Hm (r+2^j)-Hm r) - (Hm (m+2^j)-Hm m) := by
  induction m, hm using Nat.le_induction with
  | base => simp
  | succ m hm ih =>
    have he : |term j (m+1) + term j (m+1+2^j)| =
        cost (m+1) - cost (m+1+2^j) := by
      unfold term
      rw [flip, neg_div, ← sub_eq_add_neg,
          show label j (m+1) / ((m+1:ℕ):ℝ) - label j (m+1) / ((m+1+2^j:ℕ):ℝ) =
            label j (m+1) * (cost (m+1) - cost (m+1+2^j)) by unfold cost; ring,
          abs_mul, label_abs, one_mul, abs_of_nonneg]
      exact sub_nonneg.mpr (one_div_le_one_div_of_le (by positivity)
        (by exact_mod_cast (show m+1 ≤ m+1+2^j from Nat.le_add_right _ _)))
    have e := abs_add_le ((obs j m - obs j r) + (obs j (m+2^j) - obs j (r+2^j)))
      (term j (m+1) + term j (m+1+2^j))
    rw [he] at e
    rw [show m+1+2^j = m+2^j+1 by omega] at e ⊢
    unfold obs Hm at *
    rw [more,more (term j) (m+2^j), more cost (m+2^j), more cost m]
    refine le_trans (le_of_eq ?_) (e.trans ?_)
    · congr 1
      ring
    · linarith

theorem enlarge (j r m : ℕ) (hr : 0 < r) (hm : r ≤ m) :
    |obs j m - obs j r| ≤ ((2^j : ℕ) : ℝ) / r := by
  have h₁ := abs_le.mp (shift_abs j r m hr hm)
  have h₂ := abs_le.mp (obs_abs j m (2^j))
  have h₃ := abs_le.mp (obs_abs j r (2^j))
  have h₄ := mass_window (2^j) r hr
  apply abs_le.mpr
  constructor <;> linarith

lemma two_four (n : ℕ) : 2^n ≤ (4:ℕ)^n :=
  Nat.pow_le_pow_left (by decide) n

theorem bounded_change (j : ℕ) : |trace j - base j| ≤ 1 := by
  rw [trace, base, abs_sub_comm]
  refine (enlarge j (2^j) (4^j) (by positivity) (two_four j)).trans_eq ?_
  exact div_self (by positivity)

theorem identity (j n : ℕ) :
    2 * score j (3*n) = 2*obs (j+1) (2*n) - obs j n - obs j (3*n) := by
  induction n with
  | zero => simp [score,obs,total]
  | succ n ih =>
    have he : 2 * term (j+1) (2*n+2) = term j (n+1) := by
      have e : label (j+1) (2*n+2) = label j (n+1) := by
        rw [label, run, show step (2*n+2) = n+1 by unfold step; split <;> omega]
        rfl
      unfold term
      rw [e]
      push_cast
      rw [show (2:ℝ)*n+2 = 2*(n+1) by ring]
      field_simp
    have hs : ∀ i, i % 3 ≠ 2 → 2 * (b i * label j i) = -term j i := by
      intro i hi
      rw [b, ite_eq_right hi, term]
      ring
    have h2 : 2 * (b (3*n+2) * label j (3*n+2)) =
        2 * term (j+1) (2*n+1) - term j (3*n+2) := by
      have e : label (j+1) (2*n+1) = label j (3*n+2) := by
        rw [label, run, show step (2*n+1) = 3*n+2 by unfold step; split <;> omega]
        rfl
      unfold term
      rw [e, b, ite_eq_left (show (3*n+2)%3 = 2 by omega)]
      push_cast
      rw [show (2:ℝ) * (3*n+2)-1 = 3*(2*n+1) by ring]
      field_simp
    have h1 := hs (3*n+1) (by omega)
    have h3 := hs (3*n+3) (by omega)
    unfold obs score at *
    rw [show 3*(n+1) = 3*n+3 by omega, show 2*(n+1)=2*n+2 by omega]
    simp only [show 3*n+3 = (3*n+2)+1 by rfl, show 3*n+2 = (3*n+1)+1 by rfl,
               show 2*n+2 = (2*n+1)+1 by rfl, more]
    linarith

theorem step_err (j : ℕ) :
    |base (j+1) - base j - score j (3*4^j)| ≤ 2 * (1/2:ℝ)^j := by
  have u := abs_le.mp (enlarge (j+1) (2*4^j) (4^(j+1)) (by positivity)
    (by rw [pow_succ]; omega))
  have v := abs_le.mp (enlarge j (4^j) (3*4^j) (by positivity) (by omega))
  have e : ((2:ℝ)^(j+1))/(2*4^j) = (1/2:ℝ)^j := by
    rw [pow_succ, div_pow, show (4:ℝ)^j = (2:ℝ)^j * 2^j by rw [← mul_pow]; norm_num,
        one_pow]
    field_simp
  have f : ((2:ℝ)^j)/(4^j) = (1/2:ℝ)^j := by
    rw [← div_pow, show (2:ℝ)/4 = 1/2 by norm_num]
  push_cast at u v
  rw [e] at u
  rw [f] at v
  have h := identity j (4^j)
  rw [base, base]
  apply abs_le.mpr
  constructor <;> linarith
end OneDate

#print axioms OneDate.flip
#print axioms OneDate.enlarge
#print axioms OneDate.bounded_change
#print axioms OneDate.identity
#print axioms OneDate.step_err

