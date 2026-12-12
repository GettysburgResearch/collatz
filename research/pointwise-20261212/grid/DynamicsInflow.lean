import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Exact multiplicative identities used in DYNAMICS_INFLOW.md.
For the tilt parameters, c and d stand for 2^a and (2/3)^a.
The exponential growth factor is (c + d) / 2.
-/
namespace DynamicsInflow
noncomputable section

def T (x : ℕ) := if x % 2 = 0 then x/2 else (3*x+1)/2

def slope (x : ℕ) : ℝ := if x % 2 = 0 then 1/2 else 3/2

def loss (x : ℕ) : ℝ := if x % 2 = 0 then 1 else 3*x / (3*x+1 : ℝ)

theorem step (x : ℕ) :
    slope x * x = loss x * (T x : ℝ) := by
  by_cases h : x % 2 = 0
  · have e : 2 * ((x / 2 : ℕ) : ℝ) = (x : ℝ) := by
      exact_mod_cast (show 2 * (x / 2) = x by omega)
    simp only [slope, T, loss, h, ite_true, one_mul]
    linarith
  · have e : 2 * (((3*x+1) / 2 : ℕ) : ℝ) = (3*x+1 : ℝ) := by
      exact_mod_cast (show 2 * ((3*x+1) / 2) = 3*x+1 by omega)
    simp only [slope, T, loss, ite_eq_right h]
    rw [show (((3*x+1) / 2 : ℕ) : ℝ) = (3*x+1 : ℝ) / 2 by linarith]
    have hp : (3*x + 1 : ℝ) ≠ 0 := by positivity
    field_simp

def cum (f : ℕ → ℝ) (x : ℕ) : ℕ → ℝ
  | 0 => 1
  | i + 1 => f (T^[i] x) * cum f x i

theorem prefix_derivative (x i : ℕ) :
    cum slope x i * x = cum loss x i * (T^[i] x : ℝ) := by
  induction i with
  | zero => simp [cum]
  | succ i ih =>
    simp only [cum, Function.iterate_succ_apply', mul_assoc]
    rw [ih]
    rw [mul_left_comm, step]
    ring

def bias (c d : ℝ) : ℝ := d / (c + d)
def growth (c d : ℝ) : ℝ := (c + d) / 2
def wrong (p : ℝ) (b : Bool) := if b then 1-p else p
def factor (c d : ℝ) (b : Bool) := if b then d else c

theorem wrong_weight (c d : ℝ) (h : c + d ≠ 0) (b : Bool) :
    wrong (bias c d) b = 1 - factor c d b / (2 * growth c d) := by
  cases b <;> simp only [bias, wrong, factor, growth, Bool.false_eq_true,
    ite_false, ite_true] <;> field_simp
  ring

theorem tilt (c d : ℝ) (h : c + d ≠ 0) (u v : ℕ) :
    ((1/2 : ℝ)^u * (1/2 : ℝ)^v) * (c^u * d^v) =
      (growth c d)^(u+v) * (1-bias c d)^u * (bias c d)^v := by
  have e : growth c d * (1-bias c d) = (1/2 : ℝ) * c := by
    unfold growth bias
    field_simp
    ring
  have o : growth c d * bias c d = (1/2 : ℝ) * d := by
    unfold growth bias
    field_simp
  calc
    _ = ((1/2 : ℝ) * c)^u * ((1/2 : ℝ) * d)^v := by
      simp only [mul_pow]
      ring
    _ = _ := by rw [← e, ← o, mul_pow, mul_pow, pow_add]; ring

theorem grade_ratio (c d : ℝ) (hc : c ≠ 0) (h : c + d ≠ 0) :
    bias c d / (1-bias c d) = d / c := by
  have e : 1-bias c d = c / (c + d) := by
    unfold bias
    field_simp
    ring
  rw [e]
  unfold bias
  field_simp

theorem adjacent_factors (c d : ℝ) (h : c + d ≠ 0) :
    growth c d * (1-bias c d) = c/2 ∧ growth c d * bias c d = d/2 := by
  unfold growth bias
  constructor <;> field_simp
  ring

#print axioms prefix_derivative
#print axioms wrong_weight
#print axioms tilt
#print axioms grade_ratio
#print axioms adjacent_factors

end
end DynamicsInflow
