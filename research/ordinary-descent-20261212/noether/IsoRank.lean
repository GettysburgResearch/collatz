import IsoIsolation

/-!
Rank on every column tail using directed pair separation as an explicit input.
The input is the qualitative part of the cited pair theorem. It is not an
axiom. The coefficient ring need not have characteristic zero.
-/

namespace Iso

variable {R : Type}

def HighInvariant (f : ℤ → R) : Prop :=
  ∃ h : ℤ, ∀ x ≥ h, f x = f (shortcut x)

def Separates [Ring R] (f : ℤ → R) : Prop :=
  ∀ A B : Arm, ok A → ok B → A ≠ B →
  ∀ k : ℤ, ∃ z ≥ k, f (value A z) = 1 ∧ f (value B z) = 0

private lemma high_word {f : ℤ → R} (hf : HighInvariant f) (w : Word) (A : Arm) :
    ∃ M : ℤ, ∀ z ≥ M, f (value A (2^w.length*z+bits w)) = f (value (run A w) z) := by
  obtain ⟨h,hf⟩ := hf
  induction w generalizing A with
  | nil => exact ⟨0,by intros; simp [bits]⟩
  | cons e w ih =>
    obtain ⟨M,hM⟩ := ih (step A e)
    refine ⟨max M (max 0 (h-A.b)),?_⟩
    intro z hz
    let y := 2^w.length*z + bits w
    have hy : z ≤ y := by
      have h₁ := (bits_bound w).1
      have h₂ : 1 ≤ (2:ℤ)^w.length := one_le_pow₀ (by decide)
      unfold y
      nlinarith [mul_nonneg (sub_nonneg.mpr h₂) (show 0 ≤ z by omega)]
    have hi : h ≤ value A (2*y+e.toNat) := by
      have hp : 1 ≤ (3:ℤ)^A.g := one_le_pow₀ (by decide)
      have hq : h ≤ 2*y+(e.toNat:ℤ)+A.b := by omega
      unfold value
      nlinarith [mul_nonneg (sub_nonneg.mpr hp) (show 0 ≤ 2*y+(e.toNat:ℤ) by omega)]
    rw [run_cons,← hM z (by omega),step_value,List.length_cons,bits,pow_succ,
      show (2:ℤ)^w.length*2*z+((e.toNat:ℤ)+2*bits w)=2*y+e.toNat by unfold y; ring]
    exact hf _ hi

private lemma read_row {f : ℤ → R} (hf : HighInvariant f) (w : Word)
    (S : Finset Arm) (N : ℤ) :
    ∃ M : ℤ, ∀ z ≥ M, N ≤ 2^w.length*z+bits w ∧
      ∀ A ∈ S, f (value A (2^w.length*z+bits w)) = f (value (run A w) z) := by
  induction S using Finset.induction_on with
  | empty =>
    refine ⟨max N 0,?_⟩
    intro z hz
    have h₁ := (bits_bound w).1
    have h₂ : 1 ≤ (2:ℤ)^w.length := one_le_pow₀ (by decide)
    have hq : N ≤ z := by omega
    exact ⟨by nlinarith [mul_nonneg (sub_nonneg.mpr h₂) (show 0 ≤ z by omega)],
       by simp⟩
  | @insert A S _ ih =>
    obtain ⟨M,hM⟩ := ih
    obtain ⟨K,hK⟩ := high_word hf w A
    refine ⟨max M K,?_⟩
    intro z hz
    obtain ⟨h₁,h₂⟩ := hM z (by omega)
    refine ⟨h₁,?_⟩
    intro X hX
    rcases Finset.mem_insert.mp hX with rfl|hx
    · exact hK z (by omega)
    · exact h₂ X hx

private lemma extra (A : Arm) (ha : ok A) : ∃ B : Arm, ok B ∧ B ≠ A := by
  refine ⟨⟨A.g,A.b+3⟩,?_,?_⟩
  · intro h
    have := ha h
    simp only
    omega
  · intro h
    have := congrArg Arm.b h
    simp at this

variable [Ring R]

/-- A witness for any one least-grade row against every remaining row. -/
theorem isolate_color {f : ℤ → R} (hf : HighInvariant f) (hs : Separates f)
    (A : Arm) (S : Finset Arm) (ha : ok A) (hn : A∉S)
    (hg : ∀ X ∈ S, ok X ∧ A.g ≤ X.g) (N : ℤ) :
    ∃ z ≥ N, f (value A z) = 1 ∧ ∀ X ∈ S, f (value X z) = 0 := by
  rcases S.eq_empty_or_nonempty with hS|⟨B,hB⟩
  · obtain ⟨B,hb,he⟩ := extra A ha
    obtain ⟨z,hz,ht,_⟩ := hs A B ha hb he.symm N
    exact ⟨z,hz,ht,by simp [hS]⟩
  obtain ⟨w,h₁,h₂⟩ := isolate A S hn hg
  obtain ⟨M,hM⟩ := read_row hf w (insert A S) N
  have hne : run A w ≠ run B w := fun h => (ne_of_lt (h₁ B hB)) (congrArg Arm.g h)
  obtain ⟨z,hz,hA,hC⟩ := hs (run A w) (run B w) (run_ok ha w)
    (run_ok (hg B hB).1 w) hne M
  obtain ⟨hi,hj⟩ := hM z hz
  refine ⟨_,hi,(hj A (Finset.mem_insert_self _ _)).trans hA,?_⟩
  intro X hX
  rw [hj X (Finset.mem_insert_of_mem hX),h₂ X hX B hB,hC]

