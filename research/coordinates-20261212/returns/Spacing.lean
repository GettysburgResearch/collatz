import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range
import Mathlib.Tactic.Ring

/-!
Finite spacing bound in SPACING.md. All clocks and counts are natural
numbers. The estimates from the Subspace Theorem are separate written work.
-/
namespace ReturnSpacing
open Finset

structure Path (x a : ℕ → ℕ) : Prop where
  positive : ∀ i, 0 < a i
  step : ∀ i, 2^(a i) * x (i+1) = 3*x i + 1

variable {x a : ℕ → ℕ} {t d n k p h m D : ℕ}

/-- An upper bound on upward motion, including the unit shift. -/
theorem growth (path : Path x a) (t : ℕ) :
    2^t * (x t + 1) ≤ 3^t * (x 0 + 1) := by
  induction t with
  | zero => simp
  | succ t ih =>
    have hu : 2 * x (t+1) ≤ 3*x t + 1 := by
      rw [← path.step t]
      exact Nat.mul_le_mul_right _ (by
        simpa using Nat.pow_le_pow_right (show 0 < 2 by decide) (path.positive t))
    calc
      _ = 2^t * (2 * (x (t+1) + 1)) := by rw [Nat.pow_succ, Nat.mul_assoc]
      _ ≤ 2^t * (3 * (x t + 1)) := Nat.mul_le_mul_left _ (by omega)
      _ = 3 * (2^t * (x t + 1)) := by ring
      _ ≤ 3 * (3^t * (x 0 + 1)) := Nat.mul_le_mul_left _ ih
      _ = _ := by rw [Nat.pow_succ]; ring

theorem short (path : Path x a) (hn : 0 < n)
    (hs : x 0 + 1 ≤ 2^n) (ht : t ≤ 5*n) : x t < 2^(4*n) := by
  have h₁ := growth path t
  have h₂ : 2^(5*n) * (x t + 1) ≤ 3^(5*n) * (x 0 + 1) := by
    conv_lhs => rw [← Nat.sub_add_cancel ht, Nat.pow_add, Nat.mul_assoc]
    conv_rhs => rw [← Nat.sub_add_cancel ht, Nat.pow_add, Nat.mul_assoc]
    exact Nat.mul_le_mul (Nat.pow_le_pow_left (by decide) _) h₁
  have h₃ : 3^(5*n) * (x 0 + 1) < 2^(5*n) * 2^(4*n) := by
    calc
      _ ≤ 3^(5*n) * 2^n := Nat.mul_le_mul_left _ hs
      _ = (3^5 * 2)^n := by rw [Nat.pow_mul, Nat.mul_pow]
      _ < (2^5 * 2^4)^n := Nat.pow_lt_pow_left (by decide) hn.ne'
      _ = _ := by rw [Nat.mul_pow, Nat.pow_mul, Nat.pow_mul 2 4]
  have h₄ := Nat.lt_of_mul_lt_mul_left (h₂.trans_lt h₃)
  omega

/-- A shared word of length n enforces the low n digits. -/
theorem agreement (path : Path x a) (i j n : ℕ)
    (he : ∀ v < n, a (i+v) = a (j+v)) : x i ≡ x j [MOD 2^n] := by
  induction n generalizing i j with
  | zero => simp [Nat.ModEq, Nat.mod_one]
  | succ n ih =>
    have ea : a i = a j := by simpa using he 0 (by omega)
    have e := ih (i+1) (j+1) (fun v hv => by
      simpa [Nat.add_assoc] using he (1+v) (by omega))
    have ec := e.mul_left' (2^(a i))
    rw [path.step i, ea, path.step j, ← Nat.pow_add] at ec
    have ep := path.positive j
    apply Nat.ModEq.cancel_left_of_coprime ((show Nat.Coprime 2 3 by decide).pow_left _)
    apply Nat.ModEq.add_right_cancel (Nat.ModEq.refl 1)
    exact Nat.ModEq.of_dvd (pow_dvd_pow 2 (by omega)) ec

