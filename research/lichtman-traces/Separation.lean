import Mathlib.Combinatorics.Nullstellensatz
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The gap-polynomial separation bound

If the consecutive Frobenius gap identities hold, the length is at
least one more than a triangular number. This file proves the polynomial
step directly by grid interpolation. The trace-to-gap translation, the
factorial bound, and the sharp construction are written arguments.
-/
namespace TraceSeparation
open Finset MvPolynomial
variable {ι K : Type*} [Fintype ι] [CommRing K] [IsDomain K]

/-- Isolate a distinguished base in a vanishing sequence of moments.
No separation among the other bases is needed. -/
lemma isolate (d : ι) (x : ι → K) (C : Finset K) (hx : x d ∉ C)
    (p : ι → K) (hp : ∀ i, i ≠ d → x i ∉ C → p i = 0)
    (hm : ∀ n ≤ C.card, ∑ i, x i ^ n * p i = 0) : p d = 0 := by
  classical
  induction C using Finset.induction_on generalizing p with
  | empty =>
    have h := hm 0 (by simp)
    rw [sum_eq_single d] at h
    · simpa using h
    · intro i _ hi
      simp [hp i hi (by simp)]
    · simp
  | @insert a C ha ih =>
    have hda : x d ≠ a := fun e => hx (by simp [e])
    have hdc : x d ∉ C := fun h => hx (mem_insert_of_mem h)
    have hw : (x d - a) * p d = 0 := by
      apply ih hdc (fun i => (x i - a) * p i)
      · intro i hi hxi
        by_cases he : x i = a
        · simp [he]
        · simp [hp i hi (by simp [he,hxi])]
      · intro n hn
        have he := hm (n+1) (by rw [card_insert_of_notMem ha]; omega)
        have he' := hm n (by rw [card_insert_of_notMem ha]; omega)
        calc
          _ = ∑ i, (x i ^ (n+1) * p i - a * (x i ^ n * p i)) := by
            apply sum_congr rfl
            intro i _
            ring
          _ = 0 := by rw [sum_sub_distrib, ← mul_sum, he, he']; ring
    exact (mul_eq_zero.mp hw).resolve_left (sub_ne_zero.mpr hda)

lemma stair (s : Finset ℕ) :
    s.card * (s.card - 1) ≤ 2 * ∑ i ∈ s, i := by
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    rcases s.eq_empty_or_nonempty with h|h
    · simp [h]
    let a := s.max' h
    have ha : a ∈ s := max'_mem s h
    have hs : s ⊆ range (a+1) := fun i hi => mem_range.mpr
      (Nat.lt_succ_of_le (le_max' s i hi))
    have hb := card_le_card hs
    rw [card_range] at hb
    have hh := ih (s.erase a) (erase_ssubset ha)
    rw [card_erase_of_mem ha] at hh
    rw [← sum_erase_add s (fun i => i) ha]
    have hpos := Finset.card_pos.mpr h
    rcases Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hpos) with ⟨m, he⟩
    rw [he] at hh hb ⊢
    simp only [Nat.succ_sub_one] at hh ⊢
    cases m with
    | zero => simp
    | succ m =>
      rw [Nat.succ_sub_one] at hh
      nlinarith

omit [Fintype ι] in
lemma image_sum (s : Finset ι) (f : ι → ℕ) :
    ∑ v ∈ s.image f, v ≤ ∑ i ∈ s, f i := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    rw [image_insert, sum_insert ha]
    by_cases h : f a ∈ image f s
    · rw [insert_eq_of_mem h]; omega
    · rw [sum_insert h]; omega

/-- Polynomial form of the consecutive degree bound. One can work
over any infinite extension of the binary field. Here t records a
nonzero top monomial of P d, and L is degree plus number of slots. -/
theorem triangular [Infinite K] (d : ι) (P : ι → MvPolynomial ι K)
    (r L : ℕ) (t : ι →₀ ℕ)
    (ht : (P d).coeff t ≠ 0) (hdeg : (P d).totalDegree = t.degree)
    (hlen : t.degree + Fintype.card ι = L)
    (hid : ∀ n < r, ∑ i, (X i)^n * P i = 0) :
    r * (r + 1) + 2 ≤ 2 * L := by
  classical
  let e := Infinite.natEmbedding K
  let label := fun (i : ι) (j : ℕ) => e (2*j + if i = d then 1 else 0)
  let grid := fun i => (range (t i + 1)).image (label i)
  have enough : ∀ i, t i < (grid i).card := by
    intro i
    have hk : Function.Injective (label i) := by
      intro a b he
      have := e.injective he
      omega
    unfold grid
    rw [card_image_of_injective _ hk, card_range]
    omega
  obtain ⟨x,hx,hne⟩ :=
    combinatorial_nullstellensatz_exists_eval_ne_zero (P d) t ht hdeg grid enough
  have he : ∀ i, ∃ j, j ≤ t i ∧ label i j = x i := by
    intro i
    obtain ⟨j,hj,heq⟩ := mem_image.mp (hx i)
    exact ⟨j, Nat.le_of_lt_succ (mem_range.mp hj), heq⟩
  choose u hu hx' using he
  let A : Finset ι := univ.erase d
  let J := A.image u
  let C := J.image (fun n => e (2*n))
  have hh : x d ∉ C := by
    intro h
    obtain ⟨n,_,hn⟩ := mem_image.mp h
    rw [← hx' d] at hn
    have ht' := e.injective hn
    simp only [ite_true] at ht'
    omega
  have hC : r ≤ C.card := by
    by_contra! hsmall
    apply hne
    apply isolate d x C hh (fun i => eval x (P i))
    · intro i hi hnot
      exfalso
      apply hnot
      refine mem_image.mpr ⟨u i, mem_image.mpr ⟨i,by simp [A,hi],rfl⟩, ?_⟩
      simpa [label, hi] using hx' i
    · intro n hn
      simpa using congrArg (eval x) (hid n (by omega))
  have hJ : r ≤ J.card := hC.trans card_image_le
  have hA : J.card ≤ Fintype.card ι - 1 := by
    have hc : A.card = Fintype.card ι - 1 := by simp [A]
    exact (card_image_le (s:=A) (f:=u)).trans hc.le
  have hpos : 0 < Fintype.card ι := Fintype.card_pos_iff.mpr ⟨d⟩
  have hs : (∑ v ∈ J, v) ≤ t.degree := by
    rw [Finsupp.degree_eq_sum]
    refine (image_sum A u).trans ?_
    calc
      _ ≤ ∑ i ∈ A, t i := sum_le_sum (fun i _ => hu i)
      _ ≤ ∑ i, t i := sum_le_univ_sum_of_nonneg (fun i => Nat.zero_le _)
  have hprod := stair J
  have hr : r + 1 ≤ Fintype.card ι := by omega
  have hm : r * (r-1) ≤ J.card * (J.card-1) :=
    Nat.mul_le_mul hJ (Nat.sub_le_sub_right hJ 1)
  cases r with
  | zero => omega
  | succ r =>
    rw [Nat.succ_sub_one] at hm
    nlinarith

#print axioms triangular
end TraceSeparation
