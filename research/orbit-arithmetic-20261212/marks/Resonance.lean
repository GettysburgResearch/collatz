import Std

/-!
The obstruction for polynomials at ratios whose 2-adic valuations
are prescribed. The list data give the signed odd parts after a
common odd denominator has been cleared. A zero value forces two
different terms to have exactly matching binary scales.
-/

namespace OrbitResonance

abbrev Term := Nat × Int

def val : List Term → Int
  | [] => 0
  | (t,c) :: xs => 2^t * c + val xs

def collision : List Term → Prop
  | [] => False
  | (t,_) :: xs => (∃ c, (t,c) ∈ xs) ∨ collision xs

def oddParts (xs : List Term) := ∀ p ∈ xs, p.2 % 2 = 1

theorem scaleLower (xs : List Term) (k : Nat)
    (h : ∀ p ∈ xs, k ≤ p.1) : ∃ b : Int, val xs = 2^k * b := by
  induction xs with
  | nil => exact ⟨0, by simp [val]⟩
  | cons p xs ih =>
    obtain ⟨t,c⟩ := p
    obtain ⟨b,hb⟩ := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    have ht : k ≤ t := h _ (List.mem_cons_self ..)
    exact ⟨2^(t-k)*c+b, by
      rw [val, hb, Int.mul_add, ← Int.mul_assoc, ← Int.pow_add, Nat.add_sub_of_le ht]⟩

theorem scaleUnique (xs : List Term) (k : Nat) (hs : oddParts xs)
    (hn : ¬ collision xs)
    (h : ∀ p ∈ xs, k ≤ p.1) (atK : ∃ c, (k,c) ∈ xs) :
    ∃ b : Int, val xs = 2^k * b ∧ b % 2 = 1 := by
  induction xs with
  | nil => simp at atK
  | cons p xs ih =>
    obtain ⟨t,c⟩ := p
    have ht : k ≤ t := h _ (List.mem_cons_self ..)
    have htail : ∀ p ∈ xs, k ≤ p.1 := fun q hq => h q (List.mem_cons_of_mem _ hq)
    by_cases eq : k = t
    · subst t
      have hbnd : ∀ p ∈ xs, k+1 ≤ p.1 := by
        rintro ⟨s,d⟩ hd
        have hh : k ≤ s := htail _ hd
        by_cases es : k = s
        · subst s
          exact (hn (Or.inl ⟨_,hd⟩)).elim
        · change k+1 ≤ s
          omega
      obtain ⟨b,hb⟩ := scaleLower xs (k+1) hbnd
      have hoc : c % 2 = 1 := hs _ (List.mem_cons_self ..)
      exact ⟨c+2*b, by rw [val, hb, Int.pow_succ, Int.mul_assoc, Int.mul_add], by omega⟩
    · obtain ⟨d,hd⟩ := atK
      have hd' : (k,d) ∈ xs := by simpa [eq] using hd
      obtain ⟨b,hb,ho⟩ := ih (fun q hq => hs q (List.mem_cons_of_mem _ hq))
        (fun h' => hn (Or.inr h')) htail ⟨d,hd'⟩
      have htk : k + 1 ≤ t := by omega
      refine ⟨2*(2^(t-(k+1))*c)+b, ?_, by omega⟩
      rw [val, hb, Int.mul_add, ← Int.mul_assoc, ← Int.pow_succ,
          ← Int.mul_assoc, ← Int.pow_add, Nat.add_sub_of_le htk]

theorem minimum (xs : List Term) (h : xs ≠ []) :
    ∃ k, (∀ p ∈ xs, k ≤ p.1) ∧ ∃ c, (k,c) ∈ xs := by
  induction xs with
  | nil => contradiction
  | cons p xs ih =>
    obtain ⟨t,c⟩ := p
    by_cases e : xs = []
    · subst xs
      exact ⟨t, by simp, c, by simp⟩
    obtain ⟨k,hk,d,hd⟩ := ih e
    by_cases cmp : t ≤ k
    · refine ⟨t, ?_, c, by simp⟩
      intro p hp
      rcases List.mem_cons.mp hp with rfl|hp
      · exact Nat.le_refl _
      · exact Nat.le_trans cmp (hk _ hp)
    · refine ⟨k, ?_, d, List.mem_cons_of_mem _ hd⟩
      intro p hp
      rcases List.mem_cons.mp hp with rfl|hp
      · exact Nat.le_of_not_ge cmp
      · exact hk _ hp

theorem resonance (xs : List Term) (ne : xs ≠ []) (hs : oddParts xs)
    (zero : val xs = 0) : collision xs := by
  apply Classical.byContradiction
  intro hn
  obtain ⟨k,lo,hit⟩ := minimum xs ne
  obtain ⟨b,hv,ho⟩ := scaleUnique xs k hs hn lo hit
  have h2 : (2:Int)^k ≠ 0 := by
    clear lo hit hv
    induction k with
    | zero => decide
    | succ k ih =>
      rw [Int.pow_succ]
      exact Int.mul_ne_zero (by exact ih) (by decide)
  have : b = 0 := (Int.mul_eq_zero.mp (hv.symm.trans zero)).resolve_left h2
  omega

#print axioms scaleUnique
#print axioms resonance
end OrbitResonance
