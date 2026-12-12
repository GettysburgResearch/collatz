import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Int.GCD
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Tactic.Ring

/-!
A restriction on using arbitrary projectively approximable slopes in
logarithmic interpolation. The asymptotic passage to irrationality
exponents is given in PROJECTIVE_PACKING.md.
-/
namespace Collatz.ProjectivePacking

lemma snap {a b c d : ℤ}
    (h : |(a : ℝ)*b - (c : ℝ)*d| < 1) : a*b = c*d := by
  have s : |((a*b-c*d : ℤ) : ℝ)| < 1 := by
    simpa only [Int.cast_sub, Int.cast_mul] using h
  rw [abs_lt] at s
  have lo : -1 < a*b-c*d := by
    exact Int.cast_lt (R := ℝ) |>.mp (by simpa using s.1)
  have hi : a*b-c*d < 1 := by
    exact Int.cast_lt (R := ℝ) |>.mp (by simpa using s.2)
  omega

/-- The approximating integers lie on an exact rational geometric
progression. The leading entry pays all denominator powers. -/
theorem denominator {x : ℕ → ℤ} {p q : ℤ} {n : ℕ}
    (ne : x 0 ≠ 0) (red : Nat.Coprime q.natAbs p.natAbs)
    (ratio : q * x 1 = p * x 0)
    (small : ∀ i < n, |(x 0 : ℝ)*x (i+1) - (x 1 : ℝ)*x i| < 1) :
    q.natAbs ^ n ∣ (x 0).natAbs := by
  have exactStep (i : ℕ) (hi : i < n) : q * x (i+1) = p * x i := by
    apply mul_left_cancel₀ ne
    calc
      _ = q * (x 0 * x (i+1)) := by ring
      _ = q * (x 1 * x i) := by rw [snap (small i hi)]
      _ = _ := by rw [← mul_assoc, ratio]; ring
  have advance (m : ℕ) (hm : m ≤ n) : q^m * x m = p^m * x 0 := by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [pow_succ, mul_assoc, exactStep m hm]
      calc
        _ = p * (q^m * x m) := by ring
        _ = _ := by rw [ih (by omega)]; ring
  have div : q^n ∣ p^n * x 0 := ⟨x n, (advance n le_rfl).symm⟩
  have d := Int.natAbs_dvd_natAbs.mpr div
  rw [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_pow] at d
  exact (red.pow n n).dvd_of_dvd_mul_left d

abbrev Lattice (r : ℕ) := Fin r → ℤ

def Box {r : ℕ} (J : Fin r → ℕ) (a : Lattice r) : Prop :=
  ∀ k, -(J k : ℤ) ≤ a k ∧ a k ≤ J k

/-- A collision of the adjacent differences a_i − b_{i+1} would give
a chain with one extra step. The map F is multiplication by the ratio
of logarithms on the vector of real slope values. -/
theorem pack {r n : ℕ} {G : Type*} [AddCommGroup G] {T : Type*} [Fintype T]
    (J : Fin r → ℕ) (φ : Lattice r →+ G) (F : G →+ G)
    (a b : T → Lattice r)
    (ha : ∀ i, Box J (a i)) (hb : ∀ i, Box J (b i))
    (rule : ∀ i, φ (a i) = F (φ (b i)))
    (dist : Function.Injective (fun i => φ (b i)))
    (noChain : ∀ u v : Fin (n+1) → Lattice r,
      (∀ i, φ (u i) = F (φ (v i))) →
      (∀ i : Fin n, u i.castSucc = v i.succ) →
      ∀ i, φ (v i) = 0) :
    Fintype.card T ^ (n+1) ≤ (∏ k, (4 * J k + 1)) ^ n := by
  let f : (Fin (n+1) → T) → Fin n → (k : Fin r) → Fin (4 * J k + 1) :=
    fun t i k => ⟨(a (t i.castSucc) k - b (t i.succ) k + 2 * J k).toNat, by
      have := ha (t i.castSucc) k
      have := hb (t i.succ) k
      omega⟩
  have inj : Function.Injective f := by
    intro t s h
    let u := fun i => a (t i) - a (s i)
    let v := fun i => b (t i) - b (s i)
    have rel : ∀ i, φ (u i) = F (φ (v i)) := by
      intro i
      simp only [u, v, map_sub, rule]
    have chain : ∀ i : Fin n, u i.castSucc = v i.succ := by
      intro i
      funext k
      have hk := Fin.mk.inj (congrFun (congrFun h i) k)
      change (a (t i.castSucc) k - b (t i.succ) k + 2 * J k).toNat =
        (a (s i.castSucc) k - b (s i.succ) k + 2 * J k).toNat at hk
      have := ha (t i.castSucc) k
      have := ha (s i.castSucc) k
      have := hb (t i.succ) k
      have := hb (s i.succ) k
      simp only [u, v, Pi.sub_apply]
      omega
    funext i
    apply dist
    have zero := noChain u v rel chain i
    rw [show v i = b (t i) - b (s i) from rfl, map_sub] at zero
    exact sub_eq_zero.mp zero
  have count := Fintype.card_le_of_injective f inj
  simpa only [Fintype.card_fun, Fintype.card_pi, Fintype.card_fin] using count

end Collatz.ProjectivePacking

#print axioms Collatz.ProjectivePacking.denominator
#print axioms Collatz.ProjectivePacking.pack