theorem one_gap (path : Path x a) (hn : 0 < n)
    (hs : x 0 + 1 ≤ 2^n) (hd : d ≤ n) (sep : x (4*n) ≠ x (4*n+d)) :
    ∃ j, 4*n ≤ j ∧ j < 8*n ∧ a j ≠ a (j+d) := by
  by_contra bad
  have he (v : ℕ) (hv : v < 4*n) : a (4*n+v) = a (4*n+d+v) := by
    rw [show 4*n+d+v = 4*n+v+d by omega]
    exact Classical.byContradiction fun hn => bad ⟨_, by omega, by omega, hn⟩
  exact sep ((agreement path _ _ _ he).eq_of_lt_of_lt
    (short path hn hs (by omega)) (short path hn hs (by omega)))

def disagreements (a : ℕ → ℕ) (d N : ℕ) : Finset ℕ :=
  (range N).filter fun i => a i ≠ a (i+d)

theorem many_gaps (path : Path x a) (hn : 0 < n)
    (hs : x 0 + 1 ≤ 2^n) (hd : d ≤ n) (sep : ∀ i, x i ≠ x (i+d))
    (k : ℕ) : k ≤ (disagreements a d (4*n*2^k)).card := by
  induction k with
  | zero => exact Nat.zero_le _
  | succ k ih =>
    have hk : n ≤ n*2^k := Nat.le_mul_of_pos_right _ (Nat.two_pow_pos _)
    obtain ⟨j, hj, hj', bad⟩ := one_gap path (hn.trans_le hk)
      (hs.trans (Nat.pow_le_pow_right (by decide) hk)) (hd.trans hk) (sep _)
    rw [Nat.pow_succ]
    have e₁ : 4*n*2^k = 4*(n*2^k) := by ring
    have e₂ : 4*n*(2^k*2) = 8*(n*2^k) := by ring
    rw [e₁] at ih
    rw [e₂]
    apply ih.trans_lt
    apply card_lt_card
    refine ⟨?_, ?_⟩
    · intro i hi
      simp only [disagreements, mem_filter, mem_range] at hi ⊢
      exact ⟨by omega, hi.2⟩
    · intro h
      have ht := h (show j ∈ disagreements a d (8*(n*2^k)) by
        exact mem_filter.mpr ⟨mem_range.mpr hj', bad⟩)
      exact (not_lt_of_ge hj) (mem_range.mp (mem_filter.mp ht).1)

/-- No earlier multiple comes within D of the zero residue. -/
def Spaced (p h m D : ℕ) : Prop :=
  D ≤ p ∧ ∀ z, 0 < z → z < m → D ≤ z*h % p ∧ z*h % p + D ≤ p

private theorem ordered (hsp : Spaced p h m D) {i j u v : ℕ}
    (hi : i ≤ j) (hj : j < m) (hu : u < D) (hv : v < D)
    (eq : u+i*h ≡ v+j*h [MOD p]) : u = v := by
  have e : u ≡ v+(j-i)*h [MOD p] := by
    apply Nat.ModEq.add_right_cancel (Nat.ModEq.refl (i*h))
    rw [Nat.add_assoc, ← Nat.add_mul, Nat.sub_add_cancel hi]
    exact eq
  rcases hi.eq_or_lt with hij|hij
  · subst j
    simp only [Nat.sub_self, Nat.zero_mul, Nat.add_zero] at e
    exact e.eq_of_lt_of_lt (hu.trans_le hsp.1) (hv.trans_le hsp.1)
  obtain ⟨h1,h2⟩ := hsp.2 (j-i) (by omega) (by omega)
  have e' : u ≡ v+((j-i)*h % p) [MOD p] := by
    unfold Nat.ModEq
    rw [Nat.add_mod_mod]
    exact e
  have := e'.eq_of_lt_of_lt (hu.trans_le hsp.1) (by omega)
  omega

theorem separated (hsp : Spaced p h m D) {i j u v : ℕ}
    (hi : i < m) (hj : j < m) (hu : u < D) (hv : v < D)
    (eq : u+i*h ≡ v+j*h [MOD p]) : u = v := by
  rcases le_total i j with hij|hji
  · exact ordered hsp hij hj hu hv eq
  · exact (ordered hsp hji hi hv hu eq.symm).symm

private theorem along (neq : a t ≠ a (t+m*h)) :
    ∃ i < m, a (t+i*h) ≠ a (t+i*h+h) := by
  by_contra bad
  have hs (i : ℕ) (hi : i ≤ m) : a t = a (t+i*h) := by
    induction i with
    | zero => simp
    | succ i ih =>
      rw [Nat.succ_mul, ← Nat.add_assoc]
      exact (ih (by omega)).trans (Classical.byContradiction fun e => bad ⟨_, hi, e⟩)
  exact neq (hs m le_rfl)

/-- The lifted intervals are disjoint, so no multiplicity m is lost. -/
theorem transfer (hp : 0 < p) (hsp : Spaced p h m D) (per : ∀ i, a (i%p) = a i)
    (hit : m*h % p = d ∨ (m*h+d) % p = 0) :
    (disagreements a d D).card ≤ (disagreements a h p).card := by
  have hpmod {i j : ℕ} (e : i ≡ j [MOD p]) : a i = a j := by
    exact (per i).symm.trans ((congrArg a e).trans (per j))
  have start : ∃ s, ∀ t, a t ≠ a (t+d) → a (t+s) ≠ a (t+s+m*h) := by
    rcases hit with e|e
    · refine ⟨0, ?_⟩
      intro t he
      have em : m*h ≡ d [MOD p] := by
        unfold Nat.ModEq
        rw [← e, Nat.mod_mod]
      simpa only [Nat.add_zero, hpmod (em.add_left t)] using
        (show a t ≠ a (t+m*h) by rw [hpmod (em.add_left t)]; exact he)
    · refine ⟨d, ?_⟩
      intro t he
      have em : d + m*h ≡ 0 [MOD p] := by
        unfold Nat.ModEq
        rw [Nat.add_comm, e, Nat.zero_mod]
      rw [Nat.add_assoc, hpmod (em.add_left t), Nat.add_zero]
      exact he.symm
  obtain ⟨s,hs⟩ := start
  have w (u : ℕ) (hu : u ∈ disagreements a d D) :=
    along (m := m) (h := h) (hs u (mem_filter.mp hu).2)
  let j (u : ℕ) (hu : u ∈ disagreements a d D) := Classical.choose (w u hu)
  let F (u : ℕ) := if hu : u ∈ disagreements a d D then (u+s+j u hu*h)%p else 0
  apply card_le_card_of_injOn F
  · intro u hu
    change u ∈ disagreements a d D at hu
    unfold F
    rw [dite_eq_left hu]
    refine mem_filter.mpr ⟨mem_range.mpr (Nat.mod_lt _ hp), ?_⟩
    rw [per, hpmod (Nat.ModEq.add_right h (Nat.mod_modEq _ _))]
    exact (Classical.choose_spec (w u hu)).2
  · intro u hu v hv e
    change u ∈ disagreements a d D at hu
    change v ∈ disagreements a d D at hv
    unfold F at e
    rw [dite_eq_left hu, dite_eq_left hv] at e
    apply separated hsp (Classical.choose_spec (w u hu)).1
      (Classical.choose_spec (w v hv)).1
      (mem_range.mp (mem_filter.mp hu).1) (mem_range.mp (mem_filter.mp hv).1)
    apply Nat.ModEq.add_right_cancel (Nat.ModEq.refl s)
    rw [Nat.add_right_comm u, Nat.add_right_comm v]
    exact e

theorem cyclic (path : Path x a) (hp : 0 < p) (per : ∀ i, a (i%p) = a i)
    (hn : 0 < n) (hs : x 0 + 1 ≤ 2^n) (hd : d ≤ n)
    (sep : ∀ i, x i ≠ x (i+d))
    (hit : m*h % p = d ∨ (m*h+d) % p = 0)
    (hsp : Spaced p h m D) (size : 4*n*2^k ≤ D) :
    k ≤ (disagreements a h p).card := by
  apply (many_gaps path hn hs hd sep k).trans
  apply le_trans _ (transfer hp hsp per hit)
  apply card_le_card
  intro i hi
  simp only [disagreements, mem_filter, mem_range] at hi ⊢
  exact ⟨hi.1.trans_le size, hi.2⟩

#print axioms many_gaps
#print axioms transfer
#print axioms cyclic

end ReturnSpacing
