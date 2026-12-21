import synchronous.Gain

/-! Ordinary counterexamples force linearly many distinct, separated
frequencies. No assertion of cancellation or convergence. -/
open IncomingClock Synchronous Finset

namespace RecordTest

def Avoids (x : ℕ) := 0 < x ∧ ∀ n, E n x ≠ 1

theorem stays {x : ℕ} (h : Avoids x) (n : ℕ) : Avoids (E n x) :=
  ⟨epos _ h.1, fun i => by rw [← (splitClock n i x).1]; exact h.2 _⟩

theorem floorSeven {x : ℕ} (h : Avoids x) : 7 ≤ x := by
  have hp := h.1
  by_contra! small
  rcases (show x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 5 ∨ x = 6 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl
  · exact h.2 0 rfl
  · exact h.2 1 rfl
  · exact h.2 5 rfl
  · exact h.2 2 rfl
  · exact h.2 4 rfl
  · exact h.2 6 rfl

theorem singleStep {x : ℕ} (hx : 7 ≤ x) :
    2^3 * T x ^ 3 ≤ x^3 * 2^(5*(x%2)) := by
  have he : x % 2 = 0 ∨ x % 2 = 1 := by omega
  rw [← mul_pow]
  unfold T
  rcases he with he|he
  · rw [if_pos he, he, mul_zero, pow_zero, mul_one]
    exact Nat.pow_le_pow_left (by omega) _
  · rw [if_neg (by omega), he, mul_one]
    have h : 7 * (2 * ((3*x+1)/2)) ≤ 22*x := by omega
    have hc := Nat.pow_le_pow_left h 3
    rw [mul_pow, mul_pow 22] at hc
    nlinarith [Nat.zero_le (x^3)]

theorem orbitCube {x : ℕ} (h : Avoids x) (n : ℕ) :
    2^(3*n) * (E n x)^3 ≤ x^3 * 2^(5*Q n x) := by
  induction n with
  | zero => simp [Q,E]
  | succ n ih =>
    have u := singleStep (floorSeven (stays h n))
    rw [(splitClock n 1 x).1, (splitClock n 1 x).2]
    simp only [E, Q, add_zero, Nat.mul_add, mul_one, pow_add]
    calc
      _ = 2^(3*n) * (2^3 * (T (E n x))^3) := by ring
      _ ≤ 2^(3*n) * ((E n x)^3 * 2^(5*(E n x%2))) := Nat.mul_le_mul_left _ u
      _ = (2^(3*n) * (E n x)^3) * 2^(5*(E n x%2)) := by ring
      _ ≤ _ := by rw [← mul_assoc (x^3)]; exact Nat.mul_le_mul_right _ ih

def index (x n : ℕ) : ℕ := 7 * Q n x - 4*n

theorem growth {x b : ℕ} (h : Avoids x) (hb : x ≤ 2^b) (n : ℕ) :
    n ≤ 5 * index x n + 21*b := by
  have u : 2^(3*n) ≤ (2^b)^3 * 2^(5*Q n x) := calc
    _ ≤ 2^(3*n) * (E n x)^3 := Nat.le_mul_of_pos_right _ (by
      have := epos n h.1
      positivity)
    _ ≤ _ := (orbitCube h n).trans (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hb _))
  rw [← pow_mul, ← pow_add] at u
  have v := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp u
  unfold index
  omega

theorem disjoint (x y n : ℕ) (hp : 0 < index x n) :
    index x n ≠ index y (n+1) := by
  unfold index at *
  omega

theorem jump (x n : ℕ) : index x (n+1) ≤ index x n + 3 := by
  unfold index
  rw [(splitClock n 1 x).2]
  simp only [Q,add_zero]
  omega

def records (x n : ℕ) : Finset ℕ :=
  (range n).filter (fun i => 0 < index x i ∧ ∀ j < i, index x j < index x i)

theorem firstCross (x n : ℕ) (u : ℕ) (h : u < index x n) :
    ∃ i ∈ records x (n+1), u < index x i ∧ index x i ≤ u + 3 := by
  classical
  have hex : ∃ i, u < index x i := ⟨n,h⟩
  let i := Nat.find hex
  have hi : u < index x i := Nat.find_spec hex
  have hn : i ≤ n := Nat.find_min' hex h
  have below (j : ℕ) (hj : j < i) : index x j ≤ u :=
    le_of_not_gt (Nat.find_min hex hj)
  refine ⟨i,mem_filter.mpr ⟨mem_range.mpr (by omega),by omega,
    fun j hj => (below j hj).trans_lt hi⟩,hi,?_⟩
  have hp : i ≠ 0 := by
    intro eq
    rw [eq] at hi
    simp [index,Q] at hi
  have hb := below (i-1) (by omega)
  have hj := jump x (i-1)
  rw [Nat.sub_add_cancel (by omega : 1 ≤ i)] at hj
  omega

theorem density {x b : ℕ} (h : Avoids x) (hb : x ≤ 2^b) (n : ℕ) :
    n ≤ 15 * (records x (n+1)).card + 21*b := by
  let levels := (records x (n+1)).image (fun i => (index x i - 1)/3)
  have sub : range ((index x n + 2)/3) ⊆ levels := by
    intro j hj
    have hj' := mem_range.mp hj
    obtain ⟨i,hi,lo,up⟩ := firstCross x n (3*j) (by omega)
    exact mem_image.mpr ⟨i,hi,by omega⟩
  have hc := (card_le_card sub).trans (show levels.card ≤ _ from card_image_le)
  rw [card_range] at hc
  have u := growth h hb n
  omega

#print axioms density
#print axioms disjoint
end RecordTest
