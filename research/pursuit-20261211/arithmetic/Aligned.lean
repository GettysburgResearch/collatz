import Std

/-!
For a block of odd departures, record the internal valuations *minus one*.
Leave the final positive valuation free. Every row has the same internal
lists. The witness for each step is the integer equation with odd endpoints.
-/

namespace Aligned

abbrev Block := List Nat

def L (b : Block) := b.length + 1

def C : Block → Nat
  | [] => 1
  | r :: b => 3^(L b) + 2^(r+1)*C b

theorem C_pos (b : Block) : 0 < C b := by
  cases b with
  | nil => exact Nat.lt_succ_self _
  | cons r b => exact Nat.lt_of_lt_of_le (Nat.pow_pos (by decide : 0 < 3)) (Nat.le_add_right ..)

theorem C_bound (b : Block) : C b + 2^(L b+b.sum) ≤ 2^b.sum * 3^(L b) := by
  induction b with
  | nil => decide
  | cons r b ih =>
    have e : L (r::b) = L b + 1 := rfl
    have h : 1 ≤ 2^(r+b.sum) := Nat.one_le_pow _ _ (by decide)
    have z : 3^L b ≤ 2^(r+b.sum) * 3^L b := by simpa using Nat.mul_le_mul_right (3^L b) h
    rw [C, e, List.sum_cons, show L b + 1 + (r + b.sum) = r+1+(L b+b.sum) by omega,
        Nat.pow_add 2 (r+1), Nat.add_assoc, ← Nat.mul_add]
    refine Nat.le_trans (Nat.add_le_add z (Nat.mul_le_mul_left _ ih)) ?_
    rw [Nat.pow_succ 3, Nat.pow_add, Nat.pow_succ 2, ← Nat.mul_assoc _ _ (3 : Nat)]
    have aux : 2^r*2*(2^b.sum*3^L b) = 2^r*2^b.sum*3^L b*2 := by ac_rfl
    rw [aux]
    omega

inductive Edge : Nat → Nat → Nat → Prop
  | odd {x y a} (hx : x%2=1) (hy : y%2=1) (ha : 0<a)
      (eq : 2^a*y = 3*x+1) : Edge x y a

inductive Cross : Block → Nat → Nat → Nat → Prop
  | last {x y a} : Edge x y a → Cross [] x y a
  | more {r b x y z a} : Edge x y (r+1) → Cross b y z a →
      Cross (r::b) x z (r+1+a)

theorem affine {b x y a} (w : Cross b x y a) :
    L b + b.sum ≤ a ∧ 2^a*y = 3^(L b)*x + C b := by
  induction w with
  | last e =>
    cases e with
    | odd _ _ ha he => exact ⟨ha,he⟩
  | @more r b x y z a e _ ih =>
    obtain ⟨h,g⟩ := ih
    cases e with
    | odd _ _ _ he =>
      constructor
      · simp [L] at *
        omega
      · change 2^(r+1+a)*z = 3^(L b + 1)*x + C (r::b)
        rw [Nat.pow_add, Nat.mul_assoc, g, Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm _ (3^L b),
            Nat.mul_assoc, he, Nat.mul_add, Nat.mul_one, Nat.pow_succ 3, C]
        ac_rfl

abbrev Layout := List Block

def width (B : Layout) := (B.map L).sum
def excess (B : Layout) := (B.map List.sum).sum
def mass (B : Layout) := (B.map C).prod

theorem mass_le (B : Layout) : mass B ≤ 2^excess B * 3^width B := by
  induction B with
  | nil => decide
  | cons b B ih =>
    have h := Nat.le_trans (Nat.le_add_right ..) (C_bound b)
    change C b*mass B ≤ 2^(b.sum + excess B)*3^(L b + width B)
    rw [Nat.pow_add, Nat.pow_add]
    exact Nat.le_trans (Nat.mul_le_mul h ih) (Nat.le_of_eq (by ac_rfl))

