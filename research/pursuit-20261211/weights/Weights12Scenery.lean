import Std

/-!
Finite estimates for OVERLAP.md and SCENERY.md.

The clock estimate keeps integer weights and a single residue.
The record estimate works for a finite chain of odd-step equations
above one, without assuming an infinite counterexample.
-/

namespace Weights12Scenery

def sumN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumN f n + f n

def hit (T r a : Nat) : Nat := if a % T = r then 1 else 0

def phase (T r a : Nat) : Nat := (a + (T - 1 - r)) % T

theorem step_count {T r a b : Nat} (hr : r < T) (ab : a < b) :
    T * hit T r a + phase T r b ≤ (b-a) + phase T r a := by
  have step : phase T r b = (phase T r a + (b-a)) % T := by
    unfold phase
    rw [Nat.mod_add_mod]
    congr 1
    omega
  rw [step]
  by_cases found : a % T = r
  · have at_end : phase T r a = T - 1 := by
      unfold phase
      rw [← Nat.mod_add_mod, found]
      have eq : r + (T-1-r) = T-1 := by omega
      rw [eq, Nat.mod_eq_of_lt (by omega)]
    simp only [hit, found, ite_true, Nat.mul_one, at_end]
    have eq : T-1+(b-a) = T + (b-a-1) := by omega
    rw [eq, Nat.add_mod_left]
    have bound := Nat.mod_le (b-a-1) T
    omega
  · simp only [hit, found, ite_false, Nat.mul_zero, Nat.zero_add]
    rw [Nat.add_comm (b-a)]; exact Nat.mod_le _ _

theorem weight_step {T r a b u v : Nat} (hr : r < T) (ab : a < b) :
    T * (u * hit T r a) + v * phase T r b ≤
      u * (b-a) + T * (v-u) + u * phase T r a := by
  have first := Nat.mul_le_mul_left u (step_count hr ab)
  simp only [Nat.mul_add] at first
  rw [← Nat.mul_assoc, Nat.mul_comm u T, Nat.mul_assoc] at first
  have bound : phase T r b ≤ T := Nat.le_of_lt (Nat.mod_lt _ (by omega))
  have next : v * phase T r b ≤ u * phase T r b + T * (v-u) := by
    calc
      _ ≤ (u+(v-u)) * phase T r b := Nat.mul_le_mul_right _ (by omega)
      _ = u * phase T r b + phase T r b * (v-u) := by
        rw [Nat.add_mul, Nat.mul_comm (v-u)]
      _ ≤ _ := Nat.add_le_add_left (Nat.mul_le_mul_right _ bound) _
  omega

theorem clock_sum (a u : Nat → Nat) {T r : Nat} (hr : r < T)
    (inc : ∀ i, a i < a (i+1)) (n : Nat) :
    T * sumN (fun i => u i * hit T r (a i)) n + u n * phase T r (a n) ≤
    sumN (fun i => u i * (a (i+1) - a i)) n +
    T * sumN (fun i => u (i+1) - u i) n + u 0 * phase T r (a 0) := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    have hs := weight_step (u := u n) (v := u (n+1)) hr (inc n)
    simp only [sumN, Nat.mul_add]
    omega

theorem weighted_clock (a u : Nat → Nat) {T r : Nat} (hr : r < T)
    (inc : ∀ i, a i < a (i+1)) (n : Nat) :
    T * sumN (fun i => u i * hit T r (a i)) n ≤
    sumN (fun i => u i * (a (i+1) - a i)) n +
    T * (u 0 + sumN (fun i => u (i+1) - u i) n) := by
  have bound := clock_sum a u hr inc n
  have h0 : u 0 * phase T r (a 0) ≤ T * u 0 := by
    rw [Nat.mul_comm T]
    exact Nat.mul_le_mul_left _ (Nat.le_of_lt (Nat.mod_lt _ (by omega)))
  rw [Nat.mul_add]
  omega

/-- Finite chain with cumulative elapsed times. -/
structure Chain (x a : Nat → Nat) (n : Nat) : Prop where
  init : a 0 = 0
  pos : ∀ i ≤ n, 0 < x i
  high : ∀ i < n, 3 ≤ x i
  inc : ∀ i < n, a i < a (i+1)
  edge : ∀ i < n, 2 ^ a (i+1) * x (i+1) = 2 ^ a i * (3 * x i + 1)

