import Mathlib.Data.Nat.ModEq
import DynamicsReach

/-! The finite arithmetic behind the supercritical coverage and the trit test. -/
namespace SeedThreshold
open DynamicsReach

theorem join (a : ℕ) (w u : List Bool) :
    num a (w ++ u) = 3^grade u * num a w + 2^w.length * offset u := by
  induction w with
  | nil => simp [num, grade, offset]
  | cons b w ih =>
    unfold num at ih ⊢
    have g : grade (w ++ u) = grade w + grade u := by
      clear ih
      induction w with
      | nil => simp [grade]
      | cons b w ih => cases b <;> simp [grade, ih, add_right_comm]
    cases b <;> simp only [List.cons_append,List.length_cons,grade,offset,g,pow_add,pow_succ] at *
    · nlinarith [congrArg (fun z : ℕ => 2*z) ih]
    · nlinarith [congrArg (fun z : ℕ => 2*z) ih]

/-- A suffix determines the numerator modulo the power of three from its grade. -/
theorem residue (a : ℕ) (w u : List Bool) :
    num a (w ++ u) % 3^grade u = (2^w.length * offset u) % 3^grade u := by
  rw [join, Nat.mul_add_mod]

theorem pad (a g : ℕ) : num a (List.replicate g false) = a := by
  have h : grade (List.replicate g false) = 0 ∧ offset (List.replicate g false) = 0 := by
    induction g with
    | zero => simp [grade,offset]
    | succ g ih => simp [List.replicate_succ, grade,offset, ih.1,ih.2]
  simp [num,h.1,h.2]

theorem outer_pad (a g : ℕ) (w : List Bool) :
    num a (w ++ List.replicate g false) = num a w := by
  have h : grade (List.replicate g false) = 0 ∧ offset (List.replicate g false) = 0 := by
    induction g with
    | zero => simp [grade,offset]
    | succ g ih => simp [List.replicate_succ, grade,offset, ih.1,ih.2]
  rw [join,h.1,h.2]
  simp

/-- At cost d and grade r, an inverse block with endpoint still a ternary unit
exists on every unit input. H is an intercept bound and l the inner length. -/
def Blocks (d r H : ℕ) : Prop :=
  ∀ c l : ℕ, c%3 ≠ 0 → H * 2^(l+d) ≤ c →
  ∃ (a : ℕ) (w : List Bool), a%3 ≠ 0 ∧ w.length = d ∧ grade w = r ∧
                 c = 3^r * a + 2^l * offset w ∧ offset w + H*3^r ≤ H*2^d

theorem of_ternary_test {d r H : ℕ}
    (test : ∀ c l : ℕ, c%3 ≠ 0 →
      ∃ (u : ℕ) (w : List Bool), u%3 ≠ 0 ∧ w.length = d ∧ grade w = r ∧
        c ≡ 3^r * u + 2^l * offset w [MOD 3^r*3] ∧
        offset w + H*3^r ≤ H*2^d) : Blocks d r H := by
  intro c l hu hl
  obtain ⟨u,w,unit,hw,hg,hc,ho⟩ := test c l hu
  have bound : 2^l * offset w ≤ c := by
    rw [pow_add] at hl
    have h := Nat.mul_le_mul_left (2^l) (le_trans (Nat.le_add_right _ _) ho)
    exact h.trans (by rw [mul_left_comm];exact hl)
  have eq : c - 2^l * offset w ≡ 3^r * u [MOD 3^r*3] := by
    apply Nat.ModEq.add_right_cancel' (2^l * offset w)
    rwa [Nat.sub_add_cancel bound]
  have dvd := (eq.dvd_iff (dvd_mul_right _ _)).mpr (dvd_mul_right _ _)
  obtain ⟨a,ha⟩ := dvd
  rw [ha] at eq
  have un : a ≡ u [MOD 3] := Nat.ModEq.mul_left_cancel' (by positivity) eq
  exact ⟨a,w,by rw [show a%3 = u%3 from un];exact unit,hw,hg,
          by rw [←ha,Nat.sub_add_cancel bound],ho⟩

theorem descend {c l d r H : ℕ} (A : Blocks d r H)
    (unit : c%3 ≠ 0) (large : H * 2^(l+d) ≤ c) :
    ∃ (a : ℕ) (w : List Bool), a%3 ≠ 0 ∧ H*2^l ≤ a ∧ w.length = d ∧
                   grade w = r ∧ c = 3^r * a + 2^l * offset w := by
  obtain ⟨a,w,hu,hw,hg,hc,ho⟩ := A c l unit large
  refine ⟨a,w,hu,?_,hw,hg,hc⟩
  apply le_of_mul_le_mul_left _ (show 0 < (3:ℕ)^r by positivity)
  rw [pow_add, hc] at large
  nlinarith [Nat.mul_le_mul_left (2^l) ho]

theorem cover {d r H : ℕ} (A : Blocks d r H)
    (b l c : ℕ) (unit : c%3 ≠ 0) (large : H * 2^(l+b*d) ≤ c) :
    ∃ (v : ℕ) (w : List Bool), v%3 ≠ 0 ∧ w.length = l+b*d ∧
                 num v w = c ∧ 3^(b*r)*v ≤ c := by
  induction b generalizing c with
  | zero =>
    exact ⟨c,List.replicate l false,unit,by simp,pad c l,by simp⟩
  | succ b ih =>
    rw [Nat.succ_mul, ← add_assoc] at large
    obtain ⟨a,u,ha,hl,hu,hg,he⟩ := descend A unit large
    obtain ⟨v,w,hv,hw,hwc,hbound⟩ := ih a ha hl
    refine ⟨v,w ++ u,hv,?_,?_,?_⟩
    · rw [List.length_append,hw,hu,Nat.succ_mul,add_assoc]
    · rw [join,hg,hwc,hw,he]
    · rw [Nat.succ_mul, pow_add,he]
      rw [mul_comm (3^(b*r)),mul_assoc]
      exact le_trans (Nat.mul_le_mul_left (3^r) hbound) (Nat.le_add_right _ _)

theorem reach {d r H : ℕ} (A : Blocks d r H)
    (b l g c : ℕ) (unit : c%3 ≠ 0) (large : H * 2^(l+b*d) ≤ c) :
    ∃ (v : ℕ) (w : List Bool), v%3 ≠ 0 ∧ w.length = l+b*d+g ∧
                 num v w = c ∧ 3^(b*r)*v ≤ c := by
  obtain ⟨v,w,hv,hw,he,hb⟩ := cover A b l c unit large
  exact ⟨v,w ++ List.replicate g false,hv,by simp [hw],by rw [outer_pad,he],hb⟩

#print axioms residue
#print axioms of_ternary_test
#print axioms descend
#print axioms cover
#print axioms reach
end SeedThreshold
