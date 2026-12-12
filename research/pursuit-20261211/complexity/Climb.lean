import Std

/-!
Finite steps for the parity-word complexity argument. Index 0 is the
first departure of the shortcut map. The asymptotic clock bound is an
explicit hypothesis in the final theorem.
-/
namespace Climb

def T (x : Nat) := if x%2=0 then x/2 else (3*x+1)/2

def run (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => T (run x n)

theorem twice (x : Nat) : T x ≤ 2*x := by
  unfold T
  split <;> omega

theorem iter_upper (x t : Nat) : run x t ≤ 2^t*x := by
  induction t with
  | zero => simp [run]
  | succ n ih =>
    rw [run, Nat.pow_succ, Nat.mul_comm (2^n), Nat.mul_assoc]
    exact Nat.le_trans (twice _) (Nat.mul_le_mul_left _ ih)

theorem run_add (x a b : Nat) : run x (a+b) = run (run x a) b := by
  induction b with
  | zero => rfl
  | succ b ih => rw [Nat.add_succ,run,ih,run]

/-- Select the final crossing of a threshold on the way to a higher state. -/
theorem last_up {x b t : Nat} (start : x ≤ b) (stop : b < run x t) :
    ∃ j k, j+k=t ∧ run x j ≤ 2*b ∧ ∀ i ≤ k, b < run x (j+i) := by
  induction t with
  | zero => change b < x at stop; omega
  | succ t ih =>
    by_cases h : run x t ≤ b
    · refine ⟨t+1, 0, rfl, Nat.le_trans (twice _) (Nat.mul_le_mul_left 2 h), ?_⟩
      intro i hi
      rw [show i=0 by omega]
      exact stop
    · obtain ⟨j,k,e,hj,hk⟩ := ih (by omega)
      refine ⟨j,k+1,by omega,hj,?_⟩
      intro i hi
      by_cases g : i ≤ k
      · exact hk i g
      · rw [show j+i=t+1 by omega]
        exact stop

theorem high_window {x b p t : Nat} (start : x ≤ b)
    (stop : 2^p * (2*b) < run x t) :
    ∃ j, j+p ≤ t ∧ run x j ≤ 2*b ∧ ∀ i ≤ p, b < run x (j+i) := by
  have hb : b < run x t := by
    have h := Nat.mul_le_mul_right (2*b) (Nat.one_le_pow p 2 (by decide))
    omega
  obtain ⟨j,k,e,hj,hk⟩ := last_up start hb
  have lt : p < k := by
    by_cases h : k ≤ p
    · have hu : run x t ≤ 2^p*(2*b) := by
        rw [← e,run_add]
        exact Nat.le_trans (iter_upper _ _) (Nat.mul_le_mul
          (Nat.pow_le_pow_right (by decide) h) hj)
      omega
    · omega
  exact ⟨j,by omega,hj,fun i hi => hk i (by omega)⟩

def factor (x : Nat) : Nat → List Bool
  | 0 => []
  | l+1 => (x%2==1) :: factor (T x) l

def odds : List Bool → Nat
  | [] => 0
  | b :: w => odds w + (if b then 1 else 0)

def carry : List Bool → Nat
  | [] => 0
  | b :: w => (if b then 3^odds w else 0) + 2 * carry w

theorem carry_bound (w : List Bool) : odds w ≤ w.length ∧
    carry w + 2^w.length ≤ 3^w.length := by
  induction w with
  | nil => decide
  | cons b w ih =>
    have h : 3^odds w ≤ 3^w.length := Nat.pow_le_pow_right (by decide) ih.1
    rw [List.length_cons, Nat.pow_succ,Nat.pow_succ, odds,carry]
    split <;> omega

theorem affine (x l : Nat) :
    2^l * run x l = 3^odds (factor x l) * x + carry (factor x l) := by
  induction l generalizing x with
  | zero => simp [run,factor,odds,carry]
  | succ l ih =>
    have st : run x (l+1) = run (T x) l := by
      rw [Nat.add_comm,run_add]
      rfl
    rw [st, Nat.pow_succ, Nat.mul_comm (2^l), Nat.mul_assoc, ih, factor, odds, carry]
    generalize factor (T x) l = w
    by_cases hb : x%2=1
    · have h : 2*T x = 3*x+1 := by unfold T; split <;> omega
      simp only [hb,beq_self_eq_true,ite_true,Nat.pow_succ]
      rw [Nat.mul_add,← Nat.mul_assoc 2 (3^odds w),Nat.mul_comm 2 (3^odds w),
          Nat.mul_assoc,h,Nat.mul_add,Nat.mul_one]
      simp [Nat.mul_assoc,Nat.add_assoc]
    · have h : 2*T x = x := by unfold T; split <;> omega
      simp only [show (x%2==1)=false by simp [hb],Bool.false_eq_true,ite_false,
          Nat.add_zero,Nat.zero_add]
      rw [Nat.mul_add,← Nat.mul_assoc 2 (3^odds w),Nat.mul_comm 2 (3^odds w),
          Nat.mul_assoc,h]

def chars (D : List (List Bool)) := (D.map List.length).sum
def volume (D : List (List Bool)) := (D.map (fun w => max 1 (carry w))).prod

theorem volume_upper (D : List (List Bool)) : volume D ≤ 3^chars D := by
  induction D with
  | nil => decide
  | cons w D ih =>
    change max 1 (carry w)*volume D ≤ 3^(w.length+chars D)
    rw [Nat.pow_add]
    have h := (carry_bound w).2
    have b : 1 ≤ 3^w.length := Nat.one_le_pow _ _ (by decide)
    apply Nat.mul_le_mul _ ih
    by_cases g : 1 ≤ carry w
    · rw [Nat.max_eq_right g]; exact Nat.le_trans (Nat.le_add_right ..) h
    · rw [Nat.max_eq_left (by omega : carry w ≤ 1)]; exact b

/-- The error K may have up to p/4 bits in its base-two logarithm.
    A bound with log₂ K = o(p) therefore suffices asymptotically. -/
theorem no_short_description {X p K : Nat} (D : List (List Bool))
    (hp : 10 ≤ p) (hX : X ≤ 2^(p/10+1))
    (err : K ≤ 2^(p/4)) (clock : 2^p ≤ X * volume D * K) :
    p < 4*chars D := by
  by_cases d : 4*chars D ≤ p
  · have vu : volume D ≤ 2^(2*chars D) := by
      rw [Nat.pow_mul]
      exact Nat.le_trans (volume_upper D) (Nat.pow_le_pow_left (by decide) _)
    have z := Nat.le_trans clock (Nat.mul_le_mul (Nat.mul_le_mul hX vu) err)
    rw [← Nat.pow_add,← Nat.pow_add] at z
    have h := Nat.pow_lt_pow_right (by decide : 1 < 2)
      (show p/10+1+2*chars D+p/4 < p by omega)
    omega
  · omega

end Climb

#print axioms Climb.high_window
#print axioms Climb.affine
#print axioms Climb.carry_bound
#print axioms Climb.no_short_description
