import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
The fourteen selected offsets contain a test at each possible
triangle location. Two residue classes with three distinct lifts
each cannot both occur among signed triangle carries.
-/
namespace CollatzSparse

def offsets : List ℕ :=
  [0, 1, 3, 4, 6, 7, 9, 12, 18, 21, 27, 36, 54, 63]

def test : List ℕ := [0, 1, 3, 4, 6, 7]

theorem covering :
    offsets.length = 14 ∧ offsets.Nodup ∧
    ∀ h : Fin 3, ∀ j : Fin 6, 3^h.val * test[j.val] ∈ offsets := by
  decide +kernel

def allow (x : ℤ) : Prop := x % 9 ≠ 1 ∧ x % 9 ≠ 8

theorem signed_triangle (a b c d : ℤ) (ha : 1 ≤ a) (hb : b ≤ 2)
    (hab : a ≤ b) (hc : 1 ≤ c) (hd : d ≤ 2) (hcd : c ≤ d) :
    allow (3*(a-c)+2*(b-d)) := by
  unfold allow
  omega

theorem full (x y z : ℤ) (hx : allow x) (hy : allow y) (hz : allow z)
    (h1 : x % 3 = y % 3) (h2 : x % 3 = z % 3)
    (d1 : x % 9 ≠ y % 9) (d2 : x % 9 ≠ z % 9) (d3 : y % 9 ≠ z % 9) :
    x % 3 = 0 := by
  unfold allow at *
  have H (w : ℤ) : w % 3 = w % 9 % 3 := by omega
  have h (w : ℤ) (hw : allow w) :
      (w%3 = 1 → (w%9 = 4 ∨ w%9 = 7)) ∧
      (w%3 = 2 → (w%9 = 2 ∨ w%9 = 5)) := by
    have := H w
    unfold allow at hw
    omega
  have := h x hx
  have := h y hy
  have := h z hz
  omega

theorem contradiction (x : ℕ → ℤ)
    (mask : ∀ j ∈ test, allow (x j))
    (same : ∀ i ∈ test, ∀ j ∈ test, i%3 = j%3 ↔ (x i)%3 = (x j)%3)
    (injective : ∀ i ∈ test, ∀ j ∈ test, i ≠ j → (x i)%9 ≠ (x j)%9) :
    False := by
  have h0 : 0 ∈ test := by decide
  have h1 : 1 ∈ test := by decide
  have h3 : 3 ∈ test := by decide
  have h4 : 4 ∈ test := by decide
  have h6 : 6 ∈ test := by decide
  have h7 : 7 ∈ test := by decide
  have left := full _ _ _ (mask 0 h0) (mask 3 h3) (mask 6 h6)
    ((same 0 h0 3 h3).mp rfl) ((same 0 h0 6 h6).mp rfl)
    (injective 0 h0 3 h3 (by decide))
    (injective 0 h0 6 h6 (by decide)) (injective 3 h3 6 h6 (by decide))
  have right := full _ _ _ (mask 1 h1) (mask 4 h4) (mask 7 h7)
    ((same 1 h1 4 h4).mp rfl) ((same 1 h1 7 h7).mp rfl)
    (injective 1 h1 4 h4 (by decide))
    (injective 1 h1 7 h7 (by decide)) (injective 4 h4 7 h7 (by decide))
  have := (same 0 h0 1 h1).mpr (left.trans right.symm)
  omega

#print axioms covering
#print axioms signed_triangle
#print axioms contradiction
end CollatzSparse
