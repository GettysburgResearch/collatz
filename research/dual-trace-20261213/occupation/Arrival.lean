import Std

/-!
Odd targets in the sampled real and ternary law.
Words are in chronological order. For input D / 3^q, the affine
numerator at its endpoint is D + carry w when the count is q.
-/
namespace Collatz.Arrival

def count : List Bool → Nat
  | [] => 0
  | b::w => count w + if b then 1 else 0

def carry : List Bool → Nat
  | [] => 0
  | b::w => 2 * carry w + if b then 3 ^ count w else 0

theorem oddThree (n : Nat) : 3^n % 2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ]; omega

def hit (q D : Nat) (w : List Bool) (x : Nat) : Prop :=
  count w = q ∧ x % 2 = 1 ∧ 2 ^ w.length * x = D + carry w

theorem head {q D x : Nat} {w : List Bool} {b : Bool}
    (h : hit q D (b :: w) x) : (b = true ↔ D % 2 = 1) := by
  have key := h.2.2
  rw [List.length_cons, Nat.pow_succ, Nat.mul_comm _ 2, Nat.mul_assoc] at key
  have ho := oddThree (count w)
  cases b <;> simp [carry] at key ⊢ <;> omega

theorem tail {q D x : Nat} {w : List Bool} {b : Bool}
    (h : hit q D (b :: w) x) :
    hit (q - if b then 1 else 0)
      ((D + if b then 3^(q-1) else 0)/2) w x := by
  obtain ⟨c, hx, key⟩ := h
  refine ⟨?_, hx, ?_⟩
  · simp only [count] at c; omega
  · rw [List.length_cons, Nat.pow_succ, Nat.mul_comm _ 2, Nat.mul_assoc] at key
    cases b with
    | false => simp [carry] at key ⊢; omega
    | true =>
      simp [count] at c
      have hq : q-1 = count w := by omega
      simp [carry,hq] at key ⊢
      omega

theorem endWord {q D x y : Nat} {w : List Bool} {b : Bool}
    (h : hit q D [] x) (h' : hit q D (b::w) y) : False := by
  obtain ⟨c, hx, hD⟩ := h
  simp [count,carry] at c hD
  have e := (head h').mpr (by omega)
  have hq := h'.1
  simp [count,e] at hq
  omega

/-- At each given q, the input numerator D occurs at most once,
even if both word length and the odd target are variable. -/
theorem unique {q D x y : Nat} {w v : List Bool}
    (h : hit q D w x) (h' : hit q D v y) : w = v ∧ x = y := by
  induction w generalizing q D v with
  | nil =>
    cases v with
    | nil =>
      have a := h.2.2
      have b := h'.2.2
      simp [carry] at a b
      exact ⟨rfl, by omega⟩
    | cons _ _ => exact False.elim (endWord h h')
  | cons b w ih =>
    cases v with
    | nil => exact False.elim (endWord h' h)
    | cons c v =>
      have heq : b = c := by
        have eq := (head h).trans (head h').symm
        cases b <;> cases c <;> simp_all
      subst c
      obtain ⟨e1,e2⟩ := ih (tail h) (tail h')
      exact ⟨congrArg (List.cons b) e1,e2⟩

def run : Nat → List Bool → Nat → Prop
  | a, [], x => a = x
  | a, b::w, x =>
    let t := if b then 3*a+1 else a
    0 < a ∧ t%2 = 0 ∧ run (t/2) w x

theorem timeBound {a x : Nat} {w : List Bool}
    (h : run a w x) : 2^w.length * x ≤ 4^count w * a := by
  induction w generalizing a with
  | nil => simp [run] at h; simp [count,h]
  | cons b w ih =>
    simp only [run] at h
    obtain ⟨ha, ht, hr⟩ := h
    have H := Nat.mul_le_mul_left 2 (ih hr)
    rw [List.length_cons, Nat.pow_succ, Nat.mul_comm _ 2, Nat.mul_assoc]
    apply Nat.le_trans H
    rw [Nat.mul_left_comm]
    cases b with
    | false => simp [count]; exact Nat.mul_le_mul_left _ (by omega)
    | true =>
      simp [count, Nat.pow_succ, Nat.mul_assoc]
      exact Nat.mul_le_mul_left _ (by omega)

#print axioms unique
#print axioms timeBound

end Collatz.Arrival
