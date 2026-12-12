import Window
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# One logarithmic input for the positive Hardy push

The exact formula and finite equivalence in HARDY.md. The two analytic
inputs are stated explicitly in `Tail` and `Charge`. They are not axioms
or hypotheses about the value of a Collatz orbit.
-/

noncomputable section
namespace OrdinaryHardy
open OrdinaryWindow Finset
open scoped Classical

def parents (y : ℕ) : Finset ℕ :=
  if y % 3 = 2 then {2*y, (2*y-1)/3} else {2*y}

theorem mem_parents (x y : ℕ) : x ∈ parents y ↔ step x = y := by
  unfold parents step
  split <;> split <;> simp <;> omega

def push (u : ℕ → ℝ) (y : ℕ) : ℝ := ∑ x ∈ parents y, u x

def a (x : ℕ) : ℝ := 1 / x

def b (x : ℕ) : ℝ :=
  (if x % 3 = 2 then 3 / (2*x-1 : ℝ) else 0) - 1 / (2*x : ℝ)

theorem seed (y : ℕ) (hy : 0 < y) : push a y - a y = b y := by
  have yp : (0:ℝ) < y := by exact_mod_cast hy
  unfold push a b parents
  split
  · rename_i hc
    have hd : 2*y ≠ (2*y-1)/3 := by omega
    have hn : (3:ℝ) * ((2*y-1)/3 : ℕ) = 2*y-1 := by
      have eq : 3 * ((2*y-1)/3) + 1 = 2*y := by omega
      exact eq_sub_of_add_eq (by exact_mod_cast eq)
    have hp : (0:ℝ) < ((2*y-1)/3 : ℕ) := by
      exact_mod_cast (show 0 < (2*y-1)/3 by omega)
    rw [sum_insert (by simpa using hd), sum_singleton]
    push_cast
    rw [← hn]
    field_simp
    ring
  · rw [sum_singleton]
    push_cast
    field_simp
    ring

