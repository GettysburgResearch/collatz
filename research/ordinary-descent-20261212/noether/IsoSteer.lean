import IsoBasic

/-!
Separate a designated arm, then bring two other grades to equality while
controlling the number of odd steps on the designated arm. The signed
offset step used here is exact, including the new (not old) exponent.
-/

namespace Iso

def quietBit (A : Arm) : Bool := decide (par A false = 1)

lemma quiet (A : Arm) : par A (quietBit A) = 0 := by
  have h := flip A false
  simp only [Bool.not_false] at h
  unfold quietBit
  by_cases ha : par A false = 1 <;> simp [ha] <;> omega

def freeze (A : Arm) : ℕ → Word
  | 0 => []
  | k+1 => quietBit A :: freeze (step A (quietBit A)) k

lemma frozen (A : Arm) (k : ℕ) :
    (run A (freeze A k)).g = A.g ∧ (freeze A k).length = k := by
  induction k generalizing A with
  | zero => exact ⟨rfl,rfl⟩
  | succ k ih =>
    rw [freeze,run_cons,List.length_cons]
    obtain ⟨h₁,h₂⟩ := ih (step A (quietBit A))
    rw [h₁, h₂, grade, quiet]
    simp

private lemma frozen_est (A B : Arm) (k : ℕ) (hle : A.g ≤ B.g)
    (hne : off A B ≠ 0) :
    let A' := run A (freeze A k)
    let B' := run B (freeze A k)
    off A' B' ≠ 0 ∧
    2^k * (off A' B').natAbs ≤ 4^(B'.g-B.g) * (off A B).natAbs := by
  induction k generalizing A B with
  | zero => simp [freeze,hne]
  | succ k ih =>
    let e := quietBit A
    have he : par A e = 0 := quiet A
    have hle' : (step A e).g ≤ (step B e).g := by rw [grade, grade, he]; omega
    have h := off_step e hle hle'
    rw [he] at h
    have hne' : off (step A e) (step B e) ≠ 0 := by
      rcases par_cases B e with hp|hp <;> rw [hp] at h <;> norm_num at h <;> omega
    have hcost : 2*(off (step A e) (step B e)).natAbs ≤
        4^(par B e)*(off A B).natAbs := by
      rcases par_cases B e with hp|hp <;> rw [hp] at h ⊢ <;> norm_num at h ⊢ <;> omega
    obtain ⟨h1,h2⟩ := ih (step A e) (step B e) hle' hne'
    refine ⟨h1,?_⟩
    let C := run (step B e) (freeze (step A e) k)
    have hC : (step B e).g ≤ C.g := (run_grade _ _).1
    have hg : C.g-B.g = C.g-(step B e).g+par B e := by
      rw [grade] at hC ⊢
      omega
    change 2^(k+1)*_ ≤ 4^(C.g-B.g)*_
    rw [hg,pow_add 4,pow_succ,mul_right_comm (2^k : ℕ) 2]
    apply le_trans (Nat.mul_le_mul_right 2 h2)
    rw [mul_assoc,mul_assoc,mul_comm _ 2]
    exact Nat.mul_le_mul_left _ hcost

lemma freeze_band (A B : Arm) (k : ℕ) (hb : ok B)
    (hle : A.g ≤ B.g) (hne : A ≠ B) :
    let B' := run B (freeze A k)
    k + 2*B.g ≤ 2*B'.g + (off A B).natAbs ∧ B'.g ≤ B.g+k := by
  let B' := run B (freeze A k)
  let A' := run A (freeze A k)
  obtain ⟨hn,he⟩ := frozen_est A B k hle (off_ne hb hle hne)
  have hn' : 1 ≤ (off A' B').natAbs := Int.natAbs_pos.mpr hn
  have hbnd : 2^k ≤ 4^(B'.g-B.g)*(off A B).natAbs := by
    exact (Nat.le_mul_of_pos_right _ hn').trans he
  have hlt : 2^k < 2^(2*(B'.g-B.g)+(off A B).natAbs) := by
    rw [pow_add,pow_mul]
    exact hbnd.trans_lt (Nat.mul_lt_mul_of_pos_left Nat.lt_two_pow_self (by positivity))
  have hlt' : k < 2*(B'.g-B.g)+(off A B).natAbs := by
    by_contra! h
    exact (not_lt_of_ge (Nat.pow_le_pow_right (by decide) h)) hlt
  have h := run_grade B (freeze A k)
  rw [(frozen A k).2] at h
  change B.g ≤ B'.g ∧ B'.g ≤ B.g+k at h
  change k+2*B.g ≤ 2*B'.g+_ ∧ B'.g ≤ _
  omega

def delta (A B C : Arm) : ℤ := off A C - off A B

lemma delta_par (A B C : Arm) (e : Bool) :
    delta A B C % 2 = 0 ↔ par B e = par C e := by
  unfold delta
  have b := off_par A B e
  have c := off_par A C e
  have hb := par_le B e
  have hc := par_le C e
  omega

lemma delta_step {A B C : Arm} (e : Bool) (h₁ : A.g < B.g) (h₂ : B.g < C.g)
    (same : par B e = par C e) :
    2 * delta (step A e) (step B e) (step C e) =
    3^(par B e) * delta A B C -
    (3^((step C e).g-(step A e).g) - 3^((step B e).g-(step A e).g)) * (par A e : ℤ) := by
  have ha := par_le A e
  have hb := off_step (A:=A) (B:=B) e h₁.le (by rw [grade,grade]; omega)
  have hc := off_step (A:=A) (B:=C) e (by omega) (by rw [grade,grade]; omega)
  unfold delta
  rw [mul_sub,hc,hb,← same]
  ring

private lemma delta_break {A B C : Arm} (h₁ : A.g < B.g) (h₂ : B.g < C.g)
    (hd : delta A B C = 0) (e : Bool) (he : par A e = 1) :
    delta (step A e) (step B e) (step C e) ≠ 0 := by
  have same := (delta_par A B C e).mp (by rw [hd]; norm_num)
  have h := delta_step e h₁ h₂ same
  have ht : (step B e).g - (step A e).g < (step C e).g - (step A e).g := by
    rw [grade,grade,grade,he]
    omega
  have hlt := pow_lt_pow_right₀ (show (1:ℤ) < 3 by decide) ht
  rw [he,hd] at h
  norm_num at h
  omega

private lemma drop_divisor {u v : ℤ} {n p : ℕ} (hu : ¬ (2:ℤ)^(n+1) ∣ u)
    (h : 2*v = 3^p*u) : ¬ (2:ℤ)^n ∣ v := by
  intro hv
  have h2 : (2:ℤ)^(n+1) ∣ 3^p*u := by
    rw [← h,pow_succ']
    exact mul_dvd_mul_left _ hv
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_pow] at h2
  apply hu
  rw [← Int.natAbs_dvd_natAbs,Int.natAbs_pow]
  exact (((show Nat.Coprime 2 3 by decide).pow_left _).pow_right _).dvd_of_dvd_mul_left h2

/-- Lower the gap C−B by one and bound the grade spent on A. -/
def Drop (A B C : Arm) (q : ℕ) : Prop :=
  ∃ w : Word, (run A w).g ≤ A.g+q ∧
    (run B w).g + A.g ≥ B.g + (run A w).g ∧
    (run C w).g + B.g + 1 = (run B w).g + C.g

private lemma nonzero_drop (A B C : Arm) (h₁ : A.g < B.g) (h₂ : B.g < C.g)
    (hd : delta A B C ≠ 0) : Drop A B C 1 := by
  suffices hs : ∀ n : ℕ, ∀ A B C : Arm, A.g < B.g → B.g < C.g →
      ¬ (2:ℤ)^n ∣ delta A B C → Drop A B C 1 by
    apply hs (delta A B C).natAbs A B C h₁ h₂
    intro he
    rw [← Int.natAbs_dvd_natAbs,Int.natAbs_pow] at he
    have := Nat.le_of_dvd (Int.natAbs_pos.mpr hd) he
    exact (not_le_of_gt Nat.lt_two_pow_self) this
  intro n
  induction n with
  | zero =>
    intro A B C _ _ h
    simp at h
  | succ n ih =>
    intro A B C ha hb hn
    by_cases even : delta A B C % 2 = 0
    · obtain ⟨e,he⟩ := choose A 0 (by decide)
      have same := (delta_par A B C e).mp even
      have h := delta_step e ha hb same
      rw [he] at h
      norm_num at h
      have ha' : (step A e).g < (step B e).g := by rw [grade,grade]; omega
      have hb' : (step B e).g < (step C e).g := by rw [grade,grade]; omega
      obtain ⟨w,hw₁,hw₂,hw₃⟩ := ih _ _ _ ha' hb' (drop_divisor hn h)
      refine ⟨e::w,?_⟩
      simp only [run_cons]
      rw [grade] at hw₁
      rw [grade,grade] at hw₂ hw₃
      omega
    · obtain ⟨e,he⟩ := choose B 1 (by decide)
      have h := (delta_par A B C e).not.mp even
      have hA := par_le A e
      have hC := par_le C e
      refine ⟨[e],?_⟩
      simp only [run_cons,run_nil,grade]
      omega

private lemma direct_break (A B C : Arm) (ha : A.g < B.g) (hb : B.g < C.g)
    (hd : delta A B C = 0) (e : Bool) (he : par A e = 1)
    (hg : 0 < B.g + par B e - (A.g + 1)) :
    ∃ w : Word, (run A w).g ≤ A.g+2 ∧
      (run B w).g + A.g + 1 ≥ B.g + (run A w).g + par B e ∧
      (run C w).g + B.g + 1 = (run B w).g + C.g := by
  have same := (delta_par A B C e).mp (by rw [hd]; norm_num)
  have hd' := delta_break ha hb hd e he
  have ha' : (step A e).g < (step B e).g := by rw [grade,grade]; omega
  have hb' : (step B e).g < (step C e).g := by rw [grade,grade]; omega
  obtain ⟨w,hw₁,hw₂,hw₃⟩ := nonzero_drop _ _ _ ha' hb' hd'
  refine ⟨e::w,?_⟩
  simp only [run_cons]
  rw [grade] at hw₁
  rw [grade,grade] at hw₂ hw₃
  omega

theorem protected_drop (A B C : Arm) (ha : A.g < B.g) (hb : B.g < C.g) :
    Drop A B C 2 := by
  by_cases hd : delta A B C = 0
  · obtain ⟨e,he⟩ := choose A 1 (by decide)
    rcases par_cases B e with hB|hB
    · have he' := flip A e
      have hB' := flip B e
      have same := (delta_par A B C (!e)).mp (by rw [hd]; norm_num)
      have h := delta_step (!e) ha hb same
      have hA0 : par A (!e) = 0 := by omega
      rw [hd,hA0] at h
      norm_num at h
      have ha' : (step A (!e)).g < (step B (!e)).g := by rw [grade,grade]; omega
      have hb' : (step B (!e)).g < (step C (!e)).g := by rw [grade,grade]; omega
      obtain ⟨f,hf⟩ := choose (step A (!e)) 1 (by decide)
      obtain ⟨w,hw₁,hw₂,hw₃⟩ := direct_break _ _ _ ha' hb' (by omega) f hf
        (by rw [grade,grade]; omega)
      refine ⟨(!e)::w,?_⟩
      simp only [run_cons]
      rw [grade] at hw₁
      rw [grade,grade] at hw₂ hw₃
      omega
    · obtain ⟨w,hw₁,hw₂,hw₃⟩ := direct_break A B C ha hb hd e he (by omega)
      exact ⟨w,hw₁,by omega,hw₃⟩
  · obtain ⟨w,hw₁,hw₂,hw₃⟩ := nonzero_drop A B C ha hb hd
    exact ⟨w,by omega,hw₂,hw₃⟩

theorem protected_tie (A B C : Arm) (ha : A.g < B.g) (hb : B.g ≤ C.g) :
    ∃ w : Word, (run A w).g ≤ A.g+2*(C.g-B.g) ∧
      (run B w).g + A.g ≥ B.g + (run A w).g ∧
      (run C w).g = (run B w).g := by
  generalize ht : C.g-B.g = n
  induction n generalizing A B C with
  | zero => exact ⟨[],by simp; omega⟩
  | succ n ih =>
    obtain ⟨w,h1,h2,h3⟩ := protected_drop A B C ha (by omega)
    obtain ⟨u,h4,h5,h6⟩ := ih (run A w) (run B w) (run C w)
      (by omega) (by omega) (by omega)
    refine ⟨w++u,?_⟩
    simp only [run_append]
    omega

#print axioms freeze_band
#print axioms protected_tie

end Iso
