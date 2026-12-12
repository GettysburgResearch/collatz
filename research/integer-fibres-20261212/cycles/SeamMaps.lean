import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
Finite combinatorial part of SEAM_MAPS.md.
A quartet row has signs +,-,-,+. A backward extension uses a calendar
in order from newest to oldest. Its attached real weights can be arbitrary.
-/

namespace Boreal.SeamMaps

structure Row where
  a : ℤ
  b : ℤ
  c : ℤ
  d : ℤ
deriving DecidableEq

def Row.sig (r : Row) := r.a - r.b - r.c + r.d

def Row.binary (r : Row) : Prop :=
  (r.a = 1 ∨ r.a = 2) ∧ (r.b = 1 ∨ r.b = 2) ∧
  (r.c = 1 ∨ r.c = 2) ∧ (r.d = 1 ∨ r.d = 2)

def step (b : ℕ) (old new : Row) (h k : ℤ) : Prop :=
  old.binary ∧
  (b = 2 ∨ (old.a ≤ new.a ∧ old.b ≤ new.b ∧
    old.c ≤ new.c ∧ old.d ≤ new.d)) ∧
  3*h + old.sig = (2:ℤ)^b * k

def zeroRow : Row := ⟨1,1,1,1⟩
def mn : Row := ⟨1,1,2,1⟩
def pl : Row := ⟨2,1,2,2⟩
def mm : Row := ⟨1,2,2,1⟩
def pp : Row := ⟨2,1,1,2⟩
def oneRow : Row := ⟨2,1,1,1⟩
def cut : Row := ⟨1,2,4,2⟩

theorem cutStart :
    3 * (1:ℤ) + cut.sig = (2:ℤ)^2 * 0 ∧
    step 1 mn cut 1 1 := by
  simp [step, cut, mn, Row.sig, Row.binary]

abbrev Tape := List (ℕ × ℝ)

def calendar : ℕ → Tape → Prop
  | _, [] => True
  | b, (c, _) :: xs => (c = 1 ∨ c = 2) ∧ (b = 2 ∨ c = 2) ∧ calendar c xs

def ready (b : ℕ) (n : Row) : Prop := b = 1 ∨ n = pl

def prepared (b : ℕ) (n : Row) (k : ℤ) : Prop :=
  k = 0 ∨ (k = 1 ∧ ready b n) ∨ (k = 2 ∧ (n = mm ∨ n = pp))

inductive Totals : Tape → Row → ℤ → ℝ → Prop
  | nil (n k) : Totals [] n k 0
  | cons {xs : Tape} {n r : Row} {b : ℕ} {w z : ℝ} {h k : ℤ}
      (e : step b r n h k) (t : Totals xs r h z) :
      Totals ((b,w) :: xs) n k (w * (r.sig : ℝ) + z)

lemma chooseTwo {b c : ℕ} {n : Row} (h : ready b n)
    (hc : c = 1 ∨ c = 2) (hp : b = 2 ∨ c = 2) :
    ∃ r s j, step c r n 1 1 ∧ ready c r ∧
      step c s n j 1 ∧ prepared c s j ∧ r.sig ≠ s.sig := by
  rcases hc with rfl | rfl
  · have hn : n = pl := by exact h.resolve_left (by omega)
    subst n
    refine ⟨mn, pp, 0, ?_⟩
    simp [step, ready, prepared, Row.binary, Row.sig, mn, pp, pl]
  · refine ⟨pl, mm, 2, ?_⟩
    simp [step, ready, prepared, Row.binary, Row.sig, mm, pl]

