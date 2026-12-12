import IsoBalance
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Int.Interval

/-!
Joining two residuals using only their grade gap and normalized integer
offset. No bound on the absolute grade is required.
-/

namespace Iso

private lemma same_step {A B : Arm} (e : Bool)
    (hc : off A B % 2 = 0) : par A e = par B e := by
  have h₁ := off_par A B e
  have h₂ := par_le A e
  have h₃ := par_le B e
  omega

private lemma half {A B : Arm} (h : A.g ≤ B.g) (hc : off A B % 2 = 0) :
    ∃ e, (step A e).g=A.g ∧ (step B e).g=B.g ∧
      off (step A e) (step B e) = off A B / 2 := by
  obtain ⟨e,he⟩ := choose A 0 (by decide)
  have hf := same_step e hc
  have h₀ := off_step e h (by rw [grade,grade]; omega)
  rw [← hf,he] at h₀
  norm_num at h₀
  exact ⟨e,by rw [grade,grade]; omega⟩

private lemma mixed {A B : Arm} {h : ℕ} (hg : B.g=A.g+h+1)
    (hc : off A B % 2 ≠ 0) :
    ∃ e, (step B e).g = (step A e).g+h ∧
      off (step A e) (step B e) = (off A B - 3^h) / 2 := by
  obtain ⟨e,he⟩ := choose A 1 (by decide)
  have h₁ := off_par A B e
  have hb := par_le B e
  have hf : par B e=0 := by omega
  have hs : (step B e).g = (step A e).g+h := by rw [grade,grade]; omega
  have ht := off_step (A:=A) (B:=B) e (by omega) (by omega)
  rw [he,hf,hs,Nat.add_sub_cancel_left] at ht
  norm_num at ht
  exact ⟨e,hs,by omega⟩

private lemma raise_left (A B : Arm) (hg : A.g = B.g) (hc : off A B % 2 ≠ 0) :
    ∃ e, (step A e).g = (step B e).g+1 ∧
      2 * off (step B e) (step A e) = 1 - 3 * off A B := by
  obtain ⟨e,he⟩ := choose A 1 (by decide)
  have h₁ := off_par A B e
  have hb := par_le B e
  have hf : par B e=0 := by omega
  have hs : (step A e).g = (step B e).g+1 := by rw [grade,grade]; omega
  have ht := off_step (A:=B) (B:=A) e (by omega) (by omega)
  have hk : off B A = -off A B := by simp [off,hg]
  rw [he,hf,hk] at ht
  norm_num at ht
  exact ⟨e,hs,by omega⟩

private lemma raise_right (A B : Arm) (hg : A.g = B.g) (hc : off A B % 2 ≠ 0) :
    ∃ e, (step B e).g = (step A e).g+1 ∧
      2 * off (step A e) (step B e) = 1 + 3 * off A B := by
  have hk : off B A = -off A B := by simp [off,hg]
  obtain ⟨e,h1,h2⟩ := raise_left B A hg.symm (by omega)
  exact ⟨e,h1,by omega⟩

private lemma diff_reverse (A B : Arm) : diff B A = -diff A B := by
  rw [diff,diff,peak,peak,max_comm B.g A.g]
  ring

private lemma tied_same (A B : Arm) (hg : A.g=B.g) (hc : off A B = 0) : A=B := by
  simp [off,hg] at hc
  cases A; cases B
  simp only [Arm.mk.injEq]
  simp only at hg hc
  omega

private lemma unit_merge (A B : Arm) (hg : A.g=B.g) (hc : off A B = 1) :
    ∃ w : Word, w.length ≤ 3 ∧ run A w = run B w := by
  obtain ⟨e,h1,h2⟩ := raise_right A B hg (by omega)
  obtain ⟨f,h3,h4,h5⟩ := half (A:=step A e) (B:=step B e) (by omega) (by omega)
  obtain ⟨k,h6,h7⟩ := mixed (A:=step (step A e) f) (B:=step (step B e) f)
    (h:=0) (by omega) (by omega)
  rw [pow_zero] at h7
  refine ⟨[e,f,k],le_rfl,?_⟩
  simp only [run_cons,run_nil]
  exact tied_same _ _ (by omega) (by omega)

