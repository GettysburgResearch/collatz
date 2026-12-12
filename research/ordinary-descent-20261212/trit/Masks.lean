import Carry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! Two independent complete residue lists for the Fourier weights
in MASKS. All finite decisions reduce in the kernel. -/
namespace OrdinaryDescent.Trit.Masks

def A (a : ℕ) : ℕ := (4^a - 1)/3
def B (b : ℕ) : ℕ := 2^54 * ((64^b - 1)/9)

set_option maxRecDepth 8000 in
set_option maxHeartbeats 4000000 in
theorem first_complete : ∀ j : Fin 27, ∃ a : Fin 27, A a.val % 27 = j.val := by
  decide +kernel

set_option maxRecDepth 8000 in
set_option maxHeartbeats 4000000 in
theorem second_complete : ∀ j : Fin 27, ∃ b : Fin 27, B b.val % 27 = j.val := by
  decide +kernel

theorem first_identity (a : ℕ) : 3 * A a + 1 = 4^a := by
  induction a with
  | zero => rfl
  | succ a ih =>
    unfold A at *
    rw [pow_succ]
    omega

theorem second_identity (b : ℕ) : 9 * B b + 2^54 = 2^54 * 64^b := by
  have aux : 9*((64^b-1)/9)+1 = 64^b := by
    induction b with
    | zero => rfl
    | succ b ih =>
      rw [pow_succ]
      omega
  have h := congrArg (fun k : ℕ => 2^54*k) aux
  rw [←h,B]
  ring

def numeral (e a b : ℕ) : ℕ :=
  2^e + 3*2^(54+6*b) + 9*2^(2*a)

theorem bounds {e a b l : ℕ} (he : 211 ≤ e) (he' : e ≤ 228)
    (ha : a < 27) (hb : b < 27) (hl : 230 ≤ l) :
    0 < l-e ∧ l-e < l-(54+6*b) ∧ l-(54+6*b) < l-2*a ∧ l-2*a ≤ l := by
  omega

theorem factor (e a b : ℕ) :
    numeral e a b = 2^e + 3*2^54 + 9 + 27*(A a + B b) := by
  rw [numeral,pow_add,pow_mul,pow_mul,
    show (2:ℕ)^6 = 64 by decide,show (2:ℕ)^2 = 4 by decide,
    ← first_identity a, ← second_identity b]
  ring

/-- The outermost power can enforce the required unit modulo 27,
independently of both lists. -/
theorem initial (z : ℤ) (hz : z % 3 ≠ 0) :
    ∃ e : ℕ, 211 ≤ e ∧ e ≤ 228 ∧ ∀ a b : ℕ,
      (numeral e a b : ℤ) ≡ z [ZMOD 27] := by
  obtain ⟨j,hj,h⟩ := cover_units 2 211 (z-3*2^54-9) (by omega)
  have h18 : j < 18 := hj
  refine ⟨211+j,by omega,by omega,?_⟩
  intro a b
  rw [factor]
  simp only [Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]
  rw [Int.add_modulus_mul_modEq_iff]
  have hh : (2:ℤ)^(211+j) ≡ z-3*2^54-9 [ZMOD 27] := h
  exact ((hh.add_right (3*2^54)).add_right 9).trans (by rw [show z-3*2^54-9+3*2^54+9=z by ring])

/-- Final congruence after the last, fixed odd step. -/
theorem terminal {Z H y u d R : ℤ}
    (h : 2*Z ≡ H*y-R-3*R*u [ZMOD d*3*R]) :
    ∃ x : ℤ, H*y = 2*Z+R+3*R*x ∧ x ≡ u [ZMOD d] := by
  obtain ⟨k,hk⟩ := Int.modEq_iff_add_fac.mp h
  refine ⟨u+d*k,?_,by simp⟩
  linear_combination hk

#print axioms first_complete
#print axioms second_complete
#print axioms bounds
#print axioms factor
#print axioms initial
#print axioms terminal
end OrdinaryDescent.Trit.Masks
