import Std

/-!
The finite arithmetic of SLABS. The limits in SEPARATED and ORDER
are not used in this file. The grade counts odd departures.
-/
namespace ArrivalRows

def step (x : Nat) := if x % 2 = 0 then x/2 else (3*x+1)/2

def run (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => run (step x) n

def grade (x : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => grade (step x) n + x%2

theorem append (x n t : Nat) :
    run x (n+t) = run (run x n) t ∧
    grade x (n+t) = grade x n + grade (run x n) t := by
  induction n generalizing x with
  | zero => simp [run, grade]
  | succ n ih =>
    rw [Nat.succ_add, run, run, grade, grade, (ih (step x)).1, (ih (step x)).2]
    omega

theorem lift (k w r : Nat) :
    run (2^k*w+r) k = 3^(grade r k)*w + run r k ∧
    grade (2^k*w+r) k = grade r k := by
  induction k generalizing w r with
  | zero => simp [run, grade]
  | succ k ih =>
    have shape : 2^(k+1)*w+r = 2*(2^k*w)+r := by
      rw [Nat.pow_succ]
      ac_rfl
    have parity : (2^(k+1)*w+r)%2 = r%2 := by rw [shape]; omega
    have next : step (2^(k+1)*w+r) = 2^k*(3^(r%2)*w)+step r := by
      unfold step
      rw [parity, shape]
      split
      · rename_i h
        rw [h, Nat.pow_zero, Nat.one_mul]
        omega
      · rename_i h
        rw [show r%2 = 1 by omega, Nat.pow_one,
          show 2^k*(3*w) = 3*(2^k*w) by ac_rfl]
        omega
    simp only [run, grade]
    rw [next, parity, (ih _ _).1, (ih _ _).2,
        Nat.pow_add, Nat.mul_assoc]
    exact ⟨rfl, rfl⟩

theorem zeros (x k : Nat) :
    run (2^k*x) k = x ∧ grade (2^k*x) k = 0 := by
  induction k with
  | zero => simp [run, grade]
  | succ k ih =>
    rw [run, grade, show 2^(k+1)*x = 2*(2^k*x) by rw [Nat.pow_succ]; ac_rfl]
    rw [show step (2*(2^k*x)) = 2^k*x by unfold step; split <;> omega]
    have := ih.2
    exact ⟨ih.1, by omega⟩

theorem ones (a x : Nat) (h : 0 < x) :
    run (2^a*x-1) a = 3^a*x-1 ∧ grade (2^a*x-1) a = a := by
  induction a generalizing x with
  | zero => simp [run, grade]
  | succ a ih =>
    have hp : 0 < 2^a*x := Nat.mul_pos (by exact Nat.pow_pos (by decide)) h
    have shape : 2^(a+1)*x-1 = 2*(2^a*x)-1 := by rw [Nat.pow_succ]; congr 1; ac_rfl
    have next : step (2^(a+1)*x-1) = 2^a*(3*x)-1 := by
      rw [shape, show 2^a*(3*x) = 3*(2^a*x) by ac_rfl]
      unfold step
      split <;> omega
    have p := ih (3*x) (by omega)
    rw [run, grade, next, p.1, p.2, shape, Nat.pow_succ, Nat.mul_assoc]
    exact ⟨rfl, by omega⟩

def start (w k a : Nat) := 2^k*(w+1)-2^(k-a)

theorem row (w k a : Nat) (ha : a ≤ k) :
    run (start w k a) k = 3^a*(w+1)-1 ∧ grade (start w k a) k = a := by
  let y := 2^a*(w+1)-1
  have clock : k-a+a = k := by omega
  have shape : start w k a = 2^(k-a)*y := by
    unfold start y
    rw [Nat.mul_sub, Nat.mul_one, ← Nat.mul_assoc, ← Nat.pow_add, clock]
  have p := append (start w k a) (k-a) a
  rw [clock, shape, (zeros y _).1, (zeros y _).2, Nat.zero_add] at p
  rw [shape, p.1, p.2]
  exact ones a (w+1) (by omega)

theorem solid (r s k w t : Nat) (h : run r k = run s k)
    (g : grade r k = grade s k) :
    run (2^k*w+r) (k+t) = run (2^k*w+s) (k+t) ∧
    grade (2^k*w+r) (k+t) = grade (2^k*w+s) (k+t) := by
  rw [(append _ k t).1, (append (2^k*w+s) k t).1,
      (append _ k t).2, (append (2^k*w+s) k t).2,
      (lift k w r).1, (lift k w r).2, (lift k w s).1, (lift k w s).2, h, g]
  exact ⟨rfl, rfl⟩

theorem high (n x : Nat) (h : ∀ j ≤ n, 3 ≤ run x j) :
    2^n * 3^(grade x n) * run x n ≤ 10^(grade x n) * x := by
  induction n generalizing x with
  | zero => simp [run, grade]
  | succ n ih =>
    have hx : 3 ≤ x := h 0 (by omega)
    have p := ih (step x) (fun j hj => h (j+1) (by omega))
    have inc : 2 * 3^(x%2) * step x ≤ 10^(x%2) * x := by
      unfold step
      split
      · rename_i he
        rw [he, Nat.pow_zero]
        omega
      · rename_i ho
        rw [show x%2 = 1 by omega, Nat.pow_one]
        omega
    rw [run, grade, Nat.pow_add 3, Nat.pow_add 10, Nat.pow_succ 2]
    calc
      _ = 2 * 3^(x%2) * (2^n * 3^(grade (step x) n) * run (step x) n) := by ac_rfl
      _ ≤ 2 * 3^(x%2) * (10^(grade (step x) n) * step x) := Nat.mul_le_mul_left _ p
      _ = 10^(grade (step x) n) * (2 * 3^(x%2) * step x) := by ac_rfl
      _ ≤ 10^(grade (step x) n) * (10^(x%2) * x) := Nat.mul_le_mul_left _ inc
      _ = _ := by ac_rfl

#print axioms lift
#print axioms row
#print axioms solid
#print axioms high
end ArrivalRows

namespace ArrivalRows

/-- On seeing a nonpositive centered count at time 10m a small state
    has already occurred. No probabilistic hypothesis is used. -/
theorem smallBy (x m : Nat) (hx : x < 2^m)
    (hg : 2 * grade x (10*m) ≤ 10*m) :
    ∃ i ≤ 10*m, run x i ≤ 2 := by
  apply Classical.byContradiction
  intro bad
  have ha : ∀ i ≤ 10*m, 3 ≤ run x i := by
    intro i hi
    exact Nat.le_of_not_gt (fun hl => bad ⟨i, hi, by omega⟩)
  let q := grade x (10*m)
  let r := 5*m-q
  have qr : q+r=5*m := by unfold r q; omega
  have hq : 2^(10*m)*3^q ≤ 10^q*x := by
    have p := high _ _ ha
    have h1 : 1 ≤ run x (10*m) := by have := ha (10*m) (by omega); omega
    have hp := Nat.mul_le_mul_left (2^(10*m)*3^q) h1
    rw [Nat.mul_one] at hp
    exact Nat.le_trans hp p
  have h2 : 2^(10*m)*3^(5*m) ≤ 10^(5*m)*x := by
    calc
      _ = (2^(10*m)*3^q)*3^r := by rw [← qr, Nat.pow_add]; ac_rfl
      _ ≤ (10^q*x)*10^r := Nat.mul_le_mul hq (Nat.pow_le_pow_left (by decide) r)
      _ = _ := by rw [← qr, Nat.pow_add]; ac_rfl
  have h3 : 10^(5*m)*2^m ≤ 2^(10*m)*3^(5*m) := by
    rw [Nat.pow_mul, Nat.pow_mul, Nat.pow_mul, ← Nat.mul_pow, ← Nat.mul_pow]
    exact Nat.pow_le_pow_left (by decide) _
  exact (Nat.not_lt_of_ge (Nat.le_trans h3 h2))
    (Nat.mul_lt_mul_of_pos_left hx (by exact Nat.pow_pos (by decide)))

private theorem lowTwo (x i : Nat) (h : run x i ≤ 2) :
    run x (i+2) = run x i ∧ grade x (i+2) ≤ grade x i + 1 := by
  rw [(append x i 2).1, (append x i 2).2]
  have hcases : run x i = 0 ∨ run x i = 1 ∨ run x i = 2 := by omega
  rcases hcases with hz | hz | hz <;> rw [hz] <;>
    simp [run, grade, step]

/-- GATE section 4. The full infinite prefix condition has a finite guard. -/
theorem forever_iff (x m : Nat) (hx : x < 2^m) :
    (∀ i, 2*grade x i ≤ i) ↔ (∀ i ≤ 10*m+2, 2*grade x i ≤ i) := by
  constructor
  · exact fun h i _ => h i
  intro h
  obtain ⟨i, hi, hz⟩ := smallBy x m hx (h (10*m) (by omega))
  have low : ∀ a, run x (i+a) ≤ 2 := by
    intro a
    induction a with
    | zero => exact hz
    | succ a ih =>
      rw [← Nat.add_assoc, (append _ _ 1).1, run, run]
      unfold step
      split <;> omega
  intro j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    by_cases e : j ≤ 10*m+2
    · exact h j e
    have hlow : run x (j-2) ≤ 2 := by
      rw [show j-2 = i+(j-2-i) by omega]
      exact low _
    have bound := (lowTwo _ _ hlow).2
    rw [show j-2+2=j by omega] at bound
    have hp := ih (j-2) (by omega)
    omega

#print axioms smallBy
#print axioms forever_iff
end ArrivalRows
