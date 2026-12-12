import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Push

/-!
Finite seam argument. A function on ranks is extended by doubling after p
ranks. When a four-rank relation holds at the end of the lap, propagation
back to every rank forces a seam exception. No analytic estimate is used.
-/

namespace Boreal.Seam

def quartet (b c d : ℕ) (f : ℕ → ℤ) (r : ℕ) : ℤ :=
  f r + f (r+d) - f (r+b) - f (r+c)

lemma no_kernel {p b c d : ℕ} {Y : ℕ → ℤ}
    (hb : 0 < b ∧ b < p) (hc : 0 < c ∧ c < p) (hd : 0 < d ∧ d < p)
    (dbl : ∀ i, Y (i+p) = 2 * Y i)
    (hn : ∃ i < p, ¬ (4:ℤ) ∣ Y i)
    (hz : ∀ r < p, quartet b c d Y r = 0) : False := by
  have sub (r : ℕ) (hr : r < p) (m : ℤ)
      (ha : ∀ i, r < i → i < p+p → m ∣ Y i) : m ∣ Y r := by
    have eq := hz r hr
    unfold quartet at eq
    have t1 := ha (r+b) (by omega) (by omega)
    have t2 := ha (r+c) (by omega) (by omega)
    have t3 := ha (r+d) (by omega) (by omega)
    have ee : Y r = Y (r+b) + Y (r+c) - Y (r+d) := by omega
    rw [ee]
    obtain ⟨i, hi⟩ := t1
    obtain ⟨j, hj⟩ := t2
    obtain ⟨l, hl⟩ := t3
    refine ⟨i+j-l, ?_⟩
    rw [hi, hj, hl, mul_sub, mul_add]
  have step (m : ℤ) (hm : ∀ r < p, m ∣ Y r) : ∀ r < p, 2*m ∣ Y r := by
    by_contra h
    push Not at h
    let U := (Finset.range p).filter fun i => ¬ 2*m ∣ Y i
    have ne : U.Nonempty := by
      obtain ⟨i,hi,hi'⟩ := h
      exact ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hi, hi'⟩⟩
    let r := U.max' ne
    obtain ⟨hr,hnr⟩ := Finset.mem_filter.mp (show r ∈ U from Finset.max'_mem _ _)
    refine hnr (sub r (Finset.mem_range.mp hr) (2*m) ?_)
    intro i hi hp
    by_cases ip : i < p
    · by_contra hn'
      have hu : i ∈ U := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr ip, hn'⟩
      exact (Nat.not_lt.mpr (Finset.le_max' _ i hu)) hi
    · have he : Y i = 2 * Y (i-p) := by simpa [Nat.sub_add_cancel (by omega : p ≤ i)] using dbl (i-p)
      rw [he]
      exact mul_dvd_mul (dvd_refl _) (hm (i-p) (by omega))
  have one := step 1 (fun _ _ => one_dvd _)
  have two := step (2*1) one
  obtain ⟨i,hi,hi'⟩ := hn
  exact hi' (two i hi)

theorem exception {p b c d : ℕ} {Y V : ℕ → ℤ} (r w : ℕ → ℕ)
    (hb : 0 < b ∧ b < p) (hc : 0 < c ∧ c < p) (hd : 0 < d ∧ d < p)
    (dbl : ∀ i, Y (i+p) = 2 * Y i)
    (hn : ∃ i < p, ¬ (4:ℤ) ∣ Y i)
    (cover : ∀ j < p, ∃ t < p, r t = j)
    (rec : ∀ t < p, (2:ℤ)^(w t) * quartet b c d Y (r (t+1)) =
            3 * quartet b c d Y (r t) + V t)
    (bound : ∀ t < p, -6 ≤ V t ∧ V t ≤ 6)
    (endpt : quartet b c d Y (r p) = 0) :
    ∃ t < p, quartet b c d Y (r (t+1)) = 0 ∧
       (V t = -6 ∨ V t = -3 ∨ V t = 3 ∨ V t = 6) := by
  by_contra h
  have back (t : ℕ) (ht : t < p) (h0 : quartet b c d Y (r (t+1)) = 0) :
      quartet b c d Y (r t) = 0 := by
    have e := rec t ht
    rw [h0, mul_zero] at e
    have vb := bound t ht
    by_contra he
    exact h ⟨t, ht, h0, by omega⟩
  have all (j : ℕ) (hj : j ≤ p) : quartet b c d Y (r (p-j)) = 0 := by
    induction j with
    | zero => simpa using endpt
    | succ j ih =>
      apply back _ (by omega)
      rw [show p - (j+1) + 1 = p-j by omega]
      exact ih (by omega)
  apply no_kernel hb hc hd dbl hn
  intro i hi
  obtain ⟨t,ht,rfl⟩ := cover _ hi
  simpa [Nat.sub_sub_self ht.le] using all (p-t) (by omega)

def extreme (x y : ℤ) : Prop := (x = 1 ∧ y = 4) ∨ (x = 4 ∧ y = 1)

theorem both_edges (a b c d : ℤ) (ha : a = 1 ∨ a = 2)
    (hb : b = 1 ∨ b = 2 ∨ b = 4)
    (hc : c = 1 ∨ c = 2 ∨ c = 4) (hd : d = 1 ∨ d = 2 ∨ d = 4)
    (h : a+d-b-c = -6 ∨ a+d-b-c = -3 ∨ a+d-b-c = 3 ∨ a+d-b-c = 6) :
    extreme a b ∨ extreme a c ∨ extreme d b ∨ extreme d c := by
  revert h
  rcases ha with rfl | rfl <;>
    rcases hb with rfl | rfl | rfl <;>
    rcases hc with rfl | rfl | rfl <;>
    rcases hd with rfl | rfl | rfl <;>
    unfold extreme <;> decide +kernel

open Finset

/-- Rank pairs in order with both coordinates distinct, and distinct lengths. -/
theorem multiplicity {α : Type} (R : Finset α) (D : Finset ℕ)
    (l x y : α → ℕ)
    (hl : Set.InjOn l R) (hx : Set.InjOn x R) (hy : Set.InjOn y R)
    (order : ∀ i ∈ R, ∀ j ∈ R, x i ≤ x j → y i ≤ y j)
    (edge : ∀ i ∈ R, ∀ j ∈ R, x i < x j →
        l i ∈ D ∨ l j ∈ D ∨ x j - x i ∈ D ∨ y j - y i ∈ D) :
    R.card ≤ 1 + 3*D.card := by
  classical
  let U := R.filter fun i => l i ∈ D
  have u : U.card ≤ D.card := by
    apply card_le_card_of_injOn l
    · exact fun _ hi => (mem_filter.mp hi).2
    · exact hl.mono (filter_subset _ R)
  by_cases all : ∀ i ∈ R, l i ∈ D
  · have subset : R ⊆ U := fun _ hi => mem_filter.mpr ⟨hi, all _ hi⟩
    have := card_le_card subset
    omega
  push Not at all
  let V := R.filter fun i => l i ∉ D
  have ne : V.Nonempty := by
    obtain ⟨i,hi,hl'⟩ := all
    exact ⟨i, mem_filter.mpr ⟨hi, hl'⟩⟩
  obtain ⟨i, hi, hmin⟩ := V.exists_min_image x ne
  obtain ⟨hir, hil⟩ := mem_filter.mp hi
  let X := V.filter fun j => x j - x i ∈ D
  let Y := V.filter fun j => y j - y i ∈ D
  have xcard : X.card ≤ D.card := by
    apply card_le_card_of_injOn (fun j => x j - x i)
    · exact fun _ hj => (mem_filter.mp hj).2
    intro j hj k hk he
    have aj := (mem_filter.mp hj).1
    have ak := (mem_filter.mp hk).1
    apply hx (mem_filter.mp aj).1 (mem_filter.mp ak).1
    have bj := hmin j aj
    have bk := hmin k ak
    dsimp at he
    omega
  have ycard : Y.card ≤ D.card := by
    apply card_le_card_of_injOn (fun j => y j - y i)
    · exact fun _ hj => (mem_filter.mp hj).2
    intro j hj k hk he
    have aj := (mem_filter.mp hj).1
    have ak := (mem_filter.mp hk).1
    apply hy (mem_filter.mp aj).1 (mem_filter.mp ak).1
    have bj := order i hir j (mem_filter.mp aj).1 (hmin j aj)
    have bk := order i hir k (mem_filter.mp ak).1 (hmin k ak)
    dsimp at he
    omega
  have sub : R ⊆ insert i (U ∪ (X ∪ Y)) := by
    intro j hj
    by_cases e : i = j
    · subst j
      exact mem_insert_self _ _
    apply mem_insert_of_mem
    by_cases b : l j ∈ D
    · exact mem_union_left _ (mem_filter.mpr ⟨hj,b⟩)
    apply mem_union_right
    have hjv : j ∈ V := mem_filter.mpr ⟨hj,b⟩
    have xlt := lt_of_le_of_ne (hmin j hjv) (fun he => e (hx hir hj he))
    rcases edge i hir j hj xlt with h | h | h | h
    · exact (hil h).elim
    · exact (b h).elim
    · exact mem_union_left _ (mem_filter.mpr ⟨hjv,h⟩)
    · exact mem_union_right _ (mem_filter.mpr ⟨hjv,h⟩)
  have h1 := card_le_card sub
  have h2 := card_insert_le i (U ∪ (X ∪ Y))
  have h3 := card_union_le U (X ∪ Y)
  have h4 := card_union_le X Y
  omega

theorem rates : (2:ℕ)^158496 < 3^100000 ∧ 3^100000 < (2:ℕ)^158497 ∧
    19*2*158497*100000 < 27*100000*100000+10*158496*158497+6*85260*158497 ∧
    3*85260*294 < 8*94*100000 ∧
    3*85260*3+3*1088*10 < 8*100000 := by decide +kernel

#print axioms no_kernel
#print axioms exception
#print axioms both_edges
#print axioms multiplicity
#print axioms rates

end Boreal.Seam