theorem tied_merge (A B : Arm) (hg : A.g=B.g) :
    ∃ w : Word, w.length ≤ 3 * (off A B).natAbs ∧ run A w = run B w := by
  suffices pos : ∀ n : ℕ, ∀ A B : Arm, A.g=B.g → off A B = (n:ℤ) →
      ∃ w : Word, w.length ≤ 3*n ∧ run A w = run B w by
    rcases Int.natAbs_eq_iff.mp (rfl : (off A B).natAbs = _) with h|h
    · exact pos _ A B hg h
    · have he : off B A = -off A B := by simp [off,hg]
      obtain ⟨w,hw,he'⟩ := pos (off A B).natAbs B A hg.symm (by omega)
      exact ⟨w,hw,he'.symm⟩
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro A B hg hn
    by_cases h0 : n=0
    · subst n
      exact ⟨[],le_rfl,tied_same A B hg hn⟩
    by_cases h1 : n=1
    · subst n
      exact unit_merge A B hg hn
    by_cases h2 : off A B % 2 = 0
    · obtain ⟨e,ha,hb,hc⟩ := half hg.le h2
      obtain ⟨w,hw,he⟩ := ih (n/2) (by omega) (step A e) (step B e) (by omega) (by omega)
      exact ⟨e::w,by rw [List.length_cons]; omega,he⟩
    by_cases hm : n%4=1
    · obtain ⟨e,ha,hb⟩ := raise_left A B hg h2
      obtain ⟨f,hc,hd⟩ := mixed (A:=step B e) (B:=step A e) (h:=0)
        (by omega) (by omega)
      rw [pow_zero] at hd
      let X := step (step A e) f
      let Y := step (step B e) f
      change X.g=Y.g+0 at hc
      change off Y X = _ at hd
      have ht : off X Y = -off Y X := by simp [off,show X.g=Y.g by omega]
      obtain ⟨w,hw,he⟩ := ih ((3*n+1)/4) (by omega) X Y (by omega) (by omega)
      exact ⟨e::f::w,by simp only [List.length_cons]; omega,he⟩
    · obtain ⟨e,ha,hb⟩ := raise_right A B hg h2
      obtain ⟨f,hc,hd⟩ := mixed (A:=step A e) (B:=step B e) (h:=0)
        (by omega) (by omega)
      rw [pow_zero] at hd
      obtain ⟨w,hw,he⟩ := ih ((3*n-1)/4) (by omega) (step (step A e) f)
        (step (step B e) f) (by omega) (by omega)
      exact ⟨e::f::w,by simp only [List.length_cons]; omega,he⟩

private def Can (h : ℕ) (c : ℤ) (N : ℕ) : Prop :=
  ∀ A B : Arm, B.g=A.g+h → off A B=c →
    ∃ w : Word, w.length ≤ N ∧ run A w = run B w