theorem run_next (n x : ℕ) : run (n+1) x = step (run n x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => exact ih (step x)

theorem run_add (m n x : ℕ) : run (m+n) x = run n (run m x) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [← Nat.add_assoc, run_next, ih, run_next]

theorem run_bounds (n x : ℕ) :
    x ≤ 2^n * run n x ∧ run n x ≤ 2^n * x := by
  induction n generalizing x with
  | zero => simp [run]
  | succ n ih =>
    obtain ⟨hl,hr⟩ := ih (step x)
    have hs : x ≤ 2 * step x ∧ step x ≤ 2 * x := by
      unfold step
      split <;> omega
    rw [run]
    constructor
    · exact hs.1.trans ((Nat.mul_le_mul_left 2 hl).trans_eq (by ring))
    · exact hr.trans ((Nat.mul_le_mul_left (2^n) hs.2).trans_eq (by ring))

def packet (B : ℕ → ℝ) (M n y : ℕ) : ℝ :=
  ∑ x ∈ Icc 1 M, if run n x = y then B x else 0

theorem packet_true (B : ℕ → ℝ) (n y M : ℕ) (hy : 0 < y) (hM : 2^n * y ≤ M) :
    packet B M n y = push^[n] B y := by
  induction n generalizing y with
  | zero =>
    have h : y ∈ Icc 1 M := mem_Icc.mpr ⟨hy,by simpa using hM⟩
    change (∑ x ∈ Icc 1 M, if x = y then B x else 0) = B y
    rw [sum_ite_eq', ite_eq_left h]
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    rw [push]
    have h : ∀ z ∈ parents y, push^[n] B z = packet B M n z := by
      intro z hz
      rw [mem_parents] at hz
      unfold step at hz
      have hp : 0 < z ∧ z ≤ 2*y := by split at hz <;> omega
      exact (ih z hp.1 ((Nat.mul_le_mul_left _ hp.2).trans
        ((show 2^n * (2*y) = 2^(n+1)*y by ring).trans_le hM))).symm
    rw [sum_congr rfl h]
    unfold packet
    rw [sum_comm (s := parents y)]
    apply sum_congr rfl
    intro x _
    simp [run_next, mem_parents]

def coeff (n y : ℕ) := packet b (8^n) n y

theorem coeff_true (n y : ℕ) (hy : 0 < y) (hu : y ≤ 4^n) :
    coeff n y = push^[n] b y :=
  packet_true b n y (8^n) hy ((Nat.mul_le_mul_left _ hu).trans_eq
    (by rw [← mul_pow]; norm_num))

def mass (X n : ℕ) (S : Finset ℕ) : ℝ :=
  ∑ x ∈ Icc 1 X, if run n x ∈ S then b x else 0

theorem sum_coeff (n : ℕ) (S : Finset ℕ) :
    ∑ y ∈ S, coeff n y = mass (8^n) n S := by
  unfold coeff packet mass
  rw [sum_comm]
  apply sum_congr rfl
  intro x _
  simp



/-- Summation of the dyadic shell bound (5) for the section of degree 4^n. -/
def Tail : Prop := ∀ ε : ℝ, 0 < ε → ∃ K : ℕ,
  ∀ X n : ℕ, K ≤ X → X ≤ 8^n → ∀ S : Finset ℕ,
    |mass (8^n) n S - mass X n S| ≤ ε

/-- Each nonempty forward-and-inverse invariant class has a strictly
positive limiting signed mass. Only an eventual lower bound is needed. -/
def Charge : Prop := ∀ C : Set ℕ, (∃ x ∈ C, 0 < x) →
    (∀ x : ℕ, 0 < x → (x ∈ C ↔ step x ∈ C)) →
    ∃ d : ℝ, 0 < d ∧ ∃ K : ℕ, ∀ X : ℕ, K ≤ X →
       d ≤ ∑ x ∈ Icc 1 X, if x ∈ C then b x else 0

def Criterion : Prop := ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n ≥ N,
  ∀ y : ℕ, 3 ≤ y → y ≤ 4^n → |push^[n] b y| ≤ ε

def Converges : Prop := ∀ x : ℕ, 0 < x → ∃ n : ℕ, run n x = 1

lemma eventually_low (h : Converges) (X : ℕ) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ x : ℕ, 0 < x → x ≤ X → run n x ≤ 2 := by
  induction X with
  | zero => exact ⟨0,by intros; omega⟩
  | succ X ih =>
    obtain ⟨t,ht⟩ := h (X+1) (by omega)
    obtain ⟨N,hN⟩ := ih
    refine ⟨max t N, fun n hn x hx hu => ?_⟩
    by_cases h' : x ≤ X
    · exact hN n (by omega) x hx h'
    have low : ∀ j : ℕ, run j 1 ≤ 2 := by
      intro j
      induction j with
      | zero => decide
      | succ j hj =>
        rw [run_next]
        unfold step
        split <;> omega
    rw [show x = X+1 by omega, ← Nat.add_sub_of_le (show t ≤ n by omega),
      run_add, ht]
    exact low _

lemma powbound (X n : ℕ) (h : X ≤ n) : X ≤ 8^n ∧ X ≤ 2^n := by
  have ht : X ≤ 2^n := h.trans (Nat.lt_two_pow_self.le)
  exact ⟨ht.trans (Nat.pow_le_pow_left (by decide : 2 ≤ 8) n),ht⟩

theorem only_if (ta : Tail) (h : Converges) : Criterion := by
  intro ε hε N
  obtain ⟨X,hX⟩ := ta ε hε
  obtain ⟨t,ht⟩ := eventually_low h X
  let n := max (max N t) X
  have ht' : t ≤ n := by unfold n; omega
  have hx' : X ≤ n := by unfold n; omega
  refine ⟨n, by unfold n; omega, fun y hy hu => ?_⟩
  have h0 : mass X n {y} = 0 := by
    refine sum_eq_zero fun x hx => ite_eq_right ?_
    simp only [mem_singleton]
    obtain ⟨hp,hb⟩ := mem_Icc.mp hx
    have hl := ht n ht' x hp hb
    omega
  have h1 := hX X n le_rfl (powbound X n hx').1 {y}
  rw [h0, sub_zero, ← sum_coeff, sum_singleton, coeff_true n y (by omega) hu] at h1
  exact h1

lemma positive_run (x n : ℕ) (hx : 0 < x) : 0 < run n x := by
  by_contra! h
  have hb := (run_bounds n x).1
  rw [show run n x = 0 by omega, mul_zero] at hb
  omega

theorem if_direction (ta : Tail) (ch : Charge) (h : Criterion) : Converges := by
  by_contra he
  unfold Converges at he
  push Not at he
  let C : Set ℕ := {x | ∀ n, run n x ≠ 1}
  have hc : ∃ x ∈ C, 0 < x := by
    obtain ⟨x,hx,hn⟩ := he
    exact ⟨x,hn,hx⟩
  have closed : ∀ x : ℕ, 0 < x → (x ∈ C ↔ step x ∈ C) := by
    intro x _
    constructor
    · exact fun hx n => hx (n+1)
    intro hx n
    cases n with
    | succ n => exact hx n
    | zero =>
      intro heq
      change x = 1 at heq
      subst x
      exact hx 1 rfl
  obtain ⟨d,hd,K,hK⟩ := ch C hc closed
  obtain ⟨R,hR⟩ := ta (d/2) (by positivity)
  let X := max K R
  let ε := d / (4 * ((X:ℝ) + 1))
  have hε : 0 < ε := by unfold ε; positivity
  obtain ⟨n,hn,hsmall⟩ := h ε hε X
  have hm := powbound X n hn
  let S := ((Icc 1 X).filter (· ∈ C)).image (run n)
  have cmem (x : ℕ) (hx : 0 < x) : run n x ∈ C ↔ x ∈ C := by
    suffices ∀ j, run j x ∈ C ↔ x ∈ C from this n
    intro j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [run_next, ← closed _ (positive_run x j hx),ih]
  have hxmass : mass X n S = ∑ x ∈ Icc 1 X, if x ∈ C then b x else 0 := by
    refine sum_congr rfl fun x hx => ?_
    have hiff : run n x ∈ S ↔ x ∈ C := by
      constructor
      · intro hm
        obtain ⟨y,hy,hyx⟩ := mem_image.mp hm
        obtain ⟨hp,hc'⟩ := mem_filter.mp hy
        rw [← cmem x (mem_Icc.mp hx).1, ← hyx,cmem y (mem_Icc.mp hp).1]
        exact hc'
      · exact fun hh => mem_image.mpr ⟨x,mem_filter.mpr ⟨hx,hh⟩,rfl⟩
    simp only [hiff]
  have lower := hR X n (by unfold X; omega) hm.1 S
  have hl := hK X (by unfold X; omega)
  rw [← hxmass] at hl
  rw [← sum_coeff] at lower
  have upper : ∑ y ∈ S, coeff n y ≤ (X:ℝ)*ε := by
    have bound : ∀ y ∈ S, coeff n y ≤ ε := by
      intro y hy
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hy
      obtain ⟨hx,hc'⟩ := mem_filter.mp hx
      obtain ⟨hp,hb⟩ := mem_Icc.mp hx
      have hy0 := positive_run x n hp
      have hy1 : run n x ≠ 1 := hc' n
      have hy2 : run n x ≠ 2 := by
        intro heq
        apply hc' (n+1)
        rw [run_next,heq]
        rfl
      have hyu : run n x ≤ 4^n :=
        (run_bounds n x).2.trans ((Nat.mul_le_mul_left _ (hb.trans hm.2)).trans_eq
          (by rw [← mul_pow]; norm_num))
      rw [coeff_true n _ hy0 hyu]
      exact (le_abs_self _).trans (hsmall _ (by omega) hyu)
    have cnt : S.card ≤ X := by
      refine card_image_le.trans ((card_filter_le _ _).trans ?_)
      simp
    refine (sum_le_card_nsmul _ _ _ bound).trans ?_
    rw [nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast cnt) hε.le
  have hmul : (4 * ((X:ℝ)+1))*ε = d := by
    unfold ε
    field_simp
  linarith only [upper, hl, hmul, hε, (abs_le.mp lower).1, hd]

theorem equivalence (ta : Tail) (ch : Charge) : Converges ↔ Criterion :=
  ⟨only_if ta, if_direction ta ch⟩

end OrdinaryHardy

#print axioms OrdinaryHardy.seed
#print axioms OrdinaryHardy.packet_true
#print axioms OrdinaryHardy.coeff_true
#print axioms OrdinaryHardy.equivalence
