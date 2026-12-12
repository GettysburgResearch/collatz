import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Union
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring

/-!
The subset construction of PAIRS §2 and the trit bound for the
integer measurement. The automaton is time-dependent. The output
of a transition is determined by its destination at that date.
-/

namespace SignedCalendar

section Subsets

variable {S : Type*} [DecidableEq S]

structure Step (S : Type*) where
  moves : S → Finset S
  label : S → ℤ

def symbols (t : Step S) (m : Finset S) := (m.biUnion t.moves).image t.label

def afterSymbol (t : Step S) (m : Finset S) (v : ℤ) :=
  (m.biUnion t.moves).filter (fun s => t.label s = v)

def names : List (Step S) → Finset S → Finset (List ℤ)
  | [], _ => {[]}
  | t :: ts, m => (symbols t m).biUnion fun v =>
      (names ts (afterSymbol t m v)).image (List.cons v)

def count : List (Step S) → Finset S → ℕ
  | [], _ => 1
  | t :: ts, m => ∑ v ∈ symbols t m, count ts (afterSymbol t m v)

theorem count_spec (ts : List (Step S)) (m : Finset S) :
    (names ts m).card = count ts m := by
  induction ts generalizing m with
  | nil => simp [names, count]
  | cons t ts ih =>
    rw [names, count, Finset.card_biUnion]
    · apply Finset.sum_congr rfl
      intro v _
      rw [Finset.card_image_of_injective, ih]
      intro u w h
      exact (List.cons.inj h).2
    · intro u _ v _ huv
      apply Finset.disjoint_left.mpr
      intro w hu hv
      obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨b, _, heq⟩ := Finset.mem_image.mp hv
      exact huv (List.cons.inj heq).1.symm

inductive Walk : List (Step S) → S → List ℤ → Prop where
  | stop (s) : Walk [] s []
  | take {t : Step S} {ts s s' w} (h : s' ∈ t.moves s) (rest : Walk ts s' w) :
      Walk (t :: ts) s (t.label s' :: w)

theorem names_spec (ts : List (Step S)) (m : Finset S) (hm : m.Nonempty)
    (w : List ℤ) :
    w ∈ names ts m ↔ ∃ s ∈ m, Walk ts s w := by
  induction ts generalizing m w with
  | nil =>
    constructor
    · intro h
      obtain ⟨s, hs⟩ := hm
      have hw : w = [] := by simpa [names] using h
      exact ⟨s, hs, hw.symm ▸ Walk.stop s⟩
    · rintro ⟨_, _, hw⟩
      cases hw
      simp [names]
  | cons t ts ih =>
    constructor
    · intro h
      rw [names] at h
      obtain ⟨v, hv, hp⟩ := Finset.mem_biUnion.mp h
      obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hp
      obtain ⟨a, ha, ra⟩ := Finset.mem_image.mp hv
      have hn : (afterSymbol t m v).Nonempty := ⟨a, Finset.mem_filter.mpr ⟨ha, ra⟩⟩
      obtain ⟨s', hs', r⟩ := (ih _ hn _).mp hz
      obtain ⟨he, rfl⟩ := Finset.mem_filter.mp hs'
      obtain ⟨s, hs, ha'⟩ := Finset.mem_biUnion.mp he
      exact ⟨s, hs, Walk.take ha' r⟩
    · rintro ⟨s, hs, hw⟩
      cases hw with
      | @take _ _ _ s' z had r =>
        have hb : s' ∈ m.biUnion t.moves := Finset.mem_biUnion.mpr ⟨s, hs, had⟩
        have ha : s' ∈ afterSymbol t m (t.label s') :=
          Finset.mem_filter.mpr ⟨hb, rfl⟩
        rw [names]
        exact Finset.mem_biUnion.mpr ⟨_, Finset.mem_image.mpr ⟨s', hb, rfl⟩,
          Finset.mem_image.mpr ⟨z, (ih _ ⟨_, ha⟩ _).mpr ⟨_, ha, r⟩, rfl⟩⟩

end Subsets

theorem powers (m l : ℕ) (x y : ℤ)
    (h : (2:ℤ)^l * x ≡ 2^l * y [ZMOD 3^m]) :
    x ≡ y [ZMOD 3^m] := by
  have g : Int.gcd ((3:ℤ)^m) (2^l) = 1 := by
    simp only [Int.gcd, Int.natAbs_pow]
    exact (show Nat.Coprime 3 2 from by decide).pow m l
  have h' := Int.ModEq.cancel_left_div_gcd (show (0:ℤ) < 3^m from Int.pow_pos (by decide)) h
  simpa [g] using h'

theorem word_trits (n : ℕ) (X Y : ℕ → ℤ) (b : ℕ → ℕ) (v : ℕ → ℤ)
    (hx : ∀ i < n, 2^b i * X (i+1) = 3 * X i + v i)
    (hy : ∀ i < n, 2^b i * Y (i+1) = 3 * Y i + v i) :
    X n ≡ Y n [ZMOD 3^n] := by
  induction n with
  | zero => simp [Int.ModEq]
  | succ n ih =>
    specialize ih (fun i hi => hx i (by omega)) (fun i hi => hy i (by omega))
    apply powers _ (b n)
    rw [hx _ (by omega), hy _ (by omega), pow_succ']
    exact ih.mul_left'.add_right (v n)

#print axioms count_spec
#print axioms names_spec
#print axioms word_trits

end SignedCalendar
