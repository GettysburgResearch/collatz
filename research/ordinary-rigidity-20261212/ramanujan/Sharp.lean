import Window

/-!
# Finite negative-residue obstruction and a restart certificate

Arithmetic core of SHARP.md, using the actual shortcut iterates of Window.
All scale comparisons are integer inequalities with denominators cleared.
Neither a logarithmic approximation nor a probability estimate is assumed.
-/

namespace RoughObstruction
open OrdinaryWindow

theorem affine_step (x : ℕ) : 2 * step x = 3^(x%2) * x + x%2 := by
  have h : x%2 = 0 ∨ x%2 = 1 := by omega
  rcases h with h | h <;> simp [step,h] <;> omega

theorem lower (j x : ℕ) : 3^(grade j x) * x ≤ 2^j * run j x := by
  induction j generalizing x with
  | zero => simp [grade,run]
  | succ j ih =>
    rw [grade,run,pow_add,pow_succ]
    calc
      _ = 3^(grade j (step x)) * (3^(x%2)*x) := by ring
      _ ≤ 3^(grade j (step x)) * (2*step x) :=
        Nat.mul_le_mul_left _ (by have := affine_step x; omega)
      _ = 2 * (3^(grade j (step x)) * step x) := by ring
      _ ≤ 2 * (2^j * run j (step x)) := Nat.mul_le_mul_left 2 (ih _)
      _ = _ := by ring

