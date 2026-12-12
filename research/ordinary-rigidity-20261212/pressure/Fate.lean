import ParityWindow

/-!
# The sign deficit on every component except the one containing 1

All bounds are finite. Replacing a trajectory by a trajectory that meets
it changes the accumulated parity sign by a bounded quantity. Off the
standard component the fourth power of physical height gives a rational
linear deficit, including for an escape with no limiting frequency.
-/
noncomputable section
namespace OneDate
open OrdinaryWindow Finset
open scoped Classical

def avoid : Set ℕ := {x | ∀ n, run n x ≠ 1}

theorem avoid_inv : OrdinaryCharge.invariant avoid := by
  intro x _
  constructor
  · exact fun h n => h (n+1)
  intro h n
  cases n with
  | succ n => exact h n
  | zero =>
    change x ≠ 1
    intro hx
    subst x
    exact h 1 rfl

lemma forward (j x : ℕ) (hx : x ∈ avoid) : run j x ∈ avoid := by
  intro n
  rw [← OrdinaryHardy.run_add]
  exact hx (j+n)

def gain (x t : ℕ) := ∑ i ∈ range t, label i x

lemma gain_next (x t : ℕ) : gain x (t+1) = gain x t + label t x := by
  rw [gain, gain, sum_range_succ]

lemma gain_abs (x t : ℕ) : |gain x t| ≤ (t:ℝ) := by
  induction t with
  | zero => simp [gain]
  | succ t ih =>
    rw [gain_next, Nat.cast_add, Nat.cast_one]
    exact (abs_add_le _ _).trans (add_le_add ih (le_of_eq (label_abs t x)))

theorem delayed (x i t : ℕ) :
    gain x (i+t) = gain x i + gain (run i x) t := by
  induction t with
  | zero => simp [gain]
  | succ t ih =>
    rw [← Nat.add_assoc,gain_next,ih,gain_next,label,OrdinaryHardy.run_add]
    unfold label
    ring

theorem delayed_error (x i t : ℕ) :
    |gain x t - gain (run i x) t| ≤ 2 * (i:ℝ) := by
  have h := delayed x i t
  rw [Nat.add_comm] at h
  rw [delayed] at h
  have a := abs_le.mp (gain_abs x i)
  have b := abs_le.mp (gain_abs (run t x) i)
  apply abs_le.mpr
  constructor <;> linarith

lemma std (t : ℕ) : |gain 1 t| ≤ 1 := by
  have h : gain 1 t + gain 2 t = 0 ∧
      (gain 1 t = 0 ∨ gain 1 t = -1) := by
    induction t with
    | zero => simp [gain]
    | succ t ih =>
      rw [show t+1 = 1+t by omega, delayed, delayed 2]
      have h₁ : run 1 1 = 2 := rfl
      have h₂ : run 1 2 = 1 := rfl
      have a : gain 1 1 = -1 := by simp [gain,label,run,sign]
      have b : gain 2 1 = 1 := by simp [gain,label,run,sign]
      rw [h₁,h₂,a,b]
      rcases ih with ⟨u,h|h⟩
      · exact ⟨by linarith, Or.inr (by linarith)⟩
      · exact ⟨by linarith, Or.inl (by linarith)⟩
  rcases h.2 with h|h <;> rw [h] <;> norm_num

theorem good (x : ℕ) (hx : x ∉ avoid) :
    ∃ C : ℝ, ∀ t, |gain x t| ≤ C := by
  simp [avoid] at hx
  obtain ⟨i,hi⟩ := hx
  refine ⟨2*(i:ℝ)+1, fun t => ?_⟩
  have h := delayed_error x i t
  rw [hi] at h
  exact (abs_le.mpr (by
    have a := abs_le.mp h
    have b := abs_le.mp (std t)
    constructor <;> linarith))

lemma positive (n x : ℕ) (hx : 0 < x) : 0 < run n x :=
  OrdinaryHardy.positive_run x n hx

lemma one_bound (x : ℕ) (hp : 0 < x) (hx : x ≠ 1) :
    2^4 * (step x)^4 ≤ x^4 * 2^(7*(x%2)) := by
  by_cases h : x%2 = 0
  · rw [h, step, ite_eq_left h, ← mul_pow, Nat.mul_zero, pow_zero, mul_one]
    exact Nat.pow_le_pow_left (by omega) 4
  have e : x%2 = 1 := by omega
  have a : 3*(2*step x) ≤ 10*x := by unfold step; split <;> omega
  have b := Nat.pow_le_pow_left a 4
  rw [mul_pow, mul_pow, mul_pow] at b
  rw [e]
  norm_num at b ⊢
  omega

