import Std

/-!
  Integer identities behind SCALE and the clock projection in CLOCK.

  A numerator n at level m represents the rational n / 3^m. The shortcut
  transition consumes one factor of three on an odd departure. At level
  zero use the ordinary odd map. No analytic or probability estimate is
  assumed or proved here.
-/

namespace Collatz.BinaryGrid

def oddPart (n : Nat) : Nat :=
  if h : n = 0 then 0
  else if n % 2 = 1 then n
  else oddPart (n / 2)
termination_by n
decreasing_by omega

theorem oddPart_even (n : Nat) (h : n % 2 = 0) :
    oddPart n = oddPart (n / 2) := by
  by_cases hz : n = 0
  · simp [hz]
  rw [oddPart]
  simp [hz, h]

theorem oddPart_odd (n : Nat) (h : n % 2 = 1) :
    oddPart n = n := by
  rw [oddPart]
  simp [h, show n ≠ 0 by omega]

theorem oddPart_triple (n : Nat) :
    oddPart (3*n) = 3 * oddPart n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hz : n = 0
    · simp [hz, oddPart]
    by_cases h : n % 2 = 1
    · rw [oddPart_odd n h, oddPart_odd _ (by omega)]
    rw [oddPart_even n (by omega), oddPart_even (3*n) (by omega),
        show 3*n/2 = 3*(n/2) by omega]
    exact ih (n/2) (by omega)

theorem oddPart_pow3 (j n : Nat) :
    oddPart (3^j*n) = 3^j * oddPart n := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Nat.pow_succ', Nat.mul_assoc, oddPart_triple, ih, Nat.mul_assoc]

def S (n : Nat) := oddPart (3*n+1)

def iterS : Nat → Nat → Nat
  | 0, n => n
  | j+1, n => S (iterS j n)

def grid : Nat → Nat → Nat
  | 0, n => n
  | m+1, n => grid m (oddPart (n + 3^m))

theorem grid_triple (m n : Nat) :
    grid (m+1) (3*n) = S (grid m n) := by
  induction m generalizing n with
  | zero => simp [grid, S]
  | succ m ih =>
    rw [grid, Nat.pow_succ', ← Nat.mul_add, oddPart_triple]
    exact ih (oddPart (n+3^m))

theorem grid_scale (m j n : Nat) :
    grid (m+j) (3^j*n) = iterS j (grid m n) := by
  induction j with
  | zero => simp [iterS]
  | succ j ih =>
    rw [← Nat.add_assoc, Nat.pow_succ', Nat.mul_assoc, grid_triple, ih, iterS]

/-- A path before or up to removal of the last displayed factor of three. -/
inductive Path : Nat → Nat → Nat → Nat → Prop where
  | refl (m n : Nat) : Path m n m n
  | even {m n k r : Nat} (he : n % 2 = 0)
      (rest : Path m (n/2) k r) : Path m n k r
  | odd {m n k r : Nat} (ho : n % 2 = 1)
      (rest : Path m ((n+3^m)/2) k r) : Path (m+1) n k r

theorem path_target {m n k r : Nat} (p : Path m n k r) :
    grid m (oddPart n) = grid k (oddPart r) := by
  induction p with
  | refl => rfl
  | even he _ ih => rw [oddPart_even _ he]; exact ih
  | @odd m n k r ho _ ih =>
    have hp : 3^m % 2 = 1 := by
      rw [Nat.pow_mod]
      simp
    rw [oddPart_odd _ ho, grid, oddPart_even (n+3^m) (by omega)]
    exact ih

/-- A counted meeting gives exactly the scaled target relation.
    The hypotheses say that the residual levels differ by j and
    that the physical states agree at those levels. -/
theorem common_target {m n n' k r j : Nat}
    (hn : n % 2 = 1) (hn' : n' % 2 = 1)
    (p : Path m n k r) (p' : Path m n' (k+j) (3^j*r)) :
    grid m n' = iterS j (grid m n) := by
  have h := path_target p
  have h' := path_target p'
  rw [oddPart_odd _ hn] at h
  rw [oddPart_odd _ hn', oddPart_pow3, grid_scale] at h'
  rw [h, h']

def clock (a : Nat → Nat) (i : Nat) : Nat → Nat
  | 0 => 0
  | t+1 => a (i+t) + clock a i t

/-- Inverse steps preserve an already exposed congruence up to the clock. -/
theorem clock_projection (N : Nat → Int) (a : Nat → Nat) {L i t : Nat}
    (hL : L ≤ i)
    (hs : ∀ j, N (j+1) = 2^(a j) * N j - 3^j) :
    (3:Int)^L ∣ N (i+t) -
        2^(clock a i t) * N i := by
  induction t with
  | zero => simp [clock]
  | succ t ih =>
    have hlt : L ≤ i+t := by omega
    have hd : (3:Int)^L ∣ 3^(i+t) := by
      obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hlt
      exact ⟨3^k, by rw [hk, Int.pow_add]⟩
    rw [← Nat.add_assoc, hs, clock, Int.pow_add 2, Int.mul_assoc]
    have hx := Int.dvd_mul_of_dvd_right (b := (2:Int)^(a (i+t))) ih
    have hr := Int.dvd_sub hx hd
    rw [Int.mul_sub] at hr
    rw [show (2:Int)^(a (i+t)) * N (i+t) - 3^(i+t) -
         2^(a (i+t)) * (2^(clock a i t) * N i) =
         2^(a (i+t)) * N (i+t) - 2^(a (i+t)) * (2^(clock a i t) * N i) -
         3^(i+t) by omega]
    exact hr

#print axioms common_target
#print axioms clock_projection

end Collatz.BinaryGrid
