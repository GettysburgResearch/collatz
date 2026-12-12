import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Linarith

/-!
The downset expansion step from PRODUCTS. Each point is used as
a centre of a separate box in a sumset, even when the chosen
positive coordinates are different for every point.
-/

namespace OrbitBoxes
open Finset

def layer (a d t : ℕ) : ℕ := if t < d then a - 1 else a

theorem layerSum (a d k : ℕ) (hd : d ≤ k) (hz : a = 0 → d = 0) :
    (∑ t ∈ range k, layer a d t) + d = k * a := by
  obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le hd
  rw [sum_range_add]
  have h₁ : (∑ t ∈ range d, layer a d t) = d * (a - 1) := by
    have eq (t) (ht : t ∈ range d) : layer a d t = a - 1 := by simp [layer, mem_range.mp ht]
    rw [sum_congr (s₁ := range d) rfl eq]
    simp
  have h₂ : (∑ t ∈ range n, layer a d (d+t)) = n * a := by
    have eq (t : ℕ) : layer a d (d+t) = a := by simp [layer]
    simp [eq]
  rw [h₁,h₂]
  cases a with
  | zero => simp [hz rfl]
  | succ a => simp only [Nat.succ_sub_one, Nat.add_mul, Nat.mul_succ]; omega

theorem cell_unique {k a b x e d : ℕ} (hd : d < k) (he : e < k)
    (h : x+d=k*a) (h' : x+e=k*b) : a=b ∧ d=e := by
  have step {u v s t : ℕ} (ht : t < k) (hu : x+s=k*u) (hv : x+t=k*v) :
      v ≤ u := by
    by_contra! hlt
    have := Nat.mul_le_mul_left k (show u+1 ≤ v from hlt)
    rw [Nat.mul_succ] at this
    omega
  have hab := Nat.le_antisymm (step hd h' h) (step he h h')
  exact ⟨hab, by rw [hab] at h; omega⟩

variable {ι : Type}

def IsSum (A : Set (ι → ℕ)) (k : ℕ) (x : ι → ℕ) : Prop :=
  ∃ rows : ℕ → ι → ℕ, (∀ t < k, rows t ∈ A) ∧
    ∀ i, x i = ∑ t ∈ range k, rows t i

theorem expansion {k r : ℕ} (hk : 0 < k)
    {A : Set (ι → ℕ)} (down : ∀ a ∈ A, ∀ b : ι → ℕ, (∀ i, b i ≤ a i) → b ∈ A)
    {α : Type} [Fintype α] (pts : α → ι → ℕ) (distinct : Function.Injective pts)
    (ha : ∀ j, pts j ∈ A)
    (coord : α → Fin r → ι) (hc : ∀ j, Function.Injective (coord j))
    (hp : ∀ j l, 0 < pts j (coord j l))
    (S : Finset (ι → ℕ)) (hs : ∀ x, IsSum A k x → x ∈ S) :
    Fintype.card α * k^r ≤ S.card := by
  classical
  let digits (p : α × (Fin r → Fin k)) : ι → Fin k :=
    Function.extend (coord p.1) p.2 (fun _ => ⟨0,hk⟩)
  have atCoord (j : α) (d : Fin r → Fin k) (l : Fin r) :
      digits (j,d) (coord j l) = d l :=
    (hc j).extend_apply d _ l
  let row (p : α × (Fin r → Fin k)) (t : ℕ) (i : ι) :=
    layer (pts p.1 i) (digits p i).val t
  let code (p : α × (Fin r → Fin k)) (i : ι) := ∑ t ∈ range k, row p t i
  have mem (p) : code p ∈ S := by
    apply hs
    refine ⟨row p, ?_, fun _ => rfl⟩
    intro t _
    apply down _ (ha p.1) _
    intro i
    simp only [row,layer]
    split <;> omega
  have decode (p) (i : ι) :
      code p i + (digits p i).val = k * pts p.1 i := by
    apply layerSum _ _ _ (digits p i).isLt.le
    intro he
    have outside : ¬ ∃ l, coord p.1 l = i := by
      rintro ⟨l,rfl⟩
      exact (hp p.1 l).ne' he
    simp only [digits, Function.extend_apply' _ _ _ outside]
  have inj : Function.Injective code := by
    intro p q h
    have both (i) := cell_unique (digits p i).isLt (digits q i).isLt
      (decode p i) (show code p i + _ = _ by rw [h]; exact decode q i)
    have first := distinct (funext fun i => (both i).1)
    rcases p with ⟨a,u⟩
    rcases q with ⟨b,v⟩
    change a = b at first
    subst b
    refine Prod.ext rfl ?_
    funext l
    apply Fin.ext
    simpa only [atCoord] using (both (coord a l)).2
  have card := Fintype.card_le_of_injective
    (fun p => (⟨code p,mem p⟩ : S))
    (fun _ _ h => inj (congrArg Subtype.val h))
  simpa only [Fintype.card_prod, Fintype.card_fun, Fintype.card_fin,
    Fintype.card_coe] using card

#print axioms layerSum
#print axioms cell_unique
#print axioms expansion
end OrbitBoxes
