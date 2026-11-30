import Std

namespace SwapCells

def step (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3*n+1) / 2

def dest : Nat → Nat → Nat
  | 0, n => n
  | h+1, n => dest h (step n)

def odds : Nat → Nat → Nat
  | 0, _ => 0
  | h+1, n => n % 2 + odds h (step n)

theorem step_lift (n q : Nat) :
    step (n+2*q) = step n + 3^(n%2)*q := by
  have hm : (n+2*q)%2 = n%2 := by omega
  by_cases he : n%2 = 0
  · simp [step, hm, he]
    omega
  · have ho : n%2 = 1 := by omega
    simp [step, hm, ho]
    omega

theorem word_lift (h n q : Nat) :
    dest h (n+2^h*q) = dest h n + 3^(odds h n)*q ∧
    odds h (n+2^h*q) = odds h n := by
  induction h generalizing n q with
  | zero => simp [dest, odds]
  | succ h ih =>
    have reshape : n + 2^(h+1)*q = n + 2*(2^h*q) := by
      rw [Nat.pow_succ]
      ac_rfl
    have parity : (n+2*(2^h*q))%2 = n%2 := by omega
    have reorder : step n + 3^(n%2)*(2^h*q) = step n + 2^h*(3^(n%2)*q) := by
      ac_rfl
    obtain ⟨hd, hg⟩ := ih (step n) (3^(n%2)*q)
    rw [reshape]
    simp only [dest, odds, step_lift, parity, reorder, hd, hg, and_true]
    rw [Nat.pow_add]
    ac_rfl

theorem first_roots :
    dest 2 1 = 1 ∧ dest 2 2 = 2 ∧ odds 2 1 = 1 ∧ odds 2 2 = 1 := by decide +kernel

theorem second_roots :
    dest 12 126 = 206 ∧ dest 12 127 = 205 ∧ odds 12 126 = 8 ∧ odds 12 127 = 8 := by
  decide +kernel

theorem stay_cell (q : Nat) :
    dest 2 (1+4*q) = 1+3*q ∧ dest 2 (2+4*q) = 2+3*q ∧
    odds 2 (1+4*q) = 1 ∧ odds 2 (2+4*q) = 1 := by
  obtain ⟨hl, hr, gl, gr⟩ := first_roots
  obtain ⟨dl, el⟩ := word_lift 2 1 q
  obtain ⟨dr, er⟩ := word_lift 2 2 q
  exact ⟨by simpa [hl, gl] using dl, by simpa [hr, gr] using dr,
         by simpa [gl] using el, by simpa [gr] using er⟩

theorem exchange_cell (q : Nat) :
    dest 12 (126+4096*q) = 206+6561*q ∧ dest 12 (127+4096*q) = 205+6561*q ∧
    odds 12 (126+4096*q) = 8 ∧ odds 12 (127+4096*q) = 8 := by
  obtain ⟨hl, hr, gl, gr⟩ := second_roots
  obtain ⟨dl, el⟩ := word_lift 12 126 q
  obtain ⟨dr, er⟩ := word_lift 12 127 q
  exact ⟨by simpa [hl, gl] using dl, by simpa [hr, gr] using dr,
         by simpa [gl] using el, by simpa [gr] using er⟩

#print axioms word_lift
#print axioms first_roots
#print axioms second_roots
#print axioms stay_cell
#print axioms exchange_cell

end SwapCells
