import Clocks
import Rectangle

/-!
# Simultaneous first visits at adjusted times and odd counts

The initial clocks may differ. One finite counted test on a common
anchor suffices. The target can even be periodic.
-/
namespace Partners
open OrdinaryWindow MarkClocks Fibres

/-- A positive state arrives in the menu at a known date.
The first two clocks are absolute offsets, the third is elapsed. -/
structure Member (c : Cell) (b H x : ℕ) where
  date : ℕ
  credit : ℕ
  elapsed : ℕ
  e : ℕ
  g : ℕ
  i : ℕ
  eBound : e ≤ c.spread
  gBound : g ≤ c.spread
  iBound : i ≤ cost c e g
  raw : date + elapsed + e = c.time
  odd : credit + grade elapsed x = c.base + g
  state : run elapsed x = i + scale c e g
  prior : ∀ j < elapsed, run j x ≠ b
  high : 2^(e+H)*b < scale c e g

variable {c : Cell} {b H x x' y q : ℕ}

def duration (a : Member c b H x) : ℕ := a.elapsed + (a.e+H)

theorem common (a : Member c b H x) (h : JoinsAt c H y q) :
    run (duration a) x = y ∧
    a.date + duration a = c.time+H ∧
    a.credit + grade (duration a) x = c.base+q := by
  have j := h a.e a.eBound a.g a.gBound a.i a.iBound
  obtain ⟨r,s⟩ := align c a.e a.g a.i
  unfold duration
  rw [run_add,grade_add,a.state,run_add,grade_add,r,s]
  have t := a.raw
  have u := a.odd
  exact ⟨j.1,by omega,by omega⟩

theorem clear (a : Member c b H x) :
    ∀ j < duration a, run j x ≠ b := by
  intro j hj
  rcases lt_or_ge j a.elapsed with hl | hl
  · exact a.prior j hl
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hl
  unfold duration at hj
  have l : 2^(a.e+H)*b < run a.elapsed x := by
    rw [a.state]
    exact lt_of_lt_of_le a.high (Nat.le_add_left _ _)
  rw [run_add]
  exact no_early l (by omega)

/-- The first visit is characterized by the common continuation,
even if the same site occurs again later. -/
theorem visits (a : Member c b H x) (h : JoinsAt c H y q) (l : ℕ) :
    First b l x ↔ ∃ t, l = duration a + t ∧ First b t y := by
  have r := (common a h).1
  constructor
  · intro hl
    have d : duration a ≤ l := le_of_not_gt (fun w => clear a l w hl.1)
    obtain ⟨t,ht⟩ := Nat.exists_eq_add_of_le d
    refine ⟨t,ht,?_,?_⟩
    · have z := hl.1
      rw [ht,run_add,r] at z
      exact z
    · intro k hk
      have z := hl.2 (duration a+k) (by omega)
      rwa [run_add,r] at z
  · rintro ⟨t,rfl,ht⟩
    constructor
    · rw [run_add,r,ht.1]
    · intro k hk
      rcases lt_or_ge k (duration a) with d | d
      · exact clear a k d
      obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le d
      rw [run_add,r]
      exact ht.2 _ (by omega)

/-- A partner must give the same two endpoint clocks. -/
theorem partner (a : Member c b H x) (a' : Member c b H x')
    (h : JoinsAt c H y q) {l : ℕ} (hl : First b l x) :
    ∃ l', First b l' x' ∧ a.date + l = a'.date + l' ∧
        a.credit + grade l x = a'.credit + grade l' x' := by
  obtain ⟨t,rfl,ht⟩ := (visits a h l).mp hl
  refine ⟨duration a' + t,(visits a' h _).mpr ⟨t,rfl,ht⟩,?_⟩
  obtain ⟨r,s,w⟩ := common a h
  obtain ⟨r',s',w'⟩ := common a' h
  rw [grade_add,grade_add (duration a'),r,r']
  omega

#print axioms common
#print axioms clear
#print axioms visits
#print axioms partner

end Partners
