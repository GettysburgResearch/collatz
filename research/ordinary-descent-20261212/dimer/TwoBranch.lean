import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! The restricted shortcut map and the two-branch map on Q.
No finite search transcript is an input to this file. -/
namespace OrdinaryDescent.TwoBranch

def T (x : ℕ) := if x % 2 = 0 then x / 2 else (3*x+1)/2

def Avoids (A : ℕ → Prop) : Prop :=
  ∀ x, A x → 1 < x ∧ x % 8 ≠ 5 ∧ x % 8 ≠ 7 ∧ A (T x)

def edge (x y : ℕ) : Prop :=
  (∃ b, x = 4*b ∧ y = 3*b) ∨ (∃ b, x = 8*b+7 ∧ y = 9*b+8)

def Lives (B : ℕ → Prop) : Prop :=
  ∀ x, B x → 0 < x ∧ ∃ y, B y ∧ edge x y

theorem edge_unique {x y z : ℕ} (hy : edge x y) (hz : edge x z) : y = z := by
  rcases hy with ⟨b,h,g⟩|⟨b,h,g⟩ <;>
    rcases hz with ⟨c,l,m⟩|⟨c,l,m⟩ <;> omega

theorem edge_injective {x y z : ℕ} (hx : edge x z) (hy : edge y z) : x = y := by
  rcases hx with ⟨b,h,g⟩|⟨b,h,g⟩ <;>
    rcases hy with ⟨c,l,m⟩|⟨c,l,m⟩ <;> omega

theorem odd_cases {A : ℕ → Prop} (h : Avoids A) {x : ℕ} (hx : A x) (ho : x%2=1) :
    x%8=1 ∨ x%16=11 := by
  obtain ⟨_,h5,h7,ht⟩ := h x hx
  have h' := (h (T x) ht).2.1
  unfold T at h'
  split at h' <;> omega

theorem compress {A : ℕ → Prop} (h : Avoids A) : Lives (fun q => A (6*q+1)) := by
  intro q hx
  have hq := h _ hx
  have ht := (h _ hq.2.2.2).2.2.2
  refine ⟨by omega, ?_⟩
  rcases odd_cases h hx (by omega) with hu | hv
  · refine ⟨3*(q/4),?_,Or.inl ⟨q/4,by omega,rfl⟩⟩
    have hh : T (T (6*q+1)) = 6*(3*(q/4))+1 := by unfold T; split_ifs <;> omega
    rwa [hh] at ht
  · refine ⟨9*(q/8)+8,?_,Or.inr ⟨q/8,by omega,rfl⟩⟩
    have ht' := (h _ ht).2.2.2
    have hh : T (T (T (6*q+1))) = 6*(9*(q/8)+8)+1 := by unfold T; split_ifs <;> omega
    rwa [hh] at ht'

theorem enter {A : ℕ → Prop} (h : Avoids A) (x : ℕ) (hx : A x) :
    ∃ q ≤ x, A (6*q+1) := by
  induction x using Nat.strong_induction_on with
  | ind x ih =>
    have hq := h _ hx
    by_cases he : x%2=0
    · have ht : T x < x := by unfold T; split <;> omega
      obtain ⟨q,hx',ha⟩ := ih _ ht hq.2.2.2
      exact ⟨q,by omega,ha⟩
    have ht := (h _ hq.2.2.2).2.2.2
    rcases odd_cases h hx (by omega) with hu|hv
    · refine ⟨x/8,by omega,?_⟩
      have hh : T (T x) = 6*(x/8)+1 := by unfold T; split_ifs <;> omega
      rwa [hh] at ht
    · refine ⟨3*(x/16)+2,by omega,?_⟩
      have ht' := (h _ ht).2.2.2
      have hh : T (T (T x)) = 6*(3*(x/16)+2)+1 := by unfold T; split_ifs <;> omega
      rwa [hh] at ht'

def expand (B : ℕ → Prop) (x : ℕ) : Prop :=
  (∃ q, B q ∧ x = 6*q+1) ∨
  (∃ b, B (4*b) ∧ x = 36*b+2) ∨
  (∃ b, B (8*b+7) ∧ x = 72*b+65) ∨
  (∃ b, B (8*b+7) ∧ x = 108*b+98)

theorem decompress {B : ℕ → Prop} (h : Lives B) : Avoids (expand B) := by
  intro x hx
  rcases hx with ⟨q,hq,rfl⟩|⟨b,hb,rfl⟩|⟨b,hb,rfl⟩|⟨b,hb,rfl⟩
  · obtain ⟨hpos,y,_,⟨b,rfl,rfl⟩|⟨b,rfl,rfl⟩⟩ := h _ hq
    · exact ⟨by omega,by omega,by omega,Or.inr (Or.inl ⟨b,hq,by unfold T; split <;> omega⟩)⟩
    · exact ⟨by omega,by omega,by omega,Or.inr (Or.inr (Or.inl ⟨b,hq,by unfold T; split <;> omega⟩))⟩
  · obtain ⟨_,y,hy,he⟩ := h _ hb
    have : y = 3*b := edge_unique he (Or.inl ⟨b,rfl,rfl⟩)
    exact ⟨by omega,by omega,by omega,Or.inl ⟨y,hy,by unfold T; split <;> omega⟩⟩
  · exact ⟨by omega,by omega,by omega,Or.inr (Or.inr (Or.inr ⟨b,hb,by unfold T; split <;> omega⟩))⟩
  · obtain ⟨_,y,hy,he⟩ := h _ hb
    have : y = 9*b+8 := edge_unique he (Or.inr ⟨b,rfl,rfl⟩)
    exact ⟨by omega,by omega,by omega,Or.inl ⟨y,hy,by unfold T; split <;> omega⟩⟩

theorem equivalence :
    (∃ A, Avoids A ∧ ∃ x, A x) ↔ (∃ B, Lives B ∧ ∃ x, B x) := by
  constructor
  · rintro ⟨A,h,x,hx⟩
    obtain ⟨q,_,hq⟩ := enter h x hx
    exact ⟨_,compress h,q,hq⟩
  · rintro ⟨B,h,x,hx⟩
    exact ⟨_,decompress h,6*x+1,Or.inl ⟨x,hx,rfl⟩⟩

#print axioms edge_unique
#print axioms edge_injective
#print axioms compress
#print axioms enter
#print axioms equivalence

end OrdinaryDescent.TwoBranch