/-- Applying the shortcut map to the integral difference would keep it
negative. This proof works on the original positive iterates throughout. -/
theorem below {h x y : ℕ} (hx : x < 2^h*y) :
    run h x < 3^(grade h x)*y := by
  induction h generalizing x y with
  | zero => simpa [run,grade] using hx
  | succ h ih =>
    rw [pow_succ',mul_assoc] at hx
    rw [run,grade,pow_add,mul_assoc]
    apply ih
    rw [show 2^h*(3^(x%2)*y) = 3^(x%2)*(2^h*y) by ring]
    have he : x%2 = 0 ∨ x%2 = 1 := by omega
    rcases he with he | he <;> simp [step,he] <;> omega

theorem resonance {a D k H : ℕ} (ha : a*3^k+1=2^H*D) (v g : ℕ) (hg : k ≤ g) :
    2^H*(D*3^(g-k)*v) = 3^g*(a*v)+3^(g-k)*v := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hg
  rw [Nat.add_sub_cancel_left,pow_add]
  calc
    _ = (2^H*D)*3^d*v := by ring
    _ = _ := by rw [← ha]; ring

/-- A small affine remainder at date s forces the integral difference
at the later date s+h to have a strict sign and quantitative size. -/
theorem negative_residue {a D k s h v : ℕ}
    (ha : a*3^k+1=2^(s+h)*D)
    (hg : k ≤ grade s (a*v))
    (he : 2^s*run s (a*v) < 3^(grade s (a*v))*(a*v)+v) :
    ∃ b : ℕ, 0 < b ∧ run (s+h) (a*v) + b = D*3^(grade (s+h) (a*v)-k)*v ∧
      2^(s+h)*b ≤ 3^(grade (s+h) (a*v)-k)*v := by
  have h1 : run s (a*v) < 2^h * (D*3^(grade s (a*v)-k)*v) := by
    apply Nat.lt_of_mul_lt_mul_left (a := 2^s)
    rw [← mul_assoc,← pow_add,resonance ha v _ hg]
    have hpow : 0 < 3^(grade s (a*v)-k) := by positivity
    exact he.trans_le (Nat.add_le_add_left (Nat.le_mul_of_pos_left v hpow) _)
  have h2 : run (s+h) (a*v) < D*3^(grade (s+h) (a*v)-k)*v := by
    rw [run_add,grade_add,show grade s (a*v) + grade h (run s (a*v)) - k = grade s (a*v) - k + grade h (run s (a*v)) by omega,pow_add]
    convert below h1 using 1
    ring
  obtain ⟨b,hb⟩ := Nat.exists_eq_add_of_le h2.le
  refine ⟨b,by omega,hb.symm,?_⟩
  have hg' : k ≤ grade (s+h) (a*v) := by rw [grade_add]; omega
  have r := resonance ha v _ hg'
  rw [hb,mul_add] at r
  have lo := lower (s+h) (a*v)
  omega

/-- The multiplier on each suffix ending at this date is at most one. -/
def Record (j y : ℕ) : Prop :=
  ∀ i ≤ j, 3^(grade (j-i) (run i y)) ≤ 2^(j-i)

theorem record_upper {j y : ℕ} (r : Record j y) :
    2 * (2^j*run j y) ≤ 2 * (3^(grade j y)*y) + j * 2^j := by
  induction j generalizing y with
  | zero => simp [run,grade]
  | succ j ih =>
    have tail : Record j (step y) := by
      intro i hi
      simpa [run] using r (i+1) (by omega)
    have p : 3^(grade j (step y)) ≤ 2^j := by simpa [run] using tail 0 (by omega)
    have p' : 3^(grade j (step y)) * (y%2) ≤ 2^j := by
      have h : y%2=0 ∨ y%2=1 := by omega
      rcases h with h | h <;> simp [h,p]
    rw [run,grade,pow_add (3:ℕ),pow_succ]
    calc
      _ = 2 * (2 * (2^j*run j (step y))) := by ring
      _ ≤ 2 * (2 * (3^(grade j (step y))*step y) + j*2^j) :=
          Nat.mul_le_mul_left _ (ih tail)
      _ = 2 * (3^(grade j (step y))*(2*step y)) + j*(2^j*2) := by ring
      _ ≤ _ := by rw [affine_step]; nlinarith

theorem crossing_record {j y b : ℕ}
    (hj : 3^(grade j y)*b ≤ 2^j)
    (before : ∀ i < j, 2^i < 3^(grade i y)*b) : Record j y := by
  intro i hi
  rcases Nat.eq_or_lt_of_le hi with rfl | lt
  · simp [grade]
  have decomp : grade j y = grade i y + grade (j-i) (run i y) := by
    conv => lhs; rw [← Nat.add_sub_of_le hi,grade_add]
  have m := Nat.mul_le_mul_left (3^(grade (j-i) (run i y))) (before i lt).le
  rw [decomp,pow_add] at hj
  apply Nat.le_of_mul_le_mul_right _ (by positivity : 0 < 2^i)
  rw [← pow_add,Nat.sub_add_cancel hi]
  exact m.trans (by convert hj using 1; ring)

theorem crossing_size {j y b : ℕ} (hb : 0 < b)
    (before : ∀ i < j, 2^i < 3^(grade i y)*b) :
    2^j ≤ 2*(3^(grade j y)*b) := by
  cases j with
  | zero => simp [grade]; omega
  | succ j =>
    have cmp := before j (by omega)
    rw [pow_succ',grade_add,pow_add]
    have p : 0 < 3^(grade 1 (run j y)) := by positivity
    apply Nat.mul_le_mul_left
    exact cmp.le.trans (Nat.mul_le_mul_right _ (Nat.le_mul_of_pos_right _ p))

/-- At a first crossing of the exact shift b the transported shift is
at most one, and every positive affine injection has weight at most 1/2. -/
theorem crossing_bounds {j y b Z : ℕ} (hz : y+b=Z)
    (hj : 3^(grade j y)*b ≤ 2^j)
    (before : ∀ i < j, 2^i < 3^(grade i y)*b) :
    3^(grade j y)*Z ≤ 2^j*(run j y+1) ∧
    2*(2^j*run j y) ≤ 2*(3^(grade j y)*Z)+j*2^j := by
  subst Z
  have lo := lower j y
  have up := record_upper (crossing_record hj before)
  rw [mul_add,mul_add (2^j),mul_one]
  omega

/-- A finite obstruction has one of two outcomes. The first already
forces a large total grade through the prescribed deadline. The second
gives an earlier large grade with small absolute shift on a new row
whose spacing is a pure power of three times D. -/
theorem restart {a D k s h v : ℕ}
    (ha : a*3^k+1=2^(s+h)*D)
    (hg : k ≤ grade s (a*v))
    (he : 2^s*run s (a*v) < 3^(grade s (a*v))*(a*v)+v) (U : ℕ) :
    2^(s+h+U) ≤ 3^(grade (s+h+U) (a*v)-k)*v ∨
    ∃ j ≤ U,
      2^(s+h+j) ≤ 2*(3^(grade (s+h+j) (a*v)-k)*v) ∧
      D*3^(grade (s+h+j) (a*v)-k)*v ≤ 2^j*(run (s+h+j) (a*v)+1) ∧
      2*(2^j*run (s+h+j) (a*v)) ≤
          2*(D*3^(grade (s+h+j) (a*v)-k)*v)+j*2^j := by
  obtain ⟨b,hb,hshift,hsize⟩ := negative_residue ha hg he
  let y := run (s+h) (a*v)
  have decomp (j : ℕ) : 3^(grade (s+h+j) (a*v)-k) =
      3^(grade (s+h) (a*v)-k) * 3^(grade j y) := by
    have hk : k ≤ grade (s+h) (a*v) := by rw [grade_add]; omega
    rw [grade_add,← pow_add]
    unfold y
    congr 1
    omega
  have scale (j : ℕ) : 2^(s+h)*(3^(grade j y)*b) ≤ 3^(grade (s+h+j) (a*v)-k)*v := by
    rw [decomp]
    convert Nat.mul_le_mul_left (3^(grade j y)) hsize using 1 <;> ring
  let P (i : ℕ) := 3^(grade i y)*b ≤ 2^i
  by_cases hc : ∃ i ≤ U, P i
  · right
    let j := Nat.find hc
    have hj : j ≤ U ∧ P j := Nat.find_spec hc
    have before : ∀ i < j, 2^i < 3^(grade i y)*b := by
      intro i hi
      exact lt_of_not_ge (fun hp => Nat.find_min hc hi ⟨hi.le.trans hj.1,hp⟩)
    have ub := crossing_size hb before
    obtain ⟨lo,up⟩ := crossing_bounds hshift hj.2 before
    have coeff : 3^(grade j y)*(D*3^(grade (s+h) (a*v)-k)*v) =
        D*3^(grade (s+h+j) (a*v)-k)*v := by rw [decomp]; ring
    change 3^(grade j y)*_ ≤ 2^j*(run j y + 1) at lo
    change 2*(2^j*run j y) ≤ 2*(3^(grade j y)*_)+j*2^j at up
    rw [coeff] at lo up
    refine ⟨j,hj.1,?_,?_⟩
    · rw [pow_add (2:ℕ) (s+h) j]
      exact (Nat.mul_le_mul_left _ ub).trans (by
        convert Nat.mul_le_mul_left 2 (scale j) using 1; ring)
    · rw [run_add (s+h)]
      exact ⟨lo,up⟩
  · left
    have hs : 2^U < 3^(grade U y)*b := lt_of_not_ge (fun hp => hc ⟨U,le_rfl,hp⟩)
    rw [pow_add (2:ℕ) (s+h)]
    exact (Nat.mul_le_mul_left _ hs.le).trans (scale U)

#print axioms restart
end RoughObstruction
