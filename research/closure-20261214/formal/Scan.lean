import Decode

/-!
A finite, executable version of both open tests. Large-scale efficiency is
not claimed. The proof of equivalence is independent of any sample runs.
-/
namespace Collatz.Gaps

theorem run_spec {x : Nat} (hx : x%2 = 1) (g : Nat) :
    let p := run x g
    p.1.length = g ∧ (∀ a ∈ p.1, 0 < a) ∧ p.2%2 = 1 ∧
    iter x p.1.sum = p.2 ∧ 2^p.1.sum * p.2 = offset p.1 + 3^g*x := by
  induction g with
  | zero => simp [run, iter, offset, hx]
  | succ g ih =>
    obtain ⟨w,y,hp⟩ : ∃ w y, run x g = (w,y) := ⟨_,_,rfl⟩
    rw [hp] at ih
    obtain ⟨hl,hw,hy,hiter,hf⟩ := ih
    obtain ⟨a,D,ha,hD,hi,he⟩ := next_odd y hy
    have hr : run x (g+1) = (a::w,D) := by
      rw [run,hp]
      simp only [← he, strip_odd hD a]
    rw [hr]
    change w.length = g at hl
    change iter x w.sum = y at hiter
    change 2^w.sum * y = offset w + 3^g*x at hf
    refine ⟨by simp [hl],?_,hD,?_,?_⟩
    · intro b hb
      rcases List.mem_cons.mp hb with hb | hb
      · exact hb ▸ ha
      · exact hw b hb
    · change iter x (a::w).sum = D
      rw [List.sum_cons, Nat.add_comm a, iter_add, hiter, hi]
    · change 2^(a::w).sum * D = offset (a::w) + 3^(g+1)*x
      rw [List.sum_cons, Nat.add_comm a, Nat.pow_add, Nat.mul_assoc, he,
        offset, Nat.pow_succ 3]
      calc
        _ = 2^w.sum + 3*(2^w.sum*y) := by grind
        _ = _ := by rw [hf]; grind

def slot (D : Nat) : Nat :=
  if D < 3 then 0 else slot (D/3) + 1
termination_by D
decreasing_by omega

theorem slot_spec {D : Nat} (h : 0 < D) :
    3^(slot D) ≤ D ∧ D < 3*3^(slot D) := by
  induction D using Nat.strongRecOn with
  | ind D ih =>
    rw [slot]
    split
    · simp; omega
    · have hh := ih (D/3) (by omega) (by omega)
      rw [Nat.pow_succ]
      omega

theorem slot_eq {D k : Nat} (hl : 3^k ≤ D) (hr : D < 3*3^k) : slot D = k := by
  have h := slot_spec (Nat.lt_of_lt_of_le (Nat.pow_pos (by decide)) hl)
  have aux : ∀ a b : Nat, 3^a ≤ D → D < 3*3^b → a ≤ b := by
    intro a b ha hb
    apply Nat.le_of_not_gt
    intro hab
    have ht := Nat.pow_le_pow_right (by decide : 0 < 3) (show b+1 ≤ a by omega)
    rw [Nat.pow_succ] at ht
    omega
  exact Nat.le_antisymm (aux _ _ h.1 hr) (aux _ _ hl h.2)

/-- true selects the actual-endpoint test. false selects the coarser test. -/
def test (tight : Bool) (g k D t : Nat) : Prop :=
  if tight then Tight g D t else Bin g k t

def cutoff (tight : Bool) (g : Nat) : Nat := if tight then g else 3*g

def Empty (tight : Bool) :=
  ∀ g k w D, Dyadic g → Band g k → Address g k w D → ¬ test tight g k D w.sum

private instance (g k : Nat) : Decidable (Band g k) := by unfold Band; infer_instance
private instance (tight : Bool) (g k D t : Nat) : Decidable (test tight g k D t) := by
  unfold test Tight Bin
  cases tight <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> infer_instance

def pass (tight : Bool) (g x : Nat) : Bool :=
  if x%2 = 1 then
    let p := run x g
    let k := slot p.2
    decide (Band g k → p.2 < 3^g → ¬ test tight g k p.2 p.1.sum)
  else true

def scan (tight : Bool) (g : Nat) : Bool :=
  (List.range (cutoff tight g)).all (pass tight g)

theorem scan_iff (tight : Bool) :
    (∀ g, Dyadic g → 512 ≤ g → scan tight g = true) ↔ Empty tight := by
  constructor
  · intro hs g k w D hd hb ha ht
    have hx : ∃ x, x < cutoff tight g ∧ x%2=1 ∧ run x g = (w,D) := by
      cases tight
      · exact ha.decode_bin ht
      · exact ha.decode_tight ht
    obtain ⟨x,hxl,hxo,hr⟩ := hx
    have hp := List.all_eq_true.mp (hs g hd hb.1) x (List.mem_range.mpr hxl)
    obtain ⟨_,_,_,hl,hu,hD,_⟩ := ha
    simp only [pass, hxo, ↓reduceIte, hr, slot_eq hl hu, decide_eq_true_eq] at hp
    exact hp hb hD ht
  · intro h g hd _
    apply List.all_eq_true.mpr
    intro x _
    unfold pass
    split
    · rename_i hx
      have hr := run_spec hx g
      obtain ⟨hl,hw,ho,_,he⟩ := hr
      obtain ⟨hlo,hhi⟩ := slot_spec (D := (run x g).2) (by omega)
      simp only [decide_eq_true_eq]
      intro hb hD
      apply h g _ (run x g).1 (run x g).2 hd hb
      refine ⟨hl,hw,ho,hlo,hhi,hD,?_⟩
      rw [he,Nat.add_mul_mod_self_left]
    · rfl

/-- Both parameter choices yield a sufficient, universally quantified finite scan. -/
theorem of_scan (tight : Bool) (h : ∀ g, Dyadic g → 512 ≤ g → scan tight g = true) :
    ReachesOne := by
  have e := (scan_iff tight).mp h
  cases tight
  · exact of_bins e
  · exact of_tight e

end Collatz.Gaps