theorem product_bound (x n : ℕ) (hp : 0 < x) (hx : x ∈ avoid) :
    2^(4*n) * (run n x)^4 ≤ x^4 * 2^(7*grade n x) := by
  induction n generalizing x with
  | zero => simp [run,grade]
  | succ n ih =>
    have hs : 0 < step x := by unfold step; split <;> omega
    have hb := ih (step x) hs ((avoid_inv x hp).mp hx)
    have hc := one_bound x hp (hx 0)
    rw [run,grade, Nat.mul_add, Nat.mul_add, pow_add, pow_add, Nat.mul_one]
    calc
      _ = 2^4 * (2^(4*n) * (run n (step x))^4) := by ring
      _ ≤ 2^4 * ((step x)^4 * 2^(7*grade n (step x))) :=
          Nat.mul_le_mul_left _ hb
      _ = (2^4 * (step x)^4) * 2^(7*grade n (step x)) := by ring
      _ ≤ (x^4 * 2^(7*(x%2))) * 2^(7*grade n (step x)) :=
          Nat.mul_le_mul_right _ hc
      _ = _ := by ring

theorem grade_gain (x t : ℕ) : gain x t = (t:ℝ) - 2 * grade t x := by
  induction t generalizing x with
  | zero => simp [gain,grade]
  | succ t ih =>
    rw [show gain x (t+1) = gain x (1+t) by rw [Nat.add_comm], delayed, grade,
        show run 1 x = step x by rfl, ih]
    have h : gain x 1 = 1 - 2 * ((x % 2 : ℕ):ℝ) := by
      have e : x%2 = 0 ∨ x%2 = 1 := by omega
      rcases e with e|e <;> simp [gain,label,run,sign,e]; norm_num
    rw [h]
    push_cast
    ring

theorem bad (x t : ℕ) (hp : 0 < x) (hx : x ∈ avoid) :
    7 * gain x t ≤ 8*(x:ℝ) - t := by
  have h : (2:ℕ)^(4*t) ≤ 2^(4*x+7*grade t x) := by
    have hn := positive t x hp
    have he : x ≤ 2^x := Nat.lt_two_pow_self.le
    refine le_trans (Nat.le_mul_of_pos_right _ (show 0 < (run t x)^4 by positivity))
      ((product_bound x t hp hx).trans ?_)
    rw [pow_add, mul_comm 4 x, pow_mul 2 x 4]
    exact Nat.mul_le_mul_right _ (Nat.pow_le_pow_left he 4)
  have e : 4*t ≤ 4*x + 7*grade t x := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp h
  have e' : 4*(t:ℝ) ≤ 4*x + 7*grade t x := by exact_mod_cast e
  rw [grade_gain]
  linarith

def meet (x y : ℕ) : Prop := ∃ i j, run i x = run j y

lemma self (x : ℕ) : meet x x := ⟨0,0,rfl⟩

lemma swap {x y : ℕ} (h : meet x y) : meet y x := by
  obtain ⟨i,j,h⟩ := h
  exact ⟨j,i,h.symm⟩

lemma trans {x y z : ℕ} (h : meet x y) (k : meet y z) : meet x z := by
  obtain ⟨i,j,h⟩ := h
  obtain ⟨l,r,k⟩ := k
  refine ⟨i+l,r+j,?_⟩
  rw [OrdinaryHardy.run_add,h,← OrdinaryHardy.run_add, Nat.add_comm j l,
      OrdinaryHardy.run_add, k, ← OrdinaryHardy.run_add]

lemma exists_meet (x : ℕ) : ∃ y, meet x y := ⟨x,self x⟩

def key (x : ℕ) := Nat.find (exists_meet x)
theorem same (x : ℕ) : meet x (key x) := Nat.find_spec (exists_meet x)

lemma consistent {x y : ℕ} (h : meet x y) : key x = key y := by
  unfold key
  exact le_antisymm (Nat.find_min' (exists_meet x) (trans h (same y)))
    (Nat.find_min' (exists_meet y) (trans (swap h) (same x)))

theorem next_key (x : ℕ) : key x = key (step x) :=
  consistent ⟨1,0,rfl⟩

theorem key_sign (x : ℕ) (hp : 0 < x) : 0 < key x ∧ (x ∈ avoid ↔ key x ∈ avoid) := by
  obtain ⟨i,j,h⟩ := same x
  have he := positive i x hp
  rw [h] at he
  have hn : 0 < key x := by
    by_contra! hc
    have e := (OrdinaryHardy.run_bounds j (key x)).2
    simp only [Nat.eq_zero_of_le_zero hc, mul_zero] at e he
    omega
  exact ⟨hn, (OrdinaryCharge.restrict_class avoid avoid_inv i x hp).trans
    (by rw [h]; exact (OrdinaryCharge.restrict_class avoid avoid_inv j (key x) hn).symm)⟩

theorem representative_error (x : ℕ) :
    ∃ C : ℝ, ∀ t, |gain x t - gain (key x) t| ≤ C := by
  obtain ⟨i,j,h⟩ := same x
  refine ⟨2*(i:ℝ)+2*j, fun t => ?_⟩
  have a := abs_le.mp (delayed_error x i t)
  have b := abs_le.mp (delayed_error (key x) j t)
  rw [h] at a
  apply abs_le.mpr
  constructor <;> linarith

end OneDate

#print axioms OneDate.product_bound
#print axioms OneDate.bad
#print axioms OneDate.good
#print axioms OneDate.representative_error
#print axioms OneDate.key_sign

