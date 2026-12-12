import IsoBasic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Pi

/-!
A deterministic stabilization word. Alternate choices for each visited
zero-digit parity pattern. A decreasing integer quadratic weight bounds a
selected pair's offset without imposing a time bound or a probability law.
-/

namespace Iso

def peak (A B : Arm) : ℕ := max A.g B.g

def diff (A B : Arm) : ℤ :=
  3^(peak A B - A.g) * A.b - 3^(peak A B - B.g) * B.b

def limit (P : ℕ) : ℕ := 14*3^(4*P)

def Small (P : ℕ) (A B : Arm) : Prop :=
  peak A B ≤ A.g + P ∧ peak A B ≤ B.g + P ∧ (diff A B).natAbs ≤ limit P

private lemma lifted_step (A : Arm) (e : Bool) (H H' : ℕ)
    (h : A.g ≤ H) (h' : (step A e).g ≤ H') (hh : H ≤ H') :
    2*(3^(H' - (step A e).g)*(step A e).b) =
    3^(H'-H)*(3^(H-A.g)*A.b) + 3^H' * (e.toNat : ℤ) +
      3^(H' - (step A e).g) * (par A e : ℤ) := by
  have h1 : H'-(step A e).g+par A e = H'-H+(H-A.g) := by
    rw [grade] at h' ⊢
    omega
  have h2 : H'-H+(H-A.g)+A.g = H' := by omega
  rw [mul_left_comm (2:ℤ),step_b,raw,mul_add,← mul_assoc,← pow_add,h1,
      mul_add,← mul_assoc ((3:ℤ)^(H'-H+(H-A.g))) (3^A.g),← pow_add,h2,
      ← mul_assoc ((3:ℤ)^(H'-H)) (3^(H-A.g)),← pow_add]

private lemma diff_step (A B : Arm) (e : Bool) :
    let H := peak A B
    let X := step A e
    let Y := step B e
    let J := peak X Y
    2*diff X Y = 3^(J-H)*diff A B +
      (3^(J-X.g)*(par A e : ℤ) - 3^(J-Y.g)*(par B e : ℤ)) := by
  let H := peak A B
  let J := peak (step A e) (step B e)
  have hh : H ≤ J := by unfold H J peak; rw [grade,grade]; omega
  have hx := lifted_step A e H J (le_max_left _ _) (le_max_left _ _) hh
  have hy := lifted_step B e H J (le_max_right _ _) (le_max_right _ _) hh
  dsimp only [diff]
  rw [mul_sub,hx,hy]
  unfold H J
  ring

private def energy (r : ℕ) (v : ℤ) : ℤ := 3^r * v^2

private lemma weight_drop (r r' s P : ℕ) (v v' δ : ℤ)
    (he : r'+2*s=r+1) (hr : r'≤2*P)
    (hv : 2*v'=3^s*v+δ) (hd : -(3:ℤ)^P ≤ δ ∧ δ ≤ 3^P)
    (hbig : (limit P : ℤ) < energy r v) : energy r' v' < energy r v := by
  have hsq : 24*v'^2 ≤ 7*(3^s*v)^2+42*δ^2 := by
    calc
      24*v'^2 = 6*(3^s*v+δ)^2 := by rw [← hv]; ring
      _ ≤ _ := by nlinarith [sq_nonneg (3^s*v-6*δ)]
  have ha : (3:ℤ)^r' * (3^s*v)^2 = 3 * energy r v := by
    rw [mul_pow,← pow_mul,← mul_assoc,← pow_add,Nat.mul_comm s 2,he,pow_succ]
    unfold energy
    ring
  have hb : (3:ℤ)^r' * δ^2 ≤ 3^(4*P) := by
    have h1 : δ^2 ≤ ((3:ℤ)^P)^2 := by
      nlinarith [mul_nonneg (show 0 ≤ δ+(3:ℤ)^P by omega) (show 0 ≤ (3:ℤ)^P-δ by omega)]
    apply le_trans (mul_le_mul_of_nonneg_left h1 (by positivity))
    rw [← pow_mul,← pow_add]
    exact pow_le_pow_right₀ (by decide) (by omega)
  have h2 := mul_le_mul_of_nonneg_left hsq (show 0 ≤ (3:ℤ)^r' by positivity)
  unfold limit at hbig
  push_cast at hbig
  unfold energy at *
  linarith only [h2,ha,hb,hbig]

private lemma energy_small (v : ℤ) (r P : ℕ)
    (he : energy r v ≤ (limit P : ℤ)) : v.natAbs ≤ limit P := by
  have hg : 1 ≤ (3:ℤ)^r := one_le_pow₀ (by decide)
  have hv : v^2 ≤ energy r v := by
    unfold energy
    nlinarith [mul_nonneg (sub_nonneg.mpr hg) (sq_nonneg v)]
  have hq : -v ≤ v^2 ∧ v ≤ v^2 := by
    rcases show v ≤ -1 ∨ v = 0 ∨ v ≥ 1 by omega with h|h|h <;> constructor <;> nlinarith
  omega

section

variable {ι : Type} [Fintype ι]

private def pattern (F : ι → Arm) (i : ι) : Bool := decide (par (F i) false = 1)

private def spend (F : ι → Arm) (M : Finset (ι → Bool)) : Bool :=
  decide (pattern F ∈ M)

private def toggle (p : ι → Bool) (M : Finset (ι → Bool)) : Finset (ι → Bool) :=
  if p ∈ M then M.erase p else insert p M

private def debt (M : Finset (ι → Bool)) (i : ι) : ℤ :=
  ∑ p ∈ M, (2 * ((p i).toNat : ℤ) - 1)

private lemma debt_toggle (F : ι → Arm) (M : Finset (ι → Bool)) (i : ι) :
    debt (toggle (pattern F) M) i + 1 =
    debt M i + 2 * (par (F i) (spend F M) : ℤ) := by
  have hp : ((pattern F i).toNat : ℤ) = (par (F i) false : ℤ) := by
    unfold pattern
    rcases par_cases (F i) false with h|h <;> simp [h]
  have hf := flip (F i) false
  simp only [Bool.not_false] at hf
  by_cases h : pattern F ∈ M
  · simp only [toggle,h,ite_true,spend,decide_true, debt]
    have hh := Finset.add_sum_erase M (fun p : ι → Bool => 2 * ((p i).toNat : ℤ) - 1) h
    omega
  · simp only [toggle,h,ite_false,spend,decide_false,debt,Finset.sum_insert h]
    omega

variable [DecidableEq ι]

private lemma debt_bound (M : Finset (ι → Bool)) (i : ι) (P : ℕ)
    (hp : Fintype.card (ι → Bool) ≤ P) :
    -(P:ℤ) ≤ debt M i ∧ debt M i ≤ (P:ℤ) := by
  have h₁ : ∑ _ ∈ M, (-1:ℤ) ≤ debt M i := by
    exact Finset.sum_le_sum (fun p _ => by cases p i <;> norm_num)
  have h₂ : debt M i ≤ ∑ _ ∈ M, (1:ℤ) := by
    exact Finset.sum_le_sum (fun p _ => by cases p i <;> norm_num)
  simp at h₁ h₂
  have h := (Finset.card_le_univ M).trans hp
  omega

private def Tracks (F X : ι → Arm) (n : ℕ) (M : Finset (ι → Bool)) : Prop :=
  ∀ i, 2 * ((X i).g : ℤ) = 2 * ((F i).g : ℤ) + n + debt M i

omit [DecidableEq ι] in
private lemma more {F X : ι → Arm} {n : ℕ} {M : Finset (ι → Bool)}
    (h : Tracks F X n M) :
    Tracks F (fun i => step (X i) (spend X M)) (n+1) (toggle (pattern X) M) := by
  intro i
  have h' := h i
  have hd := debt_toggle X M i
  simp only [grade]
  omega

private lemma gap {F X : ι → Arm} {n : ℕ} {M : Finset (ι → Bool)}
    (h : Tracks F X n M) (P : ℕ) (hp : Fintype.card (ι → Bool) ≤ P) (i j : ι) :
    (X i).g + (F j).g ≤ (F i).g + (X j).g + P := by
  have hi := h i
  have hj := h j
  have h1 := debt_bound M i P hp
  have h2 := debt_bound M j P hp
  omega

private def weight (F X : ι → Arm) (n P : ℕ) (i j : ι) : ℕ :=
  P + 2*(F i).g + n - 2*peak (X i) (X j)

private lemma weight_bounds {F X : ι → Arm} {n : ℕ} {M : Finset (ι → Bool)}
    (h : Tracks F X n M) (P : ℕ) (hp : Fintype.card (ι → Bool) ≤ P) (i j : ι)
    (ht : (F i).g = (F j).g) :
    weight F X n P i j ≤ 2*P ∧
    weight F X n P i j+2*peak (X i) (X j) = P+2*(F i).g+n ∧
    peak (X i) (X j) ≤ (X i).g + P ∧ peak (X i) (X j) ≤ (X j).g + P := by
  have hi := h i
  have hj := h j
  have h1 := debt_bound M i P hp
  have h2 := debt_bound M j P hp
  unfold weight peak
  omega

private lemma next_drop {F X : ι → Arm} {n : ℕ} {M : Finset (ι → Bool)}
    (h : Tracks F X n M) (P : ℕ) (hp : Fintype.card (ι → Bool) ≤ P) (i j : ι)
    (ht : (F i).g = (F j).g)
    (hbig : (limit P : ℤ) < energy (weight F X n P i j) (diff (X i) (X j))) :
    let Y := fun k => step (X k) (spend X M)
    energy (weight F Y (n+1) P i j) (diff (Y i) (Y j)) <
      energy (weight F X n P i j) (diff (X i) (X j)) := by
  let e := spend X M
  let Y := fun k => step (X k) e
  let a := peak (X i) (X j)
  let b := peak (Y i) (Y j)
  have hg : a ≤ b := by unfold a b Y peak; rw [grade,grade]; omega
  obtain ⟨_,hr,_,_⟩ := weight_bounds h P hp i j ht
  obtain ⟨hs,hs',hx,hy⟩ := weight_bounds (more h) P hp i j ht
  change weight F Y (n+1) P i j + 2*b = P+2*(F i).g+(n+1) at hs'
  change weight F X n P i j + 2*a = P+2*(F i).g+n at hr
  change b ≤ (Y i).g + P at hx
  change b ≤ (Y j).g + P at hy
  have hi : (3:ℤ)^(b-(Y i).g)*(par (X i) e : ℤ) ≤ 3^P := by
    rcases par_cases (X i) e with ht|ht <;> rw [ht] <;> norm_num
    exact pow_le_pow_right₀ (by decide) (by omega)
  have hj : (3:ℤ)^(b-(Y j).g)*(par (X j) e : ℤ) ≤ 3^P := by
    rcases par_cases (X j) e with ht|ht <;> rw [ht] <;> norm_num
    exact pow_le_pow_right₀ (by decide) (by omega)
  have H := diff_step (X i) (X j) e
  change weight F Y (n+1) P i j ≤ 2*P at hs
  have rel : weight F Y (n+1) P i j + 2 * (b-a) = weight F X n P i j + 1 := by omega
  apply weight_drop _ _ (b-a) P _ _ _ rel hs H _ hbig
  have h0 : 0 ≤ (3:ℤ)^(b-(Y i).g)*(par (X i) e : ℤ) := by positivity
  have h1 : 0 ≤ (3:ℤ)^(b-(Y j).g)*(par (X j) e : ℤ) := by positivity
  change -(3:ℤ)^P ≤ 3^(b-(Y i).g)*(par (X i) e : ℤ) -
      3^(b-(Y j).g)*(par (X j) e : ℤ) ∧
      3^(b-(Y i).g)*(par (X i) e : ℤ) - 3^(b-(Y j).g)*(par (X j) e : ℤ) ≤ 3^P
  omega

/-- Stabilize a tied pair and disturb no pairwise gap by more than P. -/
theorem balance (F : ι → Arm) (P : ℕ) (hp : Fintype.card (ι → Bool) ≤ P)
    (i j : ι) (ht : (F i).g = (F j).g) :
    ∃ w : Word, Small P (run (F i) w) (run (F j) w) ∧
      ∀ s t, (run (F s) w).g + (F t).g ≤ (F s).g + (run (F t) w).g + P := by
  suffices hu : ∀ K : ℕ, ∀ (X : ι → Arm) (n : ℕ) (M : Finset (ι → Bool)),
      Tracks F X n M → energy (weight F X n P i j) (diff (X i) (X j)) ≤ (K : ℤ) →
      ∃ w : Word, Small P (run (X i) w) (run (X j) w) ∧
      ∀ s t, (run (X s) w).g + (F t).g ≤ (F s).g + (run (X t) w).g + P by
    exact hu (energy (weight F F 0 P i j) (diff (F i) (F j))).toNat F 0 ∅
      (by intro s; simp [debt]) (by omega)
  intro K
  induction K using Nat.strong_induction_on with
  | ind K ih =>
    intro X n M hx he
    by_cases hbig : (limit P : ℤ) < energy (weight F X n P i j) (diff (X i) (X j))
    · let Y := fun k => step (X k) (spend X M)
      let W := energy (weight F Y (n+1) P i j) (diff (Y i) (Y j))
      have hsmall : W < energy (weight F X n P i j) (diff (X i) (X j)) :=
        next_drop hx P hp i j ht hbig
      have hn : 0 ≤ W := by unfold W energy; positivity
      obtain ⟨w,hw⟩ := ih W.toNat (by omega) Y (n+1) _ (more hx)
        (show W ≤ (W.toNat : ℤ) by omega)
      exact ⟨spend X M :: w,hw⟩
    · obtain ⟨_,_,h1,h2⟩ := weight_bounds hx P hp i j ht
      exact ⟨[],⟨h1,h2,energy_small _ _ P (le_of_not_gt hbig)⟩,gap hx P hp⟩

end

#print axioms balance

end Iso