private lemma merge (A B : Arm) : ∃ w : Word, run A w = run B w := by
  let P := peak A B + (diff A B).natAbs
  have h₁ : (diff A B).natAbs ≤ P := by unfold P; omega
  have h₂ : P < 2^P := Nat.lt_two_pow_self
  have h₃ : (2:ℕ)^P ≤ 3^(4*P) :=
    (Nat.pow_le_pow_left (by decide) P).trans (Nat.pow_le_pow_right (by decide) (by omega))
  have hsmall : Small P A B := by
    have hp : peak A B ≤ P := by unfold P; omega
    unfold Small limit
    omega
  obtain ⟨_,h⟩ := uniform_merge P
  obtain ⟨w,_,he⟩ := h A B hsmall
  exact ⟨w,he⟩

private lemma join (S : Finset Arm) : ∃ w : Word, ∀ X ∈ S, ∀ Y ∈ S, run X w=run Y w := by
  induction S using Finset.induction_on with
  | empty => exact ⟨[],by simp⟩
  | @insert A S _ ih =>
    obtain ⟨w,hw⟩ := ih
    rcases S.eq_empty_or_nonempty with hs|⟨B,hB⟩
    · exact ⟨[],by simp [hs]⟩
    obtain ⟨u,hu⟩ := merge (run A w) (run B w)
    have aux : ∀ X ∈ insert A S, run X (w++u)=run (run B w) u := by
      intro X hX
      rw [run_append]
      rcases Finset.mem_insert.mp hX with rfl|hm
      · exact hu
      · rw [hw X hm B hB]
    exact ⟨w++u,fun X hX Y hY => (aux X hX).trans (aux Y hY).symm⟩

theorem zero_column {f : ℤ → R} (hf : HighInvariant f) (hs : Separates f)
    (S : Finset Arm) (hg : ∀ X ∈ S, ok X) (N : ℤ) :
    ∃ z ≥ N, ∀ X ∈ S, f (value X z) = 0 := by
  rcases S.eq_empty_or_nonempty with hS|⟨A,hA⟩
  · exact ⟨N,le_rfl,by simp [hS]⟩
  obtain ⟨w,hw⟩ := join S
  obtain ⟨M,hM⟩ := read_row hf w S N
  have ha := run_ok (hg A hA) w
  obtain ⟨B,hb,he⟩ := extra _ ha
  obtain ⟨z,hz,_,ht⟩ := hs B _ hb ha he M
  obtain ⟨hi,hj⟩ := hM z hz
  refine ⟨_,hi,?_⟩
  intro X hX
  rw [hj _ hX,hw X hX A hA,ht]

/-- Every eventually vanishing finite linear relation is trivial. -/
theorem coefficients {f : ℤ → R} (hf : HighInvariant f) (hs : Separates f)
    (S : Finset Arm) (hg : ∀ X ∈ S, ok X) (c : Arm → R) (d : R) (N : ℤ)
    (he : ∀ z ≥ N, d + ∑ X ∈ S, c X * f (value X z) = 0) :
    d=0 ∧ ∀ X ∈ S, c X=0 := by
  classical
  have hd : d=0 := by
    obtain ⟨z,hz,h0⟩ := zero_column hf hs S hg N
    have hj := he z hz
    rw [Finset.sum_eq_zero (fun X hX => by rw [h0 X hX,mul_zero]),add_zero] at hj
    exact hj
  refine ⟨hd,?_⟩
  by_contra! h
  obtain ⟨Y,hY,hc⟩ := h
  let U := S.filter (fun X => c X ≠ 0)
  obtain ⟨A,hA,hmin⟩ := U.exists_min_image Arm.g
    ⟨Y,Finset.mem_filter.mpr ⟨hY,hc⟩⟩
  obtain ⟨hAS,hAc⟩ := Finset.mem_filter.mp hA
  have h1 : ∀ X ∈ U.erase A, ok X ∧ A.g ≤ X.g := by
    intro X hX
    have hm := (Finset.mem_erase.mp hX).2
    exact ⟨hg X (Finset.mem_filter.mp hm).1,hmin _ hm⟩
  obtain ⟨z,hz,ha,h0⟩ := isolate_color hf hs A _ (hg A hAS) (Finset.notMem_erase _ _) h1 N
  have hj := he z hz
  rw [hd,zero_add,Finset.sum_eq_single_of_mem A hAS,ha,mul_one] at hj
  · exact hAc hj
  · intro X hX hx
    by_cases hc' : c X=0
    · rw [hc',zero_mul]
    · rw [h0 X (Finset.mem_erase.mpr ⟨hx,Finset.mem_filter.mpr ⟨hX,hc'⟩⟩),mul_zero]

#print axioms isolate_color
#print axioms zero_column
#print axioms coefficients

end Iso