lemma extend {b c : ℕ} {n : Row} {k : ℤ} (h : prepared b n k)
    (hc : c = 1 ∨ c = 2) (hp : b = 2 ∨ c = 2) :
    ∃ r j, step c r n j k ∧ prepared c r j ∨
      (k = 0 ∧ j = 0 ∧ r = zeroRow) := by
  rcases h with rfl | ⟨rfl,hr⟩ | ⟨rfl,hn⟩
  · exact ⟨zeroRow, 0, Or.inr ⟨rfl, rfl, rfl⟩⟩
  · obtain ⟨r, s, j, er, hr', _⟩ := chooseTwo hr hc hp
    exact ⟨r, 1, Or.inl ⟨er, Or.inr (Or.inl ⟨rfl, hr'⟩)⟩⟩
  · rcases hc with rfl | rfl
    · rcases hn with rfl | rfl
      · refine ⟨mm, 2, Or.inl ?_⟩
        simp [step, prepared, Row.sig, Row.binary, mm]
      · refine ⟨oneRow, 1, Or.inl ?_⟩
        simp [step, prepared, ready, Row.sig, Row.binary, oneRow, pp]
    · refine ⟨pp, 2, Or.inl ?_⟩
      simp [step, prepared, Row.sig, Row.binary, pp]

theorem existsTotals {b : ℕ} {n : Row} {k : ℤ} {xs : Tape}
    (hx : calendar b xs) (hn : n.binary) (hr : prepared b n k) :
    ∃ z, Totals xs n k z := by
  induction xs generalizing b n k with
  | nil => exact ⟨_, Totals.nil _ _⟩
  | cons a xs ih =>
    obtain ⟨c,w⟩ := a
    obtain ⟨hc,hp,hs⟩ := hx
    obtain ⟨r,j,h⟩ := extend hr hc hp
    have ef : step c r n j k ∧ prepared c r j := by
      rcases h with h | ⟨rfl,rfl,rfl⟩
      · exact h
      · obtain ⟨ha,hb,hd,he⟩ := hn
        simp [step, prepared, zeroRow, Row.binary, Row.sig]
        omega
    obtain ⟨z, hz⟩ := ih hs ef.1.1 ef.2
    exact ⟨_, Totals.cons ef.1 hz⟩

lemma totalsZero {xs : Tape} {n : Row} {k : ℤ} {z : ℝ}
    (t : Totals xs n k z) (h : ∀ a ∈ xs, a.2 = 0) : z = 0 := by
  induction t with
  | nil => rfl
  | cons e _ ih =>
    simp only [List.forall_mem_cons] at h
    simp [h.1, ih h.2]

/-- A constant weighted sum on all such legal quartet continuations
forces every weight, and the common value, to vanish. -/
theorem forceZero {b : ℕ} {n : Row} {xs : Tape} {v : ℝ}
    (hx : calendar b xs) (h : ready b n)
    (hcst : ∀ z, Totals xs n 1 z → z = v) :
    v = 0 ∧ ∀ a ∈ xs, a.2 = 0 := by
  induction xs generalizing b n v with
  | nil =>
    exact ⟨(hcst 0 (.nil _ _)).symm, by simp⟩
  | cons a xs ih =>
    obtain ⟨c,w⟩ := a
    obtain ⟨hc,hp,hs⟩ := hx
    obtain ⟨r,s,j,er,hr,es,hs',hne⟩ := chooseTwo h hc hp
    have sub : ∀ z, Totals xs r 1 z → z = v - w * (r.sig : ℝ) := by
      intro z hz
      have hq := hcst _ (.cons er hz)
      linarith
    obtain ⟨hu, ht⟩ := ih hs hr sub
    obtain ⟨z, hz⟩ := existsTotals hs es.1 hs'
    have hv := hcst _ (.cons es hz)
    rw [totalsZero hz ht, add_zero] at hv
    have hm : w * ((r.sig:ℝ) - (s.sig:ℝ)) = 0 := by
      rw [mul_sub]
      linarith
    have hh : w = 0 := by
      rcases mul_eq_zero.mp hm with hh | hh
      · exact hh
      · have eq : r.sig = s.sig := by exact_mod_cast sub_eq_zero.mp hh
        exact (hne eq).elim
    refine ⟨by simp [← hv, hh], ?_⟩
    rw [List.forall_mem_cons]
    exact ⟨hh, ht⟩

theorem afterCut {xs : Tape} {v : ℝ} (hx : calendar 1 xs)
    (h : ∀ z, Totals xs mn 1 z → z = v) : v = 0 ∧ ∀ a ∈ xs, a.2 = 0 :=
  forceZero hx (Or.inl rfl) h

def bit₁ (c : ℤ) := if c = 2 then (1:ℤ) else 0
def bit₂ (u c : ℤ) := if u = 1 ∧ c ≠ 1 then (1:ℤ) else 0

theorem twoBits {x y u c : ℤ} (hu : u = 1 ∨ u = 2)
    (hc : c = 1 ∨ c = 2 ∨ c = 4) (huc : u ≤ c)
    (he : 16*x = 9*y + 3*u + 2*c) :
    16*x % 9 = (5 + 5*bit₁ c - 3*bit₂ u c) % 9 ∧
    bit₂ u c = bit₁ c - (u-1) + (if c=4 then 1 else 0) := by
  rcases hu with rfl | rfl <;> rcases hc with rfl | rfl | rfl <;>
    simp [bit₁, bit₂] <;> omega

theorem readBits {b d : ℤ} (hb : -2 ≤ b ∧ b ≤ 2)
    (hd : -2 ≤ d ∧ d ≤ 2) (he : (5*b - 3*d) % 9 = 0) :
    b = 0 ∧ d = 0 := by omega

#print axioms afterCut
#print axioms cutStart
#print axioms twoBits
#print axioms readBits

end Boreal.SeamMaps
