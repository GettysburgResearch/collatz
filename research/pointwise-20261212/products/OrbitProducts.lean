import LogMoments

/-!
Apply LogMoments.lower to actual integer trajectories. A selection is
allowed one state for each distinct positive odd count already reached.
-/
namespace OrbitProducts
open Finset

def T (z : ℕ) := if z%2=0 then z/2 else (3*z+1)/2

def Q (x : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => if x j%2=0 then Q x j else Q x j+1

def carry (x : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => if x j%2=0 then carry x j else 3*carry x j+2^j

lemma mono (x : ℕ → ℕ) : Monotone (Q x) := by
  apply monotone_nat_of_le_succ
  intro n
  rw [Q]
  split <;> omega

lemma coprime (x : ℕ → ℕ) (j : ℕ) (h : 0 < Q x j) :
    Nat.Coprime 3 (carry x j) := by
  induction j with
  | zero => simp [Q] at h
  | succ j ih =>
    rw [carry]
    split
    next he => exact ih (by simpa [Q,he] using h)
    next =>
      apply Nat.Coprime.symm
      rw [Nat.coprime_mul_left_add_left]
      exact (show Nat.Coprime 2 3 by decide).pow_left _

lemma size (x : ℕ → ℕ) (j : ℕ) : carry x j + 2^j ≤ 3^j := by
  induction j with
  | zero => simp [carry]
  | succ j ih =>
    rw [carry, pow_succ, pow_succ]
    split <;> omega

lemma scaled (x : ℕ → ℕ) (j n : ℕ) (h : j ≤ n) :
    3^(Q x n-Q x j)*carry x j ≤ carry x n := by
  induction n,h using Nat.le_induction with
  | base => simp
  | succ i hi ih =>
    have hm := mono x hi
    rw [Q,carry]
    split
    · exact ih
    · rw [show Q x i + 1 - Q x j = Q x i - Q x j + 1 by omega, pow_succ]
      linarith only [ih, Nat.zero_le (2^i)]

lemma affine (x : ℕ → ℕ) (n : ℕ) (hx : ∀ j < n, x (j+1) = T (x j)) :
    2^n*x n = 3^(Q x n)*x 0 + carry x n := by
  induction n with
  | zero => simp [Q,carry]
  | succ j ih =>
    specialize ih fun t ht => hx t (by omega)
    rw [Q, carry, pow_succ, mul_assoc, hx j (by omega)]
    unfold T
    split
    next he =>
      rw [show 2*(x j/2)=x j by omega, ih]
    next he =>
      rw [show 2*((3*x j+1)/2)=3*x j+1 by omega,pow_succ]
      linarith

lemma relative (x : ℕ → ℕ) (n S : ℕ) (hs : n ≤ S) (h0 : 0<S)
    (hx : ∀ j < n, x (j+1) = T (x j)) (hf : ∀ j<n, S ≤ x j) :
    S * carry x n ≤ n * (3^(Q x n)*x 0) := by
  induction n with
  | zero => simp [carry]
  | succ j ih =>
    have hh : ∀ t < j, x (t+1) = T (x t) := fun t ht => hx t (by omega)
    specialize ih (by omega) hh fun t ht => hf t (by omega)
    have hc : carry x j ≤ 3^(Q x j)*x 0 := Nat.le_of_mul_le_mul_left
      (ih.trans (Nat.mul_le_mul_right _ (by omega : j ≤ S))) h0
    have hd := Nat.mul_le_mul_left (2^j) (hf j (by omega))
    rw [affine x j hh] at hd
    rw [Q, carry]
    split
    · rw [add_mul, one_mul]
      omega
    · rw [pow_succ]
      linarith only [ih,hd,hc,Nat.zero_le (3^(Q x j)*x 0)]


def denom (x : ℕ → ℕ) (n : ℕ) : ℕ := 3^(Q x n)*x 0

def coeff (x : ℕ → ℕ) (n j : ℕ) : ℤ :=
  -((3^(Q x n-Q x j)*carry x j:ℕ):ℤ)

lemma coeff_eq (x : ℕ → ℕ) (n j : ℕ) :
    |(coeff x n j:ℝ)| = (3^(Q x n-Q x j)*carry x j:ℕ) := by
  simp only [coeff,Int.cast_neg, Int.cast_natCast, abs_neg, Nat.abs_cast]

lemma factor (x : ℕ → ℕ) (n j : ℕ) (hx : ∀ i<n, x (i+1)=T (x i))
    (h0 : 0 < x 0) (hj : j ≤ n) :
    1 - (coeff x n j:ℝ)/(denom x n:ℝ) =
     ((2:ℝ)^j*x j)/(3^(Q x j)*x 0) := by
  have ha := affine x j (fun i hi => hx i (by omega))
  have ha' : (2:ℝ)^j*x j = 3^(Q x j)*x 0 + carry x j := by exact_mod_cast ha
  have hp : (3:ℝ)^Q x n = 3^(Q x n-Q x j) * 3^(Q x j) :=
    (pow_sub_mul_pow _ (mono x hj)).symm
  unfold coeff denom
  push_cast
  rw [ha',hp]
  field_simp
  ring

/-- A finite lower bound for a nontrivial logarithmic form on a shortcut path. -/
theorem gap (x : ℕ → ℕ) (n t S : ℕ) (I : Finset ℕ) (e : ℕ → ℤ)
    (hx : ∀ i<n, x (i+1) = T (x i)) (hf : ∀ i≤n, S ≤ x i)
    (hs : 0<S) (hn : 2*n≤S) (ht : 0<t)
    (hi : ∀ i ∈ I, i≤n ∧ 0<Q x i)
    (hq : Set.InjOn (Q x) ↑I)
    (hm : ∀ i ∈ I, (e i).natAbs < 3^t) (hne : ∃ i ∈ I, e i ≠ 0)
    (cost : 4 * (∑ i ∈ I, (e i).natAbs) * (3^n)^t * n * t ≤ S) :
    1/2 ≤ |∑ i ∈ I, (e i:ℝ) * Real.log (((2:ℝ)^i*x i) / (3^(Q x i)*x 0))| *
       ((denom x n:ℝ)^t*t) := by
  have hp : 0 < x 0 := hs.trans_le (hf 0 (Nat.zero_le n))
  have hd : 0 < denom x n := by unfold denom; positivity
  have id : (∑ i ∈ I, (e i:ℝ)*Real.log (((2:ℝ)^i*x i) / (3^(Q x i)*x 0))) =
      LogMoments.form I e (coeff x n) (denom x n) := by
    unfold LogMoments.form
    apply sum_congr rfl
    exact fun i hi' => by rw [factor x n i hx hp (hi i hi').1]
  rw [id]
  refine LogMoments.lower I e (coeff x n) (fun j => -(carry x j:ℤ))
    (fun j => Q x n-Q x j) _ ((3:ℝ)^n) ((n:ℝ)/S) t ht ?_ ?_ ?_ ?_ ?_ hm hne ?_ ?_ ?_ ?_
  · exact_mod_cast hd
  · exact one_le_pow₀ (by norm_num : (1:ℝ) ≤ 3)
  · intro i _
    simp [coeff]
  · intro i hi'
    rw [Int.natAbs_neg, Int.natAbs_natCast]
    exact coprime x i (hi i hi').2
  · intro i hi' j hj' he
    have h1 := mono x (hi i hi').1
    have h2 := mono x (hi j hj').1
    exact hq hi' hj' (by dsimp only at he; omega)
  · intro i hi'
    rw [abs_div, coeff_eq, Nat.abs_cast]
    apply (div_le_div_iff₀ (by positivity : (0:ℝ) < denom x n)
      (by positivity : (0:ℝ) < S)).mpr
    have hr := relative x n S (by omega) hs hx (fun i h => hf i h.le)
    have h1 := (Nat.mul_le_mul_left S (scaled x i n (hi i hi').1)).trans hr
    rw [mul_comm _ (S:ℝ)]
    exact_mod_cast h1
  · rw [div_le_div_iff₀ (by positivity : (0:ℝ)<S) (by norm_num : (0:ℝ)<2),one_mul,mul_comm]
    exact_mod_cast hn
  · intro i hi'
    rw [coeff_eq]
    exact_mod_cast (scaled x i n (hi i hi').1).trans
      ((Nat.le_add_right _ _).trans (size x n))
  · have hs' : 0 < (S:ℝ) := by positivity
    have hc : 4*(∑ i ∈ I, |(e i:ℝ)|)*((3:ℝ)^n)^t*n*t ≤ S := by
      have hv (i : ℕ) : |(e i:ℝ)| = ((e i).natAbs:ℝ) := by
        rw [←Int.cast_abs,←Int.natCast_natAbs, Int.cast_natCast]
      simp_rw [hv]
      exact_mod_cast cost
    field_simp
    linarith only [hc]

#print axioms affine
#print axioms gap

end OrbitProducts
