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
