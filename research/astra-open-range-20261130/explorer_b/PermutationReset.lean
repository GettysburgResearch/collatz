import Std

namespace PermutationReset

def perm (u : Nat) : Nat :=
  if u % 2 = 0 then 3 * (u / 2)
  else if u % 4 = 1 then 3 * (u / 4) + 1 else 3 * (u / 4) + 2

def back (z : Nat) : Nat :=
  if z % 3 = 0 then 2 * (z / 3)
  else if z % 3 = 1 then 4 * (z / 3) + 1 else 4 * (z / 3) + 3

theorem inverse_identities (u : Nat) : back (perm u) = u ∧ perm (back u) = u := by
  constructor
  · unfold perm back
    split <;> (try split) <;> (try split) <;> (try split) <;> omega
  · unfold perm back
    split <;> (try split) <;> (try split) <;> (try split) <;> omega

def oddPart (n : Nat) : Nat :=
  if n = 0 then 0 else if n % 2 = 0 then oddPart (n / 2) else n
termination_by n
decreasing_by omega

private theorem oddPart_double (n : Nat) : oddPart (2*n) = oddPart n := by
  by_cases h : n = 0
  · subst n
    rfl
  · rw [oddPart]
    have h₀ : 2*n ≠ 0 := by omega
    have hm : (2*n) % 2 = 0 := by omega
    have hd : (2*n) / 2 = n := by omega
    rw [ite_eq_right h₀, ite_eq_left hm, hd]

private theorem oddPart_odd (n : Nat) (h : n % 2 = 1) : oddPart n = n := by
  rw [oddPart]
  have h₀ : n ≠ 0 := by omega
  have hm : n % 2 ≠ 0 := by omega
  rw [ite_eq_right h₀, ite_eq_right hm]

def reset (z : Nat) : Nat :=
  if z % 3 = 2 then (oddPart z + 1) / 2 else z

theorem odd_map_factorization (u : Nat) (hu : 0 < u) :
    (oddPart (3 * (2*u - 1) + 1) + 1) / 2 = reset (perm u) := by
  unfold perm
  by_cases he : u % 2 = 0
  · rw [ite_eq_left he]
    let v := u/2
    have hv : u = 2*v := by dsimp [v]; omega
    change _ = reset (3*v)
    have hn : 3 * (2*u-1) + 1 = 2*(6*v-1) := by omega
    rw [hn, oddPart_double, oddPart_odd _ (by omega)]
    unfold reset
    split <;> omega
  · rw [ite_eq_right he]
    let v := u/4
    by_cases h₁ : u % 4 = 1
    · rw [ite_eq_left h₁]
      change _ = reset (3*v+1)
      have hv : u = 4*v+1 := by dsimp [v]; omega
      have hn : 3*(2*u-1)+1 = 2*(2*(6*v+1)) := by omega
      rw [hn, oddPart_double, oddPart_double, oddPart_odd _ (by omega)]
      unfold reset
      split <;> omega
    · rw [ite_eq_right h₁]
      change _ = reset (3*v+2)
      have hv : u = 4*v+3 := by dsimp [v]; omega
      have hn : 3*(2*u-1)+1 = 2*(2*(2*(3*v+2))) := by omega
      rw [hn, oddPart_double, oddPart_double, oddPart_double]
      unfold reset
      rw [ite_eq_left (by omega)]

private theorem perm_even (n : Nat) (h : n % 2 = 0) : perm n = 3*(n/2) := by
  simp [perm, h]

theorem safe_odd_three_evens (u : Nat) (h : u % 32 = 21) :
    perm u % 2 = 0 ∧ perm (perm u) % 2 = 0 ∧ perm (perm (perm u)) % 2 = 0 := by
  have h₁ : u % 2 ≠ 0 := by omega
  have h₂ : u % 4 = 1 := by omega
  have hp : perm u = 3*(u/4)+1 := by simp [perm, h₁, h₂]
  have he : perm u % 2 = 0 := by rw [hp]; omega
  have hp₂ : perm (perm u) = 3*(perm u / 2) := perm_even _ he
  have he₂ : perm (perm u) % 2 = 0 := by rw [hp₂, hp]; omega
  have hp₃ : perm (perm (perm u)) = 3*(perm (perm u) / 2) := perm_even _ he₂
  exact ⟨he, he₂, by rw [hp₃, hp₂, hp]; omega⟩

theorem hole_label {α : Type} (f : Nat → α)
    (hinv : ∀ a : Nat, a % 2 = 1 → f (oddPart (3*a+1)) = f a) (v : Nat) :
    f (2*(4*v+3)-1) = f (2*v+1) ∧
    2*perm (4*v+3)-1 = 3*(2*v+1) := by
  constructor
  · have h₁ := hinv (2*(4*v+3)-1) (by omega)
    have h₂ := hinv (2*v+1) (by omega)
    have ht : 3*(2*(4*v+3)-1)+1 = 2*(2*(3*(2*v+1)+1)) := by omega
    rw [ht, oddPart_double, oddPart_double] at h₁
    exact h₁.symm.trans h₂
  · unfold perm
    split <;> (try split) <;> omega

#print axioms inverse_identities
#print axioms odd_map_factorization
#print axioms safe_odd_three_evens
#print axioms hole_label

end PermutationReset
