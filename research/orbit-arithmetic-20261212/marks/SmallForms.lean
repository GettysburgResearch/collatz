import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Int.ModEq
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-! Small auxiliary forms for the interpolation proof. Rows can be
monomials evaluated at the moving points after clearing denominators. -/
namespace OrbitAuxiliary
open Finset
variable {m d M R T : ℕ}

def form (c v : Fin d → ℤ) : ℤ := ∑ i, c i * v i

theorem size {c v : Fin d → ℤ} (hc : ∀ j, |c j| ≤ (M:ℤ))
    (hv : ∀ j, |v j| ≤ (T:ℤ)) : |form c v| ≤ ((d*M*T:ℕ):ℤ) := by
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  have h : ∀ i ∈ (univ : Finset (Fin d)), |c i * v i| ≤ (M:ℤ) * T := by
    intro i _
    rw [← Int.natCast_natAbs, Int.natAbs_mul, Nat.cast_mul, Int.natCast_natAbs, Int.natCast_natAbs]
    exact mul_le_mul_of_nonneg (hc i) (hv i) (abs_nonneg _) (by omega)
  have s := Finset.sum_le_card_nsmul _ _ _ h
  simpa only [card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_mul, mul_assoc] using s

def digit (u : Fin d → Fin (M+1)) (i : Fin d) : ℤ := (u i).val

theorem small_form (A : Fin m → Fin d → ℤ)
    (ha : ∀ i j, |A i j| ≤ (R:ℤ))
    (hbox : (2*(d*M*R)+1)^m < (M+1)^d) :
    ∃ c : Fin d → ℤ, c ≠ 0 ∧ (∀ j, |c j| ≤ (M:ℤ)) ∧ ∀ i, form c (A i) = 0 := by
  let B := d*M*R
  have b (u : Fin d → Fin (M+1)) (i : Fin m) : |form (digit u) (A i)| ≤ (B:ℤ) := by
    apply size _ (ha i)
    intro j
    unfold digit
    rw [abs_le]
    have := (u j).isLt
    omega
  let f : (Fin d → Fin (M+1)) → Fin m → Fin (2*B+1) :=
    fun u i => ⟨(form (digit u) (A i) + (B:ℤ)).toNat, by have := abs_le.mp (b u i); omega⟩
  obtain ⟨u,v,ne,eq⟩ := Fintype.exists_ne_map_eq_of_card_lt f (by
    simpa only [Fintype.card_fun, Fintype.card_fin] using hbox)
  refine ⟨fun j => digit u j - digit v j, ?_, ?_, ?_⟩
  · intro h
    apply ne
    funext j
    have e : digit u j - digit v j = 0 := congrFun h j
    unfold digit at e
    exact Fin.ext (by omega)
  · intro j
    unfold digit
    rw [abs_le]
    have := (u j).isLt
    have := (v j).isLt
    change -(M:ℤ) ≤ ((u j).val:ℤ) - (v j).val ∧ ((u j).val:ℤ) - (v j).val ≤ M
    omega
  · intro i
    have e := congrArg Fin.val (congrFun eq i)
    change (form (digit u) (A i) + (B:ℤ)).toNat = (form (digit v) (A i) + (B:ℤ)).toNat at e
    have bu := abs_le.mp (b u i)
    have bv := abs_le.mp (b v i)
    have h : form (digit u) (A i) = form (digit v) (A i) := by omega
    simp only [form, sub_mul, sum_sub_distrib]
    exact sub_eq_zero.mpr h

theorem transport (c v w : Fin d → ℤ) (g q : ℕ)
    (hu : Nat.Coprime g q) (he : form c w = 0)
    (h : ∀ j, w j ≡ (q:ℤ)*v j [ZMOD (g:ℤ)]) : g ∣ (form c v).natAbs := by
  have a (s : Finset (Fin d)) :
      (∑ j ∈ s, c j * w j) ≡ (q:ℤ)*(∑ j ∈ s, c j * v j) [ZMOD (g:ℤ)] := by
    induction s using Finset.induction_on with
    | empty => simp
    | @insert i s hi ih =>
      rw [sum_insert hi, sum_insert hi, mul_add]
      refine Int.ModEq.add ?_ ih
      rw [mul_left_comm (q:ℤ)]
      exact (h i).mul_left (c i)
  have z : form c w ≡ (q:ℤ)*form c v [ZMOD (g:ℤ)] := a univ
  rw [he] at z
  have hh := Int.natAbs_dvd_natAbs.mpr (Int.modEq_zero_iff_dvd.mp z.symm)
  rw [Int.natAbs_mul] at hh
  exact hu.dvd_of_dvd_mul_left hh

theorem joint (A : Fin m → Fin d → ℤ) (v : Fin d → ℤ) (g q : Fin m → ℕ)
    (ha : ∀ i j, |A i j| ≤ (R:ℤ)) (hv : ∀ j, |v j| ≤ (T:ℤ))
    (hbox : (2*(d*M*R)+1)^m < (M+1)^d)
    (hu : ∀ i, Nat.Coprime (g i) (q i))
    (h : ∀ i j, A i j ≡ (q i:ℤ)*v j [ZMOD (g i:ℤ)])
    (hind : ∀ c : Fin d → ℤ, c ≠ 0 → (∀ j, |c j| ≤ (M:ℤ)) → form c v ≠ 0) :
    ∃ N : ℕ, 0 < N ∧ N ≤ d*M*T ∧ ∀ i, g i ∣ N := by
  obtain ⟨c,ne,hc,hz⟩ := small_form A ha hbox
  have hf := hind c ne hc
  have b := size hc hv
  rw [← Int.natCast_natAbs] at b
  refine ⟨(form c v).natAbs, by omega, by omega, ?_⟩
  exact fun i => transport c v (A i) (g i) (q i) (hu i) (hz i) (h i)

#print axioms joint
end OrbitAuxiliary
