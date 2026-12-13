import Landing

/-! Binary record and ternary tagPrefix computations used in RECORDS. -/
namespace Exchange

def tag (x i : ℤ) (t r : ℕ) := 2*i + 3^r * intercept x t

theorem tag_shift (q r t : ℕ) (x i w k : ℤ) (hq : grade 1 x t = q) :
    w + 2*i = 3^(q+r)*x + 2^t*k ↔
    w + tag x i t r = 2^t*(3^r * orbit 1 x t + k) := by
  have e := equation x t
  rw [hq] at e
  unfold tag
  rw [pow_add]
  constructor
  · intro h
    linear_combination h - (3:ℤ)^r * e
  · intro h
    linear_combination h + (3:ℤ)^r * e

theorem tag_legal (q r t : ℕ) (x i w y : ℤ)
    (hq : grade 1 x t = q) (h : w + tag x i t r = 2^t*y) :
    grade (3^(q+r)) (w+2*i) t = q ∧
    orbit (3^(q+r)) (w+2*i) t = 3^q*y := by
  let k := y - 3^r * orbit 1 x t
  have hk : 3^r * orbit 1 x t + k = y := by unfold k; ring
  rw [(tag_shift q r t x i w k hq).mpr (by rw [hk]; exact h)]
  obtain ⟨h₁, h₂⟩ := scaled _ x k (oddPower (q+r)) t
  refine ⟨h₁.trans hq, ?_⟩
  rw [h₂, hq, pow_add]
  linear_combination (3:ℤ)^q * hk

theorem tag_phase (p h q r t : ℕ) (x i : ℤ) (hb : p+h = q+r) :
    3^q * tag x i t r - 3^(p+h)*intercept x t = 2*3^q*i := by
  unfold tag
  rw [hb, pow_add]
  ring

def tagPrefix (M : ℤ) (P a : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | i+1 => M * tagPrefix M P a i + P i * a i

theorem prefix_eq (M : ℤ) (P Q a N : ℕ → ℤ) (t : ℕ)
    (start : P 0 = 1)
    (prod : ∀ i < t, P (i+1) = P i * Q i)
    (digit : ∀ i < t, M * N i = Q i * N (i+1) + a i) :
    M^t * N 0 = P t * N t + tagPrefix M P a t := by
  induction t with
  | zero => simp [tagPrefix, start]
  | succ t ih =>
    have h := ih (fun i hi => prod i (by omega)) (fun i hi => digit i (by omega))
    rw [pow_succ', tagPrefix, prod t (by omega)]
    linear_combination M*h + P t * digit t (by omega)

#print axioms tag_shift
#print axioms tag_legal
#print axioms tag_phase
#print axioms prefix_eq
end Exchange
