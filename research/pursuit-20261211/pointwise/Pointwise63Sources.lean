import Std

/-!
A finite dictionary bound for initial occurrences.
The argument works for any word. A finite input may be continued arbitrarily
after position p+n-2. The asymptotic height estimates are written separately.
-/
namespace Pointwise63Sources

abbrev Word := Nat → Bool

def block (w : Word) (i m : Nat) : List Bool :=
  List.ofFn (fun a : Fin m => w (i+a.val))

def First (w : Word) (i m : Nat) : Prop :=
  ∀ j < i, block w j m ≠ block w i m

/-- Existence even when the selected occurrence overlaps the target. -/
theorem first_source (w : Word) (t m : Nat) :
    ∃ i ≤ t, block w i m = block w t m ∧ First w i m := by
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases first : First w t m
    · exact ⟨t,Nat.le_refl _,rfl,first⟩
    · unfold First at first
      obtain ⟨j,hj⟩ := Classical.not_forall.mp first
      obtain ⟨lt,eq⟩ := Classical.not_forall.mp hj
      have hjt := Classical.byContradiction eq
      obtain ⟨i,hi,hb,hf⟩ := ih j lt
      exact ⟨i,by omega,hb.trans hjt,hf⟩

theorem sub_block {w : Word} {t j n d l : Nat}
    (eq : block w j n = block w t n) (within : d+l ≤ n) :
    block w (j+d) l = block w (t+d) l := by
  apply List.ext_getElem (by simp [block])
  intro k hk _
  have hkl : k < l := by simpa [block] using hk
  have hj : d+k < (block w j n).length := by simp [block]; omega
  have ht : d+k < (block w t n).length := by simp [block]; omega
  have h : (block w j n)[d+k] = (block w t n)[d+k] := by simp only [eq]
  simpa only [block,List.getElem_ofFn,Nat.add_assoc] using h

/-- A first short occurrence makes every surrounding window a first
occurrence too. -/
theorem first_extension {w : Word} {i l t n : Nat}
    (first : First w i l) (left : t ≤ i) (right : i+l ≤ t+n) :
    First w t n := by
  intro j hj eq
  have e := sub_block (d:=i-t) (l:=l) eq (by omega)
  rw [show t+(i-t)=i by omega] at e
  exact first (j+(i-t)) (by omega) e

/-- Any position in the union of the first occurrences of words of
lengths at most m is eligible. -/
def Covered (w : Word) (p m x : Nat) : Prop :=
  x < p ∧ ∃ i l : Nat, l ≤ m ∧ i ≤ x ∧ x < i+l ∧ First w i l

theorem charge {w : Word} {p m n x : Nat} (width : m+m ≤ n)
    (h : Covered w p m x) (hx : m ≤ x) : First w (x-m) n := by
  obtain ⟨_,i,l,hl,left,right,first⟩ := h
  exact first_extension first (by omega) (by omega)

def label (w : Word) (m n x : Nat) : Sum Nat (List Bool) :=
  if x < m then .inl x else .inr (block w (x-m) n)

theorem unique_label {w : Word} {p m n x y : Nat} (width : m+m ≤ n)
    (hx : Covered w p m x) (hy : Covered w p m y)
    (eq : label w m n x = label w m n y) : x=y := by
  unfold label at eq
  split at eq <;> split at eq
  · exact Sum.inl.inj eq
  · contradiction
  · contradiction
  · rename_i h₁ h₂
    have e := Sum.inr.inj eq
    have a := charge width hx (by omega)
    have b := charge width hy (by omega)
    by_cases lt : x < y
    · exact False.elim (b (x-m) (by omega) e)
    by_cases gt : y < x
    · exact False.elim (a (y-m) (by omega) e.symm)
    omega

theorem nodup_labels {w : Word} {p m n : Nat} (width : m+m ≤ n)
    {l : List Nat} (h : l.Nodup) (hc : ∀ x ∈ l, Covered w p m x) :
    (l.map (label w m n)).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have hn := List.nodup_cons.mp h
    rw [List.map_cons,List.nodup_cons]
    constructor
    · intro ha
      obtain ⟨b,hb,eq⟩ := List.mem_map.mp ha
      have ba := unique_label width (hc b (by simp [hb])) (hc a (by simp)) eq
      exact hn.1 (ba ▸ hb)
    · exact ih hn.2 (fun x hx => hc x (by simp [hx]))

def factors (w : Word) (p n : Nat) : List (List Bool) :=
  ((List.range p).map (fun j => block w j n)).eraseDups

/-- Cost of any union of selected first source intervals. Each position
is entered once, even if it belongs to more than one such interval. -/
theorem dictionary_bound {w : Word} {p m n : Nat} (width : m+m ≤ n)
    {l : List Nat} (h : l.Nodup) (hc : ∀ x ∈ l, Covered w p m x) :
    l.length ≤ m + (factors w p n).length := by
  let allLabels : List (Sum Nat (List Bool)) :=
    (List.range m).map Sum.inl ++ (factors w p n).map Sum.inr
  have le : l.map (label w m n) ⊆ allLabels := by
    intro y hy
    obtain ⟨x,hx,e⟩ := List.mem_map.mp hy
    rw [← e]
    apply List.mem_append.mpr
    unfold label
    split
    · rename_i lt
      exact Or.inl (List.mem_map_of_mem (List.mem_range.mpr lt))
    · right
      apply List.mem_map_of_mem
      apply List.mem_eraseDups.mpr
      apply List.mem_map.mpr
      exact ⟨x-m,List.mem_range.mpr (by have := (hc x hx).1; omega),rfl⟩
  have r := (nodup_labels width h hc).length_le_of_subset le
  simpa [allLabels] using r

end Pointwise63Sources

#print axioms Pointwise63Sources.first_source
#print axioms Pointwise63Sources.first_extension
#print axioms Pointwise63Sources.dictionary_bound
