import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Nat.ModEq

/-!
Finite arithmetic for FULL_WINDOWS.md.
First limit the number of inputs with exceptional parity words.
Then control the size and spread of an image at a common odd clock.
-/

namespace FullWindows

def step (x : ℕ) : ℕ := if x % 2 = 0 then x / 2 else 3 * (x / 2) + 2

def bits : ℕ → ℕ → List ℕ
  | 0, _ => []
  | n + 1, x => x % 2 :: bits n (step x)

/-- One word can occur only in one residue class. -/
theorem same_word {n x y : ℕ} (h : bits n x = bits n y) : x ≡ y [MOD 2 ^ n] := by
  induction n generalizing x y with
  | zero => simp [Nat.ModEq]; omega
  | succ n ih =>
    simp only [bits, List.cons.injEq] at h
    have h₁ := ih h.2
    have h₂ : x / 2 ≡ y / 2 [MOD 2 ^ n] := by
      unfold step at h₁
      rw [h.1] at h₁
      split at h₁
      · exact h₁
      · exact Nat.ModEq.cancel_left_of_coprime
          ((show Nat.Coprime 2 3 by decide).pow_left n) (h₁.add_right_cancel' 2)
    have ex : x = 2 * (x / 2) + x % 2 := by omega
    have ey : y = 2 * (y / 2) + y % 2 := by omega
    rw [ex, ey, h.1, pow_succ', ← h.1]
    exact (h₂.mul_left' 2).add_right _

/-- A list of bad words occupies at most this many points of an arbitrary interval. -/
theorem exceptional {m a w : ℕ} (s : Finset ℕ) (bad : Finset (List ℕ))
    (rangeS : ∀ x ∈ s, a ≤ x ∧ x ≤ a + w)
    (marked : ∀ x ∈ s, bits m x ∈ bad) :
    s.card ≤ bad.card * (w / 2 ^ m + 1) := by
  let f : ℕ → List ℕ × ℕ := fun x => (bits m x, (x - a) / 2 ^ m)
  let t := bad ×ˢ Finset.range (w / 2 ^ m + 1)
  have h : s.card ≤ t.card := by
    apply Finset.card_le_card_of_injOn f
    · intro x hx
      apply Finset.mem_product.mpr
      refine ⟨marked _ hx, Finset.mem_range.mpr (Nat.lt_succ_of_le ?_)⟩
      have h := rangeS x hx
      exact Nat.div_le_div_right (by omega)
    · intro x hx y hy hxy
      have hbits : bits m x = bits m y := congrArg Prod.fst hxy
      have hdiv : (x - a) / 2 ^ m = (y - a) / 2 ^ m := congrArg Prod.snd hxy
      have ha := rangeS x hx
      have hb := rangeS y hy
      have p : 0 < 2 ^ m := Nat.pow_pos (by decide)
      have h₁ := Nat.lt_div_mul_add (a := x - a) p
      have h₂ := Nat.lt_div_mul_add (a := y - a) p
      have h₃ := Nat.div_mul_le_self (x - a) (2 ^ m)
      have h₄ := Nat.div_mul_le_self (y - a) (2 ^ m)
      rw [hdiv] at h₁ h₃
      exact (same_word hbits).eq_of_abs_lt (by rw [abs_lt]; constructor <;> omega)
  simpa [t] using h

/-- A length-n run with total binary cost t and T_j ≤ 2j+e before the end. -/
def Run (n t e x y : ℕ) : Prop :=
  ∃ X T : ℕ → ℕ, X 0 = x ∧ T 0 = 0 ∧ X n = y ∧ T n = t ∧
    ∀ j < n, T j ≤ 2 * j + e ∧
      ∃ g : ℕ, 0 < g ∧ T (j+1) = T j + g ∧ 2 ^ g * X (j+1) = 3 * X j + 1

/-- The finite affine error is at most 2^e (4^n - 3^n). -/
theorem affine {n t e x y : ℕ} (h : Run n t e x y) :
    3^n * x ≤ 2^t * y ∧
    2^t * y + 2^e * 3^n ≤ 3^n * x + 2^e * 4^n := by
  induction n generalizing t y with
  | zero =>
    obtain ⟨X, T, hx, ht, hy, hv, _⟩ := h
    have : x = y := hx.symm.trans hy
    have : t = 0 := hv.symm.trans ht
    subst t
    simp_all
  | succ n ih =>
    obtain ⟨X, T, hx, ht, hy, hv, hsteps⟩ := h
    have hi : Run n (T n) e x (X n) :=
      ⟨X, T, hx, ht, rfl, rfl, fun j hj => hsteps j (Nat.lt_succ_of_lt hj)⟩
    obtain ⟨h₁, h₂⟩ := ih hi
    obtain ⟨hb, g, _, hg, hs⟩ := hsteps n (Nat.lt_succ_self _)
    have hc : 2 ^ T n ≤ 2^e * 4^n := by
      have p := Nat.pow_le_pow_right (show 0 < 2 by decide) hb
      rw [pow_add, pow_mul, mul_comm] at p
      exact p
    rw [← hv, ← hy, hg, pow_add 2, mul_assoc (2 ^ T n), hs, pow_succ, pow_succ]
    constructor <;> nlinarith only [h₁, h₂, hc, Nat.zero_le (2 ^ T n)]

/-- The same endpoint determines the start up to a short interval. -/
theorem fiber {n t e x x' y : ℕ} (h : Run n t e x y) (h' : Run n t e x' y) :
    x < x' + (2^e * 4^n / 3^n + 1) := by
  have h₁ := (affine h).1
  have h₂ := (affine h').2
  have p : 0 < 3^n := Nat.pow_pos (by decide)
  have q := Nat.lt_mul_div_succ (2^e * 4^n) p
  apply Nat.lt_of_mul_lt_mul_left (a := 3^n)
  rw [Nat.mul_add]
  omega

/-- At a common binary cost t, there is little loss of distinct inputs. -/
theorem image_size {n t e : ℕ} (s : Finset ℕ) (f : ℕ → ℕ)
    (h : ∀ x ∈ s, Run n t e x (f x)) :
    s.card ≤ (s.image f).card * (2^e * 4^n / 3^n + 1) := by
  let l := 2^e * 4^n / 3^n + 1
  let d := s.image f ×ˢ Finset.range l
  have hc : s.card ≤ d.card := by
    apply Finset.card_le_card_of_injOn (fun x => (f x, x % l))
    · intro x hx
      exact Finset.mem_product.mpr ⟨Finset.mem_image_of_mem f hx,
        Finset.mem_range.mpr (Nat.mod_lt _ (Nat.succ_pos _))⟩
    · intro x hx y hy he
      have hf : f x = f y := congrArg Prod.fst he
      have hr : x ≡ y [MOD l] := congrArg Prod.snd he
      have h₁ := h x hx
      have h₂ := h y hy
      rw [hf] at h₁
      have h₃ : x < y + l := fiber h₁ h₂
      have h₄ : y < x + l := fiber h₂ h₁
      exact hr.eq_of_abs_lt (by rw [abs_lt]; constructor <;> omega)
  simpa [d, l] using hc

/-- A common terminal clock also confines the new points to a shorter interval. -/
theorem image_spread {n t e w : ℕ} (s : Finset ℕ) (f : ℕ → ℕ)
    (h : ∀ x ∈ s, Run n t e x (f x))
    (width : ∀ x ∈ s, ∀ x' ∈ s, x ≤ x' + w) :
    ∀ y ∈ s.image f, ∀ y' ∈ s.image f,
      y ≤ y' + (3^n * w + 2^e * 4^n) / 2^t := by
  intro y hy y' hy'
  obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
  obtain ⟨x', hx', rfl⟩ := Finset.mem_image.mp hy'
  have h₁ := (affine (h x hx)).2
  have h₂ := (affine (h x' hx')).1
  have h₃ := Nat.mul_le_mul_left (3^n) (width x hx x' hx')
  rw [Nat.mul_add] at h₃
  have p : 0 < 2^t := Nat.pow_pos (by decide)
  have u : f x - f x' ≤ (3^n * w + 2^e * 4^n) / 2^t := by
    rw [Nat.le_div_iff_mul_le p, Nat.mul_comm, Nat.mul_sub_left_distrib]
    omega
  omega

#print axioms exceptional
#print axioms affine
#print axioms image_size
#print axioms image_spread

end FullWindows
