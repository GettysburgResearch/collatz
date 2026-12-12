import Std

/-!
# Finite arithmetic certificates for the five-mod-eight occupation estimate

The trit totals are exact additive fourth energies at depth five,
after clearing the one-letter denominators. The binary certificate
checks all parity options under a four-arm XOR restriction.
-/

namespace FiveOccupation

/-- Reverse odd steps acting on residues modulo 3^5. Letter weights
are b for one halving and a for two halvings. -/
def weighted (a b : Nat) : Nat → List (Nat × Nat)
  | 0 => [(0,1)]
  | k+1 => (weighted a b k).flatMap fun p =>
      [((122 * (3*p.1 + 1)) % 243, b*p.2), ((61 * (3*p.1 + 1)) % 243, a*p.2)]

/-- Kronecker substitution at base 2^128, a positive or negative
frequency sign selected by the second argument. -/
def pack (w : List (Nat × Nat)) (sign : Nat) : Nat :=
  w.foldl (fun n x => n + x.2 * 2^(128*((sign*x.1)%243))) 0

def energy (a b : Nat) : Nat :=
  let w := weighted a b 5
  let t := (pack w 1)^2 * (pack w 242)^2
  (t % (2^(128*243)-1)) % (2^128)

theorem packing_bound : (49+30 : Nat)^20 < 2^128-1 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem trit_base : energy 7 6 = 122120616684315728641 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem trit_extra : energy 49 30 = 684245580934566897125050390424412001 := by decide +kernel

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def potential : Nat → Nat
  | 0 => 100000
  | 1 => 60044
  | 2 => 38571
  | _ => 27835

def row (j r : Nat) : Nat :=
  (List.range (5-j)).foldl (fun n k =>
    n + if k%2 = r then choose (4-j) k * potential k else 0) 0

theorem binary : ∀ j : Fin 5, ∀ r : Fin 2, 5*row j r ≤ 18*potential j := by
  decide +kernel

theorem trit_powers :
    (energy 7 6)^25 < 2^376 * 6^500 ∧ (energy 49 30)^25 < 2^523 * 30^500 := by
  rw [trit_base, trit_extra]
  decide +kernel

theorem log_bounds :
    (2 : Nat)^15849 < 3^10000 ∧ (3 : Nat)^200 < 2^317 ∧
    (2 : Nat)^111*6^500 < 7^500 ∧ (2 : Nat)^97*5^200 < 7^200 ∧
    (18 : Nat)^125 < 2^231 * 5^125 := by decide +kernel

theorem final_rate :
    1046000 - 752000 > 585*485 ∧
    3*752000 - 3*584*222 + (1046000 - 752000 - 585*485) + 462*1586 = 2610063 ∧
    2610063+100 < 2611000 ∧ 2611000 < 3*15849*55 := by decide +kernel

#print axioms packing_bound
#print axioms trit_base
#print axioms trit_extra
#print axioms trit_powers
#print axioms binary
#print axioms log_bounds
#print axioms final_rate

end FiveOccupation