theorem growth {x a : Nat → Nat} {n : Nat} (h : Chain x a n) (i : Nat)
    (hi : i ≤ n) : 3^i * (2^a i * x i) ≤ 10^i * x 0 := by
  induction i with
  | zero => simp [h.init]
  | succ i ih =>
    have hx := h.high i hi
    have step : 3 * (3 * x i + 1) ≤ 10 * x i := by omega
    calc
      _ = 3^i * (2^a i * (3 * (3 * x i + 1))) := by
        rw [h.edge i hi, Nat.pow_succ]
        ac_rfl
      _ ≤ 3^i * (2^a i * (10 * x i)) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ step)
      _ = 10 * (3^i * (2^a i * x i)) := by ac_rfl
      _ ≤ 10 * (10^i * x 0) := Nat.mul_le_mul_left _ (ih (by omega))
      _ = _ := by rw [Nat.pow_succ]; ac_rfl

theorem record_range {x a : Nat → Nat} {n i : Nat} (h : Chain x a n)
    (range : 2^i * 5^n * x 0 ≤ 6^n) :
    a n + i ≤ 2*n := by
  have bound : 3^n * 2^a n ≤ 10^n * x 0 := by
    have hx : 1 ≤ x n := h.pos n (by omega)
    calc
      _ = 3^n * (2^a n * 1) := by simp
      _ ≤ 3^n * (2^a n * x n) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hx)
      _ ≤ _ := growth h _ (by omega)
  have e : 3^n * 2^(a n + i) ≤ 3^n * 2^(2*n) := by
    calc
      _ = 2^i * (3^n * 2^a n) := by rw [Nat.pow_add]; ac_rfl
      _ ≤ 2^i * (10^n * x 0) := Nat.mul_le_mul_left _ bound
      _ = 2^n * (2^i * 5^n * x 0) := by
        change 2^i * ((2*5)^n * x 0) = _
        rw [Nat.mul_pow]
        ac_rfl
      _ ≤ 2^n * 6^n := Nat.mul_le_mul_left _ range
      _ = _ := by
        change 2^n * (3*2)^n = _
        rw [Nat.mul_pow, Nat.pow_mul, Nat.pow_two, Nat.mul_pow]
        ac_rfl
  have powers := Nat.le_of_mul_le_mul_left e (Nat.pow_pos (by decide))
  by_cases bad : 2*n < a n + i
  · have contra := Nat.pow_lt_pow_right (a := 2) (by decide) bad
    omega
  · omega

theorem first_record {a : Nat → Nat} {n i : Nat}
    (init : a 0 = 0) (inc : ∀ j < n, a j < a (j+1)) (hi : 0 < i)
    (range : a n + i ≤ 2*n) :
    ∃ d, 0 < d ∧ d ≤ n ∧ a d + i = 2*d ∧ ∀ j < d, 2*j < a j + i := by
  suffices ∀ m ≤ n, a m + i ≤ 2*m →
      ∃ d, 0 < d ∧ d ≤ m ∧ a d + i = 2*d ∧ ∀ j < d, 2*j < a j + i from
    this n (by omega) range
  intro m hm top
  have choose : ∃ d ≤ m, a d + i ≤ 2*d ∧ ∀ j < d, 2*j < a j + i := by
    clear hm
    suffices ∀ t, (∃ j ≤ t, a j + i ≤ 2*j) →
        ∃ d ≤ t, a d + i ≤ 2*d ∧ ∀ j < d, 2*j < a j + i from
      this m ⟨m, by omega, top⟩
    intro t
    induction t with
    | zero =>
      intro witness
      obtain ⟨j,hj,top'⟩ := witness
      have : j = 0 := by omega
      subst j
      omega
    | succ t ih =>
      intro witness
      by_cases earlier : ∃ j ≤ t, a j + i ≤ 2*j
      · obtain ⟨d,hd,hit,first⟩ := ih earlier
        exact ⟨d, by omega, hit, first⟩
      · obtain ⟨j,hj,hit⟩ := witness
        refine ⟨j,hj,hit,?_⟩
        intro l hl
        by_cases reached : a l + i ≤ 2*l
        · exact False.elim (earlier ⟨l,by omega,reached⟩)
        · omega
  obtain ⟨d,hd,reached,earlier⟩ := choose
  cases d with
  | zero => omega
  | succ j =>
    have before := earlier j (by omega)
    have step := inc j (by omega)
    exact ⟨j+1, by omega, hd, by omega, earlier⟩

theorem complete_records {x a : Nat → Nat} {n m : Nat} (h : Chain x a n)
    (range : 2^m * 5^n * x 0 ≤ 6^n) :
    ∀ i, 0 < i → i ≤ m →
      ∃ d, 0 < d ∧ d ≤ n ∧ a d + i = 2*d ∧ ∀ j < d, 2*j < a j + i := by
  intro i hi im
  have top := record_range h range
  exact first_record h.init h.inc hi (by omega)

#print axioms step_count
#print axioms weighted_clock
#print axioms growth
#print axioms record_range
#print axioms first_record
#print axioms complete_records

end Weights12Scenery
