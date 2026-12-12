import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Nat.ModEq
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
The finite encoding bound used in WINDOW_CODES. The observation index
can be arbitrary. Each observation takes one fixed residue and is
within a thin strip around an affine function of the launch value.
Only pairwise strip inequalities are used.
-/
namespace Boreal.WindowCodes

open Finset
variable {α β : Type}

def mix (D : ℕ) (X : α → ℕ) {k : ℕ} (s : Fin k → α) : ℕ :=
  ∑ i : Fin k, D ^ i.val * X (s i)

lemma mix_succ (D : ℕ) (X : α → ℕ) {k : ℕ} (s : Fin (k + 1) → α) :
    mix D X s = X (s 0) + D * mix D X (fun i : Fin k => s i.succ) := by
  unfold mix
  rw [Fin.sum_univ_succ, mul_sum]
  simp only [Fin.val_zero, pow_zero, one_mul, Fin.val_succ, pow_succ]
  congr 1
  apply sum_congr rfl
  intro _ _
  ring

lemma mass {D : ℕ} (hD : 2 ≤ D) (k : ℕ) :
    (∑ i : Fin k, D ^ i.val) ≤ D^k := by
  suffices a : (∑ i : Fin k, D ^ i.val) < D ^ k from a.le
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Fin.sum_univ_succ]
    simp only [Fin.val_succ, Fin.val_zero, pow_zero, pow_succ, ← sum_mul]
    have a := Nat.mul_le_mul_right D ih
    nlinarith

lemma mix_le {D S : ℕ} {X : α → ℕ} (hD : 2 ≤ D) (h : ∀ i, X i ≤ S)
    {k : ℕ} (s : Fin k → α) : mix D X s ≤ D ^ k * S := by
  apply le_trans _ (Nat.mul_le_mul_right S (mass hD k))
  rw [sum_mul]
  exact sum_le_sum fun i _ => Nat.mul_le_mul_left _ (h (s i))

lemma mix_congr {D q : ℕ} {Y : α → ℕ} (h : ∀ i j, Y i ≡ Y j [MOD q])
    {k : ℕ} (s t : Fin k → α) : mix D Y s ≡ mix D Y t [MOD q] := by
  induction k with
  | zero => simp [mix, Nat.ModEq]
  | succ k ih =>
    rw [mix_succ, mix_succ]
    exact (h _ _).add ((ih _ _).mul_left D)

lemma strip {D a b R : ℕ} {X Y : α → ℕ} (hD : 2 ≤ D)
    (h : ∀ i j, b * Y i + a * X j ≤ b * Y j + a * X i + b * R)
    {k : ℕ} (s t : Fin k → α) :
    b * mix D Y s + a * mix D X t ≤
      b * mix D Y t + a * mix D X s + b * (D ^ k * R) := by
  have aux := Nat.mul_le_mul_left b (Nat.mul_le_mul_right R (mass hD k))
  refine le_trans ?_ (Nat.add_le_add_left aux _)
  unfold mix
  simp only [mul_sum, sum_mul, ← sum_add_distrib]
  apply sum_le_sum
  intro i _
  have h' := Nat.mul_le_mul_left (D ^ i.val) (h (s i) (t i))
  linarith

lemma decode {D : ℕ} (hD : 2 ≤ D) {Y : β → α → ℕ}
    (h : ∀ i j, (∀ v, Y v i ≡ Y v j [MOD D]) → i = j)
    {k : ℕ} {s t : Fin k → α}
    (he : ∀ v, mix D (Y v) s = mix D (Y v) t) :
    s = t := by
  induction k with
  | zero => ext i; exact Fin.elim0 i
  | succ k ih =>
    simp only [mix_succ] at he
    have h0 : s 0 = t 0 := by
      apply h
      intro v
      have l := congrArg (fun u => u % D) (he v)
      simpa only [Nat.add_mul_mod_self_left, Nat.ModEq] using l
    have hs : (fun i : Fin k => s i.succ) = (fun i : Fin k => t i.succ) := by
      apply ih
      intro v
      have l := he v
      rw [h0] at l
      exact Nat.mul_left_cancel (by omega) (Nat.add_left_cancel l)
    funext i
    cases i using Fin.cases with
    | zero => exact h0
    | succ j => exact congrFun hs j

