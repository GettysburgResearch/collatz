import Gaps

/-!
Arithmetic for the common low-digit classes in PHASE.
x and y are the indices of odd integers 2x+1 and 2y+1.
-/
namespace Erasure

/-- Translate the high digits while keeping every gap unchanged. -/
theorem gaps_translate {x y : ℕ} {gs : List ℕ}
    (h : Gaps x gs y) (u : ℕ) :
    Gaps (x+2^gs.sum*u) gs (y+3^gs.length*u) := by
  induction gs generalizing x y u with
  | nil =>
    simp only [Gaps] at h ⊢
    simp [h]
  | cons g gs ih =>
    obtain ⟨z,hg,hz⟩ := h
    rw [Gaps, List.sum_cons, List.length_cons, pow_add, pow_succ]
    refine ⟨z+2^gs.sum*(3*u), ?_, ?_⟩
    · obtain ⟨hg0,eg⟩ := hg
      refine ⟨hg0,?_⟩
      calc
        _ = 3*(2*x+1)+1 + 2^g*(2*(2^gs.sum*(3*u))) := by ring
        _ = _ := by rw [eg]; ring
    · rw [mul_assoc]
      exact ih hz (3*u)

/-- Integer numerator bound for a composite gap map. -/
theorem gaps_size {x y : ℕ} {gs : List ℕ} (h : Gaps x gs y) :
    2^gs.sum*(2*y+1) ≤ 3^gs.length*(2*x+1 + 2^gs.sum) := by
  induction gs generalizing x y with
  | nil =>
    simp only [Gaps] at h
    simp [h]
  | cons g gs ih =>
    obtain ⟨z,⟨_,he⟩,hz⟩ := h
    rw [List.sum_cons,List.length_cons,pow_add,pow_succ,mul_assoc]
    refine le_trans (Nat.mul_le_mul_left (2^g) (ih hz)) ?_
    rw [mul_left_comm, mul_assoc (3^gs.length)]
    apply Nat.mul_le_mul_left
    have hp : 0 < 2^g * 2^gs.sum := by positivity
    rw [mul_add,← he]
    omega

/-- A common lift and a common small box for the low output. -/
theorem phase_box {x y m s k : ℕ} {gs : List ℕ} (h : Gaps x gs y)
    (hs : gs.sum = s) (hk : gs.length = k) (hm : s ≤ m)
    (hx : x < 2^m) :
    2*y+1 < 3^k*(3*2^(m-s)) ∧
    ∀ u, Gaps (x+2^m*u) gs (y+3^k*(2^(m-s)*u)) := by
  have e : 2^m = 2^s*2^(m-s) := by rw [←pow_add, Nat.add_sub_of_le hm]
  constructor
  · have j := gaps_size h
    rw [hs,hk] at j
    have hs' : 2^s ≤ 2^m := Nat.pow_le_pow_right (by decide) hm
    apply Nat.lt_of_mul_lt_mul_left (a := 2^s)
    calc
      _ ≤ _ := j
      _ < 3^k*(3*2^m) := Nat.mul_lt_mul_of_pos_left (by omega) (by positivity)
      _ = _ := by rw [e]; ring
  · intro u
    have j := gaps_translate h (2^(m-s)*u)
    rw [hs,hk,←mul_assoc,←e] at j
    exact j

/-- The saving in the number of groups, without rounding logs. -/
theorem phase_saving (s k : ℕ) (hs : 9*k ≤ 5*s) :
    (3^k)^5*2^k ≤ (2^s)^5 := by
  calc
    _ = (3^5*2)^k := by rw [mul_pow,←pow_mul,←pow_mul,mul_comm k 5]
    _ ≤ (2^9)^k := Nat.pow_le_pow_left (by decide) _
    _ ≤ _ := by
      rw [←pow_mul,←pow_mul,mul_comm s 5]
      exact Nat.pow_le_pow_right (by decide) hs

/-- Cross-multiplication for neighboring high-digit blocks. -/
theorem phase_cross (M u r s : ℕ) :
    (M*u+r)*(M*(u+1)+s)+M*s = (M*u+s)*(M*(u+1)+r)+M*r := by ring

#print axioms phase_box
#print axioms phase_saving
#print axioms phase_cross
end Erasure