private lemma joining (h : ℕ) (c : ℤ) : ∃ N, Can h c N := by
  induction h generalizing c with
  | zero =>
    refine ⟨3*c.natAbs,?_⟩
    intro A B hg hc
    rw [← hc]
    exact tied_merge A B (by omega)
  | succ h ih =>
    have aux : ∀ d : ℤ, d ≠ 0 → ∃ N, Can (h+1) d N := by
      intro d
      generalize hx : d.natAbs = n
      induction n using Nat.strong_induction_on generalizing d with
      | ind n rec =>
        intro hd
        by_cases he : d%2=0
        · obtain ⟨N,hn⟩ := rec (d/2).natAbs (by omega) (d/2) rfl (by omega)
          refine ⟨N+1,?_⟩
          intro A B hg hc
          obtain ⟨e,ha,hb,ht⟩ := half (A:=A) (B:=B) (by omega) (by omega)
          obtain ⟨w,hw,hw'⟩ := hn (step A e) (step B e) (by omega) (by omega)
          exact ⟨e::w,by rw [List.length_cons]; omega,hw'⟩
        · obtain ⟨N,hn⟩ := ih ((d-3^h)/2)
          refine ⟨N+1,?_⟩
          intro A B hg hc
          obtain ⟨e,ha,hb⟩ := mixed (A:=A) (B:=B) (h:=h) (by omega) (by omega)
          obtain ⟨w,hw,hw'⟩ := hn (step A e) (step B e) ha (by omega)
          exact ⟨e::w,by rw [List.length_cons]; omega,hw'⟩
    by_cases hz : c=0
    · subst c
      have hlt : (1:ℤ) < 3^(h+1) := one_lt_pow₀ (by decide) (by omega)
      obtain ⟨N,hn⟩ := aux ((1-(3:ℤ)^(h+1))/2) (by omega)
      refine ⟨N+1,?_⟩
      intro A B hg hc
      obtain ⟨e,he⟩ := choose A 1 (by decide)
      have hs : par B e = 1 := (same_step (A:=A) (B:=B) e
        (by omega)).symm.trans he
      have hf : (step B e).g=(step A e).g+(h+1) := by rw [grade,grade]; omega
      have ho := off_step (A:=A) (B:=B) e (by omega) (by omega)
      rw [hf,Nat.add_sub_cancel_left,hc,he,hs] at ho
      norm_num at ho
      obtain ⟨w,hw,hw'⟩ := hn (step A e) (step B e) hf (by omega)
      exact ⟨e::w,by rw [List.length_cons]; omega,hw'⟩
    · exact aux c hz

private lemma diff_off (A B : Arm) (h : A.g ≤ B.g) : diff A B = -off A B := by
  unfold diff peak off
  rw [max_eq_right h,Nat.sub_self,pow_zero]
  ring

theorem uniform_merge (P : ℕ) :
    ∃ N : ℕ, ∀ A B : Arm, Small P A B →
      ∃ w : Word, w.length ≤ N ∧ run A w = run B w := by
  let U := Finset.range (P+1) ×ˢ Finset.Icc (-(limit P:ℤ)) (limit P:ℤ)
  let bound := fun x : ℕ × ℤ => Classical.choose (joining x.1 x.2)
  let N := U.sup bound
  have aux : ∀ A B : Arm, A.g≤B.g → Small P A B →
      ∃ w : Word, w.length ≤ N ∧ run A w = run B w := by
    rintro A B h ⟨ha,_,hb⟩
    unfold peak at ha
    rw [diff_off A B h,Int.natAbs_neg] at hb
    have hu : (B.g-A.g,off A B) ∈ U :=
      Finset.mem_product.mpr ⟨Finset.mem_range.mpr (by omega),Finset.mem_Icc.mpr (by omega)⟩
    have hn : bound (B.g-A.g,off A B) ≤ N := Finset.le_sup hu
    obtain ⟨w,hw,he⟩ := Classical.choose_spec (joining (B.g-A.g) (off A B))
      A B (by omega) rfl
    exact ⟨w,hw.trans hn,he⟩
  refine ⟨N,?_⟩
  intro A B hs
  rcases le_total A.g B.g with h|h
  · exact aux A B h hs
  · have hs' : Small P B A := by
      unfold Small
      rw [diff_reverse, Int.natAbs_neg,show peak B A=peak A B by unfold peak; omega]
      exact ⟨hs.2.1,hs.1,hs.2.2⟩
    obtain ⟨w,hw,he⟩ := aux B A h hs'
    exact ⟨w,hw,he.symm⟩

#print axioms uniform_merge

end Iso
