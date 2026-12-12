import IsoRank

/-!
Reduce arbitrary shifted unit-intercept rows to the directed-separation
input on canonical rows, with the exact common binary prefix retained.
-/

namespace Iso

def Canonical (A : Arm) : Prop := ok A ∧ 0 ≤ A.b ∧ A.b < 3^A.g

private def Inside (A : Arm) (n : ℕ) : Prop :=
  -((n:ℤ)+1)*3^A.g < A.b ∧ A.b < ((n:ℤ)+3)*3^A.g

lemma scale_step (A : Arm) (e : Bool) :
    (3:ℤ)^(step A e).g = 3^(par A e)*3^A.g := by
  rw [grade,add_comm,pow_add]

private lemma inside_step (A : Arm) (n : ℕ) (e : Bool) (h : Inside A (n+1)) :
    Inside (step A e) n := by
  have h1 := step_b A e
  unfold raw at h1
  have h3 : 1 ≤ (3:ℤ)^A.g := one_le_pow₀ (by decide)
  have h4 : 0 ≤ (n:ℤ)*3^A.g := by positivity
  unfold Inside at *
  rw [scale_step]
  rcases par_cases A e with hp|hp <;> rw [hp] at h1 ⊢ <;>
    cases e <;> norm_num at h h1 ⊢ <;> constructor <;> nlinarith

private lemma inside_word (A : Arm) (w : Word) (h : A.b.natAbs ≤ w.length) :
    Inside (run A w) 0 := by
  have aux : ∀ u : Word, ∀ B, Inside B u.length → Inside (run B u) 0 := by
    intro u
    induction u with
    | nil => intro B hb; exact hb
    | cons e w ih =>
      intro B hb
      exact ih _ (inside_step B w.length e hb)
  apply aux
  have hp : 1 ≤ (3:ℤ)^A.g := one_le_pow₀ (by decide)
  have h₁ : -(w.length:ℤ) ≤ A.b := by omega
  have h₂ : A.b ≤ (w.length:ℤ) := by omega
  have h₃ : 0 ≤ (w.length:ℤ)*(3^A.g-1) :=
    mul_nonneg (by positivity) (sub_nonneg.mpr hp)
  unfold Inside
  constructor <;> nlinarith

private lemma finish (A : Arm) (h : ok A) (hb : Inside A 0) :
    Canonical (run A [true,false]) := by
  have h₁ := step_b A true
  have h₂ := step_b (step A true) false
  unfold Inside at hb
  unfold raw at h₁ h₂
  norm_num at h₁ h₂ hb
  have ha : 0 ≤ (step A true).b ∧ (step A true).b < 2*3^(step A true).g := by
    rw [scale_step]
    rcases par_cases A true with hp|hp <;> rw [hp] at h₁ ⊢ <;> norm_num at h₁ ⊢ <;> omega
  refine ⟨run_ok h _,?_⟩
  simp only [run_cons,run_nil]
  rw [scale_step]
  rcases par_cases (step A true) false with hp|hp <;>
    rw [hp] at h₂ ⊢ <;> norm_num at h₂ ⊢ <;> omega

theorem canonical_pair (A B : Arm) (ha : ok A) (hb : ok B) (hne : A ≠ B) :
    ∃ w : Word, Canonical (run A w) ∧ Canonical (run B w) ∧ run A w ≠ run B w := by
  have aux : ∀ X Y : Arm, ok X → ok Y → X ≠ Y → X.g ≤ Y.g →
      ∃ w : Word, Canonical (run X w) ∧ Canonical (run Y w) ∧ run X w ≠ run Y w := by
    intro X Y hx hy hn hl
    let K := X.b.natAbs+Y.b.natAbs+(off X Y).natAbs+6
    let u := freeze X K
    have h₁ := (freeze_band X Y K hy hl hn).1
    have h₂ : (run X u).g=X.g := (frozen X K).1
    have h₃ : u.length=K := (frozen X K).2
    have h₄ : (run X u).g + 2 < (run Y u).g := by
      change K+2*Y.g ≤ 2*(run Y u).g + (off X Y).natAbs at h₁
      have ht : (off X Y).natAbs + 6 ≤ K := by unfold K; omega
      omega
    have hk₁ : X.b.natAbs ≤ u.length := by rw [h₃]; unfold K; omega
    have hk₂ : Y.b.natAbs ≤ u.length := by rw [h₃]; unfold K; omega
    refine ⟨u++[true,false],?_⟩
    rw [run_append,run_append]
    refine ⟨finish _ (run_ok hx u) (inside_word X u hk₁),
      finish _ (run_ok hy u) (inside_word Y u hk₂),?_⟩
    intro he
    have hg := (run_grade (run X u) [true,false]).2
    have hh := (run_grade (run Y u) [true,false]).1
    rw [he] at hg
    simp only [List.length_cons,List.length_nil] at hg
    omega
  rcases le_total A.g B.g with h|h
  · exact aux A B ha hb hne h
  · obtain ⟨w,h1,h2,h3⟩ := aux B A hb ha hne.symm h
    exact ⟨w,h2,h1,h3.symm⟩

variable {R : Type} [Ring R]

def CanonicalSeparation (f : ℤ → R) : Prop :=
  ∀ A B : Arm, Canonical A → Canonical B → A ≠ B →
  ∀ k : ℤ, ∃ z ≥ k, f (value A z) = 1 ∧ f (value B z) = 0

theorem shifted_separation {f : ℤ → R} (hf : HighInvariant f)
    (hs : CanonicalSeparation f) : Separates f := by
  intro A B ha hb hne k
  obtain ⟨w,h₁,h₂,h₃⟩ := canonical_pair A B ha hb hne
  obtain ⟨M,hM⟩ := read_row hf w {A,B} k
  obtain ⟨z,hz,ha',hb'⟩ := hs _ _ h₁ h₂ h₃ M
  obtain ⟨h₄,h₅⟩ := hM z hz
  exact ⟨_,h₄,(h₅ A (by simp)).trans ha',(h₅ B (by simp)).trans hb'⟩

theorem shifted_coefficients {f : ℤ → R} (hf : HighInvariant f)
    (hs : CanonicalSeparation f) (S : Finset Arm) (hg : ∀ X ∈ S, ok X)
    (c : Arm → R) (d : R) (N : ℤ)
    (he : ∀ z ≥ N, d + ∑ X ∈ S, c X * f (value X z) = 0) :
    d=0 ∧ ∀ X ∈ S, c X=0 :=
  coefficients hf (shifted_separation hf hs) S hg c d N he

#print axioms canonical_pair
#print axioms shifted_separation
#print axioms shifted_coefficients

end Iso
