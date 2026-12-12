import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! A reflection of the entire same-time preimage layer at the end
of a string of odd steps. All formulas are for signed integers.
The positive input and output domains follow from the hit bounds. -/
namespace OddRun

def step (a x : ℤ) := if x%2 = 0 then x/2 else (3*x+a)/2

def run (a : ℤ) : ℕ → ℤ → ℤ
  | 0, x => x
  | n+1, x => run a n (step a x)

def ev (a : ℤ) : ℕ → ℤ → ℕ
  | 0, _ => 0
  | n+1, x => (if x%2 = 0 then 1 else 0) + ev a n (step a x)

lemma one (a h y : ℤ) (ha : a%2 = 1) :
    (2*h-y)%2 = y%2 ∧
    step a (2*h-y) = (if y%2 = 0 then h else 3*h) - step (-a) y := by
  unfold step
  omega

theorem reflect (a : ℤ) (ha : a%2 = 1) (n : ℕ) (b y : ℤ) :
    ev a n (2^n*b-y) = ev (-a) n y ∧
    run a n (2^n*b-y) = 3^(n-ev (-a) n y)*b - run (-a) n y ∧
    ev (-a) n y ≤ n := by
  induction n generalizing b y with
  | zero => simp [run,ev]
  | succ n ih =>
    rw [pow_succ',mul_assoc,ev,ev,run,run]
    obtain ⟨h₁,h₂⟩ := one a (2^n*b) y ha
    rw [h₁,h₂]
    split
    · obtain ⟨h₃,h₄,h₅⟩ := ih b (step (-a) y)
      rw [show n+1-(1+ev (-a) n (step (-a) y)) = n-ev (-a) n (step (-a) y) by omega]
      exact ⟨by rw [h₃],h₄,by omega⟩
    · simp only [zero_add]
      obtain ⟨h₃,h₄,h₅⟩ := ih (3*b) (step (-a) y)
      rw [show (3:ℤ)*(2^n*b) = 2^n*(3*b) by ring, h₃,h₄,
        show n+1-ev (-a) n (step (-a) y) = (n-ev (-a) n (step (-a) y))+1 by omega,
        pow_succ]
      exact ⟨rfl,by ring,by omega⟩

lemma fixed (a : ℤ) (ha : a%2 = 1) (n : ℕ) :
    ev (-a) n a = 0 ∧ run (-a) n a = a := by
  induction n with
  | zero => simp [ev,run]
  | succ n ih =>
    have hs : step (-a) a = a := by unfold step; split <;> omega
    simp [ev,run,hs,ha,ih]

theorem bounds (a : ℤ) (ha : 0 < a) (n : ℕ) (y : ℤ) (h : run (-a) n y = a) :
    a ≤ y ∧ y ≤ 2^(ev (-a) n y)*a := by
  induction n generalizing y with
  | zero => simp [run] at h; simp [ev,h]
  | succ n ih =>
    obtain ⟨hl,hr⟩ := ih (step (-a) y) h
    rw [ev]
    unfold step at *
    split
    · rename_i he
      simp only [he,↓reduceIte] at hl hr ⊢
      rw [pow_add,pow_one,mul_assoc]
      omega
    · rename_i he
      simp only [he,↓reduceIte,zero_add] at hl hr ⊢
      omega

def level (n k : ℕ) (b y : ℤ) := 2^n*(3^k*b) - y

theorem flip (n k : ℕ) (b y : ℤ) :
    level n k b (level n k b y) = y := by unfold level; ring

theorem preimage (a : ℤ) (ha : a%2 = 1) (n k : ℕ) (b y : ℤ) :
    (ev a n (level n k b y) = k ∧
      run a n (level n k b y) = run a n (2^n*b-a)) ↔
    (ev (-a) n y = k ∧ run (-a) n y = a) := by
  obtain ⟨h₁,h₂,h₃⟩ := reflect a ha n (3^k*b) y
  obtain ⟨_,h₄,_⟩ := reflect a ha n b a
  obtain ⟨h₅,h₆⟩ := fixed a ha n
  unfold level
  rw [h₁,h₂,h₄,h₅,h₆,Nat.sub_zero]
  refine and_congr_right fun h => ?_
  rw [← h, ← mul_assoc, ← pow_add,Nat.sub_add_cancel h₃]
  omega

theorem positive (a : ℤ) (ha : 0 < a) (n k : ℕ) (b y : ℤ) (hb : a < 2^n*b)
    (hk : ev (-a) n y = k) (h : run (-a) n y = a) :
    0 < y ∧ 0 < level n k b y := by
  obtain ⟨hl,hr⟩ := bounds a ha n y h
  rw [hk] at hr
  have hp : (2:ℤ)^k ≤ 3^k := pow_le_pow_left₀ (by decide) (by decide) _
  have hu : y < 2^n*(3^k*b) :=
    calc
      y ≤ 2^k*a := hr
      _ ≤ 3^k*a := mul_le_mul_of_nonneg_right hp ha.le
      _ < 3^k*(2^n*b) := mul_lt_mul_of_pos_left hb (by positivity)
      _ = _ := by ring
  unfold level
  omega

lemma growth (y : ℤ) (hy : 1 < y) :
    2*y^3 ≤ 16^(if y%2 = 0 then 1 else 0 : ℕ)*(step (-1) y)^3 := by
  unfold step
  split
  · have h : y = 2*(y/2) := by omega
    simp only [pow_one]
    conv_lhs => rw [h]
    exact le_of_eq (by ring)
  · have h : 4*y ≤ 3*((3*y + -1)/2) := by omega
    have h' := pow_le_pow_left₀ (show 0 ≤ 4*y by omega) h 3
    simp only [pow_zero,one_mul]
    nlinarith only [h',show 0 ≤ y^3 by positivity]

theorem firstLength (n : ℕ) (y : ℤ) (h : run (-1) n y = 1)
    (first : ∀ j < n, run (-1) j y ≠ 1) :
    2^n*y^3 ≤ 16^(ev (-1) n y) := by
  induction n generalizing y with
  | zero => simp [run] at h; simp [h,ev]
  | succ n ih =>
    have hp := (bounds 1 (by decide) (n+1) y h).1
    have hn : y ≠ 1 := first 0 (by omega)
    have tail : ∀ j < n, run (-1) j (step (-1) y) ≠ 1 :=
      fun j hj => first (j+1) (by omega)
    specialize ih (step (-1) y) h tail
    rw [ev,pow_succ,pow_add]
    let c : ℕ := if y%2 = 0 then 1 else 0
    calc
      _ = 2^n*(2*y^3) := mul_assoc _ _ _
      _ ≤ 2^n*(16^c*(step (-1) y)^3) :=
        mul_le_mul_of_nonneg_left (growth y (by omega)) (by positivity)
      _ = 16^c*(2^n*(step (-1) y)^3) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left ih (by positivity)

theorem deadline (n : ℕ) (y : ℤ) (h : run (-1) n y = 1)
    (first : ∀ j < n, run (-1) j y ≠ 1) : n ≤ 4 * ev (-1) n y := by
  have hp := (bounds 1 (by decide) n y h).1
  have ht : (2:ℤ)^n ≤ 2^(4 * ev (-1) n y) := by
    rw [pow_mul,show (2:ℤ)^4 = 16 by decide]
    have hu : (1:ℤ) ≤ y^3 := one_le_pow₀ hp
    exact (le_mul_of_one_le_right (by positivity) hu).trans (firstLength n y h first)
  exact (pow_le_pow_iff_right₀ (show (1:ℤ) < 2 by decide)).mp ht


lemma signedGrowth (y : ℤ) (hy : y ≠ 1) :
    2*|y|^3 ≤ 16^(if y%2 = 0 then 1 else 0 : ℕ)*|step (-1) y|^3 := by
  by_cases hp : 0 < y
  · have hh : 0 ≤ step (-1) y := by unfold step; split <;> omega
    rw [abs_of_pos hp,abs_of_nonneg hh]
    exact growth y (by omega)
  have hn : step (-1) y ≤ 0 := by unfold step; split <;> omega
  rw [abs_of_nonpos (by omega : y ≤ 0),abs_of_nonpos hn]
  unfold step
  split
  · have h : y = 2*(y/2) := by omega
    simp only [pow_one]
    conv_lhs => rw [h]
    exact le_of_eq (by ring)
  · have h : 4*(-y) ≤ 3*(-((3*y + -1)/2)) := by omega
    have h' := pow_le_pow_left₀ (show 0 ≤ 4*(-y) by omega) h 3
    simp only [pow_zero,one_mul]
    have h₀ : 0 ≤ -y := by omega
    nlinarith only [h',show 0 ≤ (-y)^3 by positivity]

theorem miss (n : ℕ) (y : ℤ) (h : run (-1) n y ≠ 1) :
    2^n*|y|^3 ≤ 16^(ev (-1) n y)*|run (-1) n y|^3 := by
  induction n generalizing y with
  | zero => simp [run,ev]
  | succ n ih =>
    have hn : y ≠ 1 := by
      rintro rfl
      exact h (fixed 1 (by decide) (n+1)).2
    specialize ih (step (-1) y) h
    rw [ev,run,pow_succ,pow_add,mul_assoc]
    let c : ℕ := if y%2 = 0 then 1 else 0
    calc
      _ ≤ 2^n*(16^c*|step (-1) y|^3) :=
        mul_le_mul_of_nonneg_left (signedGrowth y hn) (by positivity)
      _ = 16^c*(2^n*|step (-1) y|^3) := by ring
      _ ≤ _ := (mul_le_mul_of_nonneg_left ih (show 0 ≤ (16:ℤ)^c by positivity)).trans_eq
        (mul_assoc _ _ _).symm

lemma zeroEv (n : ℕ) : ev (-1) n 0 = n := by
  induction n with
  | zero => simp [ev]
  | succ n ih =>
    have h : step (-1) 0 = 0 := by decide
    simp [ev,h,ih,add_comm]

theorem capture {n k : ℕ} {y : ℤ}
    (hn : 12*k+12 ≤ n) (hk : ev (-1) n y ≤ k)
    (hu : |run (-1) n y| ≤ 4*3^k) : run (-1) n y = 1 := by
  by_contra hh
  have hy : y ≠ 0 := by
    rintro rfl
    rw [zeroEv] at hk
    omega
  have hp : (1:ℤ) ≤ |y| := by exact Int.add_one_le_of_lt (abs_pos.mpr hy)
  have hl : (2:ℤ)^(12*k+12) ≤ 16^k*(4*3^k)^3 :=
    calc
      _ ≤ (2:ℤ)^n := pow_le_pow_right₀ (by decide) hn
      _ ≤ 2^n*|y|^3 := le_mul_of_one_le_right (by positivity) (one_le_pow₀ hp)
      _ ≤ _ := miss n y hh
      _ ≤ _ := mul_le_mul (pow_le_pow_right₀ (by decide) hk)
        (pow_le_pow_left₀ (abs_nonneg _) hu 3) (by positivity) (by positivity)
  rw [pow_add,pow_mul,mul_pow,← pow_mul (3:ℤ) k 3,Nat.mul_comm k 3,pow_mul] at hl
  have hq := pow_le_pow_left₀ (show (0:ℤ) ≤ 16*3^3 by decide)
    (show (16:ℤ)*3^3 ≤ 2^12 by decide) k
  have hv : (0:ℤ) < (2^12:ℤ)^k := by positivity
  rw [mul_pow] at hq
  linarith only [hl,hq,hv]

#print axioms reflect
#print axioms preimage
#print axioms positive
#print axioms deadline
#print axioms capture
end OddRun
