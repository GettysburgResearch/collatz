import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-!
A finite-field observable for ordinary positive Collatz trajectories.
The proof uses exact inequalities. No density or distribution input is used.
-/
namespace TraceEight

def T (x : ℕ) : ℕ := if x % 2 = 0 then x/2 else (3*x+1)/2

def bit (x : ℕ) : ℕ :=
  if x % 7 = 1 ∨ x % 7 = 2 ∨ x % 7 = 4 then 0 else 1

def v (x : ℕ) : ℕ :=
  if x % 7 = 1 then 2 else
  if x % 7 = 2 ∨ x % 7 = 4 ∨ x % 7 = 5 then 1 else 0

def weight (x : ℕ) : ℕ := x^8 * 2^(7*v x)

def hits : ℕ → ℕ → ℕ
  | 0, _ => 0
  | n+1, x => bit x + hits n (T x)

def avoids (x n : ℕ) : Prop := ∀ i < n, T^[i] x ≠ 1

lemma positive {x : ℕ} (hx : 0 < x) : 0 < T x := by
  unfold T
  split <;> omega

lemma even_credit {x : ℕ} (he : x % 2 = 0) :
    v (T x) ≤ v x + 1 + 2*bit x := by
  simp only [T, ite_eq_left he, v, bit]
  split_ifs <;> omega

lemma odd_credit {x : ℕ} (ho : x % 2 ≠ 0) :
    v (T x) + 1 ≤ v x + 2*bit x := by
  simp only [T, ite_eq_right ho, v, bit]
  split_ifs <;> omega

lemma odd_size {x : ℕ} (hx : 3 ≤ x) (ho : x % 2 ≠ 0) :
    (T x)^8 ≤ 2^6 * x^8 := by
  have h : 3 * T x ≤ 5*x := by simp only [T, ite_eq_right ho]; omega
  have hh := Nat.pow_le_pow_left h 8
  rw [mul_pow, mul_pow] at hh
  norm_num at hh ⊢
  omega

theorem one_step {x : ℕ} (hx : 0 < x) (hne : x ≠ 1) :
    2 * weight (T x) ≤ 2^(14*bit x) * weight x := by
  unfold weight
  by_cases he : x % 2 = 0
  · have h := even_credit he
    have hx' : x = 2 * T x := by simp only [T, ite_eq_left he]; omega
    calc
      _ = (T x)^8 * 2^(1 + 7*v (T x)) := by rw [pow_add]; ring
      _ ≤ (T x)^8 * 2^(8 + 14*bit x + 7*v x) :=
        Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) (by omega))
      _ = _ := by
        rw [pow_add, pow_add, show x^8 = 2^8 * (T x)^8 from
          (congrArg (fun z : ℕ => z^8) hx').trans (mul_pow _ _ _)]
        ring
  · have h := odd_credit he
    have ho := odd_size (x:=x) (by omega) he
    calc
      _ ≤ 2 * ((2^6*x^8)*2^(7*v (T x))) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ ho)
      _ = x^8 * 2^(7 + 7*v (T x)) := by rw [pow_add]; ring
      _ ≤ x^8 * 2^(14*bit x + 7*v x) :=
        Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) (by omega))
      _ = _ := by rw [pow_add]; ring

theorem telescope {x n : ℕ} (hx : 0 < x) (ha : avoids x n) :
    2^n * weight (T^[n] x) ≤ 2^(14*hits n x) * weight x := by
  induction n generalizing x with
  | zero => simp [hits]
  | succ n ih =>
    have h := one_step hx (ha 0 (by omega))
    have htail : avoids (T x) n :=
      fun i hi => by simpa only [Function.iterate_succ_apply] using ha (i+1) (by omega)
    have h' := ih (positive hx) htail
    rw [Function.iterate_succ_apply, hits, mul_add, pow_add, pow_succ]
    calc
      _ = 2 * (2^n * weight (T^[n] (T x))) := by ring
      _ ≤ 2 * (2^(14*hits n (T x)) * weight (T x)) := Nat.mul_le_mul_left 2 h'
      _ = 2^(14*hits n (T x)) * (2*weight (T x)) := by ring
      _ ≤ 2^(14*hits n (T x)) * (2^(14*bit x) * weight x) := Nat.mul_le_mul_left _ h
      _ = _ := by ring

theorem finite_bound {x n : ℕ} (hx : 0 < x) (ha : avoids x n) :
    n ≤ 14*hits n x + 8*(x.log2+1) + 14 := by
  have hpos : 0 < T^[n] x := by
    clear ha
    induction n with
    | zero => exact hx
    | succ n ih => rw [Function.iterate_succ_apply']; exact positive ih
  have hweight : 1 ≤ weight (T^[n] x) := by unfold weight; exact Nat.succ_le_of_lt (by positivity)
  have hv : v x ≤ 2 := by unfold v; split_ifs <;> decide
  have hupper : weight x ≤ 2^(8*(x.log2+1)+14) := by
    unfold weight
    rw [pow_add, mul_comm 8, pow_mul 2 (x.log2+1) 8]
    exact Nat.mul_le_mul (Nat.pow_le_pow_left Nat.lt_log2_self.le _)
      (Nat.pow_le_pow_right (by decide) (by omega))
  have h : (2:ℕ)^n ≤ 2^(14*hits n x + (8*(x.log2+1)+14)) := by
    rw [pow_add]
    exact (Nat.le_mul_of_pos_right _ hweight).trans ((telescope hx ha).trans
      (Nat.mul_le_mul_left _ hupper))
  by_contra hh
  exact (Nat.pow_lt_pow_right (a:=2) (by decide) (show 14*hits n x + (8*(x.log2+1)+14) < n by omega)).not_ge h


theorem hits_after_one : ∀ n, hits n 1 = 0 ∧ hits n 2 = 0 := by
  intro n
  induction n with
  | zero => simp [hits]
  | succ n ih =>
    have h1 : T 1 = 2 := by decide
    have h2 : T 2 = 1 := by decide
    have hb1 : bit 1 = 0 := by decide
    have hb2 : bit 2 = 0 := by decide
    simp only [hits, h1, h2, hb1, hb2, ih, Nat.zero_add, and_self]

lemma hits_add (n m x : ℕ) : hits (n+m) x = hits n x + hits m (T^[n] x) := by
  induction n generalizing x with
  | zero => simp [hits]
  | succ n ih =>
    rw [Nat.succ_add, hits, hits, ih, Function.iterate_succ_apply, Nat.add_assoc]

/-- A single strict inequality at any finite date certifies convergence.
The converse needs no prior estimate on the hitting time. -/
theorem criterion {x : ℕ} (hx : 0 < x) :
    (∃ j, T^[j] x = 1) ↔ ∃ n, 14*hits n x + 8*(x.log2+1) + 14 < n := by
  constructor
  · rintro ⟨j,hj⟩
    refine ⟨j + (14*hits j x + 8*(x.log2+1) + 15), ?_⟩
    rw [hits_add, hj, (hits_after_one _).1]
    omega
  · rintro ⟨n, hn⟩
    by_contra h
    have ha : avoids x n := fun i _ hi => h ⟨i,hi⟩
    exact hn.not_ge (finite_bound hx ha)

#print axioms finite_bound
#print axioms criterion
end TraceEight
