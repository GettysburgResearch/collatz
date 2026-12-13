import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Ternary carries for a pair of inputs separated by a power of three.
Reducing a quotient increment modulo three gives the increment
of the corresponding ternary digit. -/
namespace TernaryCarry

def inc (x s i : ℕ) := (x+s) / 3^i - x / 3^i

lemma low {v i : ℕ} (h : 3^i ∣ v) (x s : ℕ) : inc (x+v) s i = inc x s i := by
  obtain ⟨t,rfl⟩ := h
  have hp : 0 < 3^i := by exact Nat.pow_pos (by omega)
  unfold inc
  rw [Nat.add_right_comm x _ s, Nat.add_mul_div_left _ _ hp, Nat.add_mul_div_left _ _ hp]
  omega

lemma flat {x i : ℕ} (h : ¬3^i ∣ x+1) : inc x 1 i = 0 := by
  unfold inc
  rw [Nat.succ_div, ite_eq_right h]
  omega

lemma through {x s k u : ℕ} (a : x / 3^k = u) (b : (x+s) / 3^k = u+1) (j : ℕ) :
    inc x s (k+j) = inc u 1 j := by
  unfold inc
  rw [pow_add, ← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul, a, b]

theorem isolate (A k : ℕ) (hs : A ≥ 2) (hp : 2*A < 3^k)
    (hu : ¬3 ∣ A) (hr : ¬A ∣ 3^(k+1)) :
    let w := 3^(k+1) / A
    let v := w + 3^k
    (∀ i, inc w 1 i = inc v 1 i) ∧
    (∀ i, inc (A*w) A i = inc (A*v) A i + if i=k+1 then 1 else 0) := by
  let w := 3^(k+1) / A
  let v := w + 3^k
  have hx : 3^(k+1) = 3*3^k := by rw [pow_succ, Nat.mul_comm]
  have h1 : A*w < 3*3^k := by
    have he : A*w ≠ 3^(k+1) := fun h => hr ⟨w,h.symm⟩
    rw [← hx]
    exact lt_of_le_of_ne (Nat.mul_div_le _ _) he
  have h2 : 3*3^k < A*w + A := by
    rw [← hx, ← Nat.mul_succ]
    exact Nat.lt_mul_div_succ _ (by omega)
  have hn : ¬3^k ∣ w+1 := by
    intro hd
    have ha : 3^k ∣ A*w + A := by rw [← Nat.mul_succ]; exact dvd_mul_of_dvd_right hd _
    have hb := Nat.dvd_sub ha (show 3^k ∣ 3*3^k from dvd_mul_left _ _)
    have hc := Nat.le_of_dvd (by omega) hb
    omega
  have hnv : ¬3^k ∣ v+1 := by
    change ¬3^k ∣ w + 3^k + 1
    rw [Nat.add_right_comm w, ← Nat.dvd_add_iff_left (dvd_refl _)]
    exact hn
  have hz : 0 < 3^k := by omega
  constructor
  · intro i
    by_cases hi : i ≤ k
    · exact (low (Nat.pow_dvd_pow 3 hi) w 1).symm
    · have ht := Nat.pow_dvd_pow 3 (show k ≤ i by omega)
      exact (flat (x:=w) (i:=i) fun d => hn (ht.trans d)).trans
        (flat (x:=v) (i:=i) fun d => hnv (ht.trans d)).symm
  · intro i
    change inc (A*w) A i = inc (A*v) A i + _
    by_cases hi : i ≤ k
    · have e : A*v = A*w+A*3^k := Nat.mul_add _ _ _
      rw [ite_eq_right (show i ≠ k+1 by omega), add_zero, e]
      exact (low (dvd_mul_of_dvd_right (Nat.pow_dvd_pow 3 hi) A) _ _).symm
    · have hl : A*w / 3^k = 2 := Nat.div_eq_of_lt_le (by omega) (by omega)
      have hh : (A*w+A) / 3^k = 2+1 := Nat.div_eq_of_lt_le (by omega) (by omega)
      have e : A*v = A*w+A*3^k := Nat.mul_add _ _ _
      have vl : A*v / 3^k = 2+A := by rw [e, Nat.add_mul_div_right _ _ hz, hl]
      have vh : (A*v+A) / 3^k = 2+A+1 := by
        rw [e, Nat.add_right_comm (A*w), Nat.add_mul_div_right _ _ hz, hh]
        omega
      obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le (show k ≤ i by omega)
      rw [through hl hh, through vl vh]
      have hj : 1 ≤ j := by omega
      have h3 : 3 ∣ 3^j := by simpa using Nat.pow_dvd_pow 3 hj
      have hv : ¬3^j ∣ 2+A+1 := by
        intro hd
        have h := h3.trans hd
        omega
      rw [flat hv, zero_add]
      by_cases h : j = 1
      · subst j
        rw [ite_eq_left rfl]
        decide
      · rw [ite_eq_right (show k+j ≠ k+1 by omega)]
        apply flat
        have h9 : 9 ∣ 3^j := Nat.pow_dvd_pow 3 (show 2 ≤ j by omega)
        intro hd
        have h' := h9.trans hd
        omega

end TernaryCarry
