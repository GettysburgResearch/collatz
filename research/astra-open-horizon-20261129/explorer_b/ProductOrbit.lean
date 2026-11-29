import Std

namespace CollatzHorizon.ProductOrbit

def step (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

theorem twice_step (n : Nat) :
    2 * step n = 3 ^ (n % 2) * n + n % 2 := by
  unfold step
  split <;> rename_i h
  · simp [h]
    omega
  · have h1 : n % 2 = 1 := by omega
    simp [h1]
    omega

structure State where
  endpoint : Nat
  grade : Nat
  offset : Nat

def trace : Nat → Nat → State
  | 0, n => ⟨n, 0, 0⟩
  | k + 1, n =>
    let z := trace k n
    let b := z.endpoint % 2
    ⟨step z.endpoint, z.grade + b, 3 ^ b * z.offset + 2 ^ k * b⟩

theorem physical_affine (k n : Nat) :
    2 ^ k * (trace k n).endpoint =
      3 ^ (trace k n).grade * n + (trace k n).offset := by
  induction k with
  | zero => simp [trace]
  | succ k ih =>
    let z := trace k n
    change 2^(k+1) * step z.endpoint =
      3^(z.grade + z.endpoint % 2)*n +
      (3^(z.endpoint % 2)*z.offset + 2^k*(z.endpoint % 2))
    have h : 2^k*z.endpoint = 3^z.grade*n + z.offset := ih
    calc
      2^(k+1)*step z.endpoint = 2^k*(2*step z.endpoint) := by
        rw [Nat.pow_succ, Nat.mul_assoc]
      _ = 2^k*(3^(z.endpoint % 2)*z.endpoint + z.endpoint % 2) := by
        rw [twice_step]
      _ = 3^(z.endpoint % 2)*(2^k*z.endpoint) + 2^k*(z.endpoint % 2) := by
        grind
      _ = _ := by
        rw [h, Nat.pow_add]
        grind

theorem equal_grade_offset (k p q : Nat)
    (hg : (trace k (p*q)).grade = (trace k q).grade) :
    2^k*(trace k (p*q)).endpoint + p*(trace k q).offset =
      p*(2^k*(trace k q).endpoint) + (trace k (p*q)).offset := by
  rw [physical_affine, physical_affine, hg]
  grind

theorem same_component_of_sync (f : Nat → Nat)
    (hf : ∀ n, f (step n) = f n) (k j p q : Nat)
    (meet : (trace j (trace k (p*q)).endpoint).endpoint =
            (trace j (p*(trace k q).endpoint)).endpoint) :
    f (p*q) = f (p*(trace k q).endpoint) ∧ f q = f (trace k q).endpoint := by
  have hi (t n : Nat) : f (trace t n).endpoint = f n := by
    induction t with
    | zero => rfl
    | succ t ih => exact (hf _).trans ih
  constructor
  · calc
      f (p*q) = f (trace j (trace k (p*q)).endpoint).endpoint :=
        ((hi j _).trans (hi k _)).symm
      _ = _ := congrArg f meet
      _ = _ := hi j _
  · exact (hi k q).symm

end CollatzHorizon.ProductOrbit

#print axioms CollatzHorizon.ProductOrbit.twice_step
#print axioms CollatzHorizon.ProductOrbit.physical_affine
#print axioms CollatzHorizon.ProductOrbit.equal_grade_offset
#print axioms CollatzHorizon.ProductOrbit.same_component_of_sync