inductive Row : Layout → Nat → Nat → Nat → Prop
  | empty (x) : Row [] x x 0
  | next {b B x y z a d} : Cross b x y a → Row B y z d → Row (b::B) x z (a+d)

inductive Rows (B : Layout) : Nat → Nat → Nat → Nat → Prop
  | empty (x) : Rows B 0 x x 0
  | next {n x y z a d} : Row B x y a → Rows B n y z d → Rows B (n+1) x z (a+d)

private theorem step_combine {k j x y z a d : Nat}
    (h : 3^k*x < 2^a*y) (g : 3^j*y ≤ 2^d*z) : 3^(k+j)*x < 2^(a+d)*z := by
  calc
    _ = 3^j*(3^k*x) := by rw [Nat.pow_add]; ac_rfl
    _ < 3^j*(2^a*y) := Nat.mul_lt_mul_of_pos_left h (Nat.pow_pos (by decide))
    _ = 2^a*(3^j*y) := by ac_rfl
    _ ≤ 2^a*(2^d*z) := Nat.mul_le_mul_left _ g
    _ = _ := by rw [Nat.pow_add, Nat.mul_assoc]

theorem row_clock {B x y a} (w : Row B x y a) :
    width B + excess B ≤ a ∧ 3^width B*x ≤ 2^a*y ∧
    (B ≠ [] → 3^width B*x < 2^a*y) := by
  induction w with
  | empty x => simp [width,excess]
  | @next b B x y z a d e _ ih =>
    obtain ⟨h,f⟩ := affine e
    have s : 3^L b*x < 2^a*y := by rw [f]; have := C_pos b; omega
    have g := step_combine s ih.2.1
    refine ⟨?_, Nat.le_of_lt g, fun _ => g⟩
    change L b + width B + (b.sum+excess B) ≤ a+d
    omega

theorem rows_clock {B n x y a} (w : Rows B n x y a) (ne : B ≠ []) :
    width B*n + excess B*n ≤ a ∧ 3^(width B*n)*x ≤ 2^a*y ∧
    (0 < n → 3^(width B*n)*x < 2^a*y) := by
  induction w with
  | empty x => simp
  | @next n x y z a d e _ ih =>
    obtain ⟨h,_,s⟩ := row_clock e
    have g := step_combine (s ne) ih.2.1
    rw [Nat.mul_succ, Nat.mul_succ, Nat.add_comm (width B*n)]
    exact ⟨by omega, Nat.le_of_lt g, fun _ => g⟩

/-- The binary clock saves more than half the odd period when each block
    carry is counted once. No bound on the minimum or maximum is imported. -/
theorem lap_saving {B M m A} (w : Rows B M m m A) (ne : B ≠ []) (many : 2 ≤ M) :
    (mass B)^2 * 2^(width B*M) < 2^(A+A) := by
  obtain ⟨budget,_,strict⟩ := rows_clock w ne
  have clock := Nat.lt_of_mul_lt_mul_right (strict (by omega))
  have small : (mass B)^2 ≤ (mass B)^M := by
    by_cases z : mass B = 0
    · rw [z]; exact Nat.zero_le _
    · exact Nat.pow_le_pow_right (by omega) many
  have h := Nat.le_trans small (Nat.pow_le_pow_left (mass_le B) M)
  rw [Nat.mul_pow, ← Nat.pow_mul, ← Nat.pow_mul] at h
  calc
    _ ≤ 2^(excess B*M)*3^(width B*M)*2^(width B*M) := Nat.mul_le_mul_right _ h
    _ = 2^(width B*M+excess B*M)*3^(width B*M) := by rw [Nat.pow_add]; ac_rfl
    _ < 2^A * 2^A := Nat.mul_lt_mul_of_le_of_lt (Nat.pow_le_pow_right (by decide) budget)
                    clock (Nat.pow_pos (by decide))
    _ = 2^(A+A) := (Nat.pow_add ..).symm

end Aligned

#print axioms Aligned.lap_saving