lemma small {a b q Q R X Y U V : ℕ}
    (hQ : 0 < Q) (hb : 0 < b) (ha : a ≤ 2*b)
    (hq : Q ≤ q) (hR : 2*R ≤ Q)
    (hs : b*U + a*Y ≤ b*V + a*X + b*R)
    (he : (4*X) / Q = (4*Y) / Q) : U < V + q := by
  have hxy : 4*X < 4*Y + Q := by
    have aux := (Nat.div_lt_iff_lt_mul hQ).mp
      (show (4*X) / Q < (4*Y) / Q + 1 by omega)
    rw [Nat.add_mul, Nat.one_mul] at aux
    exact lt_of_lt_of_le aux (Nat.add_le_add_right (Nat.div_mul_le_self _ _) Q)
  have hx' : a * (4 * X) < a * (4 * Y) + 2*b*Q := by
    by_cases hz : a = 0
    · subst a; simp [hb, hQ]
    · have hx2 := (Nat.mul_lt_mul_left (show 0 < a by omega)).mpr hxy
      nlinarith [Nat.mul_le_mul_right Q ha]
  apply (Nat.mul_lt_mul_left hb).mp
  nlinarith [Nat.mul_le_mul_left b hR, Nat.mul_le_mul_left b hq]

lemma cancel {D k q r : ℕ} {Y Z : α → ℕ}
    (hy : ∀ i, Y i = q * Z i + r)
    (hq : 0 < q) {s t : Fin k → α} (he : mix D Y s = mix D Y t) :
    mix D Z s = mix D Z t := by
  have aux (x : Fin k → α) :
      mix D Y x = q * mix D Z x + (∑ i : Fin k, D ^ i.val) * r := by
    unfold mix
    rw [mul_sum, sum_mul, ← sum_add_distrib]
    apply sum_congr rfl
    intro i _
    rw [hy]
    ring
  rw [aux, aux] at he
  exact Nat.mul_left_cancel hq (Nat.add_right_cancel he)

theorem count [Fintype α] {D S Q R k : ℕ}
    {a b q r : β → ℕ} {X : α → ℕ} {Y Z : β → α → ℕ}
    (hQ : 0 < Q) (hD : 2 ≤ D) (hR : 2 * (D ^ k * R) ≤ Q)
    (hb : ∀ v, 0 < b v) (ha : ∀ v, a v ≤ 2*b v)
    (hq : ∀ v, Q ≤ q v) (hX : ∀ i, X i ≤ S)
    (hy : ∀ v i, Y v i = q v * Z v i + r v)
    (hs : ∀ v i j, b v * Y v i + a v * X j ≤
      b v * Y v j + a v * X i + b v * R)
    (hid : ∀ i j, (∀ v, Z v i ≡ Z v j [MOD D]) → i = j) :
    Fintype.card α ^ k ≤ 4 * (D ^ k * S) / Q + 1 := by
  let f : (Fin k → α) → Fin (4 * (D ^ k * S) / Q + 1) :=
    fun s => ⟨4 * mix D X s / Q,
      Nat.lt_succ_of_le (Nat.div_le_div_right (Nat.mul_le_mul_left _ (mix_le hD hX s)))⟩
  have hf : Function.Injective f := by
    intro s t he
    have hft : (4 * mix D X s) / Q = (4 * mix D X t) / Q := congrArg Fin.val he
    apply decode hD hid
    intro v
    apply cancel (hy v) (lt_of_lt_of_le hQ (hq v)) (D := D)
    have hc' : mix D (Y v) s ≡ mix D (Y v) t [MOD q v] := by
      apply mix_congr
      intro i j
      rw [hy, hy, Nat.add_comm _ (r v), Nat.add_comm _ (r v)]
      simp [Nat.ModEq]
    exact le_antisymm
      (hc'.le_of_lt_add (small hQ (hb v) (ha v) (hq v) hR
        (strip hD (hs v) s t) hft))
      (hc'.symm.le_of_lt_add (small hQ (hb v) (ha v) (hq v) hR
        (strip hD (hs v) t s) hft.symm))
  simpa only [Fintype.card_fun, Fintype.card_fin] using Fintype.card_le_of_injective f hf

#print axioms count
end Boreal.WindowCodes
