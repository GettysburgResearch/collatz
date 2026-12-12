import Window

/-!
# Steering a prescribed inverse clock and ternary residue

The arithmetic correction of SUPPLIED.md uses two final inverse gaps.
Their sum is prescribed and the terminal odd source can simultaneously
be put in any unit class modulo a power of three. The physical clock
and number of odd steps below use the actual iterates from Window.
-/

namespace SuppliedInverse
open OrdinaryWindow

theorem lift_unit (j : ℕ) :
    ∃ c : ℕ, c % 3 = 1 ∧ 2^(2*3^j) = 1 + 3^(j+1)*c := by
  induction j with
  | zero => exact ⟨1, rfl, rfl⟩
  | succ j ih =>
    obtain ⟨c,hc,h⟩ := ih
    refine ⟨c + 3*(3^j*c^2 + (3^j)^2*c^3), by simpa using hc, ?_⟩
    rw [show 2*3^(j+1) = (2*3^j)*3 by ring, pow_mul, h]
    ring

theorem unit_pow_two (e : ℕ) : 2^e % 3 ≠ 0 := by
  induction e with
  | zero => decide
  | succ e ih =>
    rw [pow_succ, Nat.mul_mod]
    omega

theorem move_trit {x y p t : ℕ} (h : x ≡ y [MOD p])
    (ht : x/p+t ≡ y/p [MOD 3]) : x+p*t ≡ y [MOD p*3] := by
  have hx : x%p + p*(x/p+t) = x+p*t := by
    rw [Nat.mul_add,← Nat.add_assoc,Nat.mod_add_div]
  rw [← hx]
  conv => rhs; rw [← Nat.mod_add_div y p]
  exact (show x%p ≡ y%p [MOD p*3] from by rw [show x%p = y%p from h]).add (ht.mul_left' p)

/-- Every ternary unit is represented by a positive power of two within
the length of one complete period. -/
theorem generate {n : ℕ} (hn : n%3 ≠ 0) (j : ℕ) :
    ∃ f : ℕ, 0 < f ∧ f ≤ 2*3^j ∧ 2^f ≡ n [MOD 3^(j+1)] := by
  induction j with
  | zero =>
    by_cases h : n%3 = 1
    · exact ⟨2, by decide, by decide, show 4%3 = n%3 by omega⟩
    · exact ⟨1, by decide, by decide, show 2%3 = n%3 by omega⟩
  | succ j ih =>
    obtain ⟨f,hf,hb,h⟩ := ih
    obtain ⟨c,hc,hu⟩ := lift_unit j
    let p := 3^(j+1)
    let d := 2^f * c
    let D := 2^f * c * (2+p*c)
    have hp : p%3 = 0 := by simp [p,pow_succ]
    have hd : d%3 ≠ 0 := by
      simpa [d,Nat.mul_mod,hc] using unit_pow_two f
    have hD : D%3 = (2*d)%3 := by
      change (d * (2+p*c))%3 = (2*d)%3
      rw [Nat.mul_comm 2, Nat.mul_mod d, Nat.add_mod, Nat.mul_mod p, hp]
      simp [Nat.mul_mod]
    have hcase : (2^f/p + 0 ≡ n/p [MOD 3]) ∨
        (2^f/p+d ≡ n/p [MOD 3]) ∨ (2^f/p+D ≡ n/p [MOD 3]) := by
      unfold Nat.ModEq
      rw [Nat.add_mod, Nat.add_mod (_/p) d, Nat.add_mod (_/p) D, hD, Nat.mul_mod 2 d]
      have h3 : ∀ a b t : Fin 3, t.val ≠ 0 →
          (a.val+0)%3 = b.val ∨ (a.val+t.val)%3 = b.val ∨
          (a.val+(2*t.val)%3)%3 = b.val := by decide
      exact h3 ⟨_,Nat.mod_lt (2^f/p) (by decide : 0 < 3)⟩
        ⟨_,Nat.mod_lt (n/p) (by decide : 0 < 3)⟩
        ⟨_,Nat.mod_lt d (by decide : 0 < 3)⟩ hd
    rw [pow_succ 3 (j+1)]
    rcases hcase with h0 | h1 | h2
    · exact ⟨f,hf,by rw [pow_succ]; omega,by simpa using move_trit h h0⟩
    · refine ⟨f + 2*3^j, by omega, by rw [pow_succ]; omega, ?_⟩
      rw [pow_add (2:ℕ),hu,show 2^f*(1+3^(j+1)*c) = 2^f+p*d by unfold p d; ring]
      exact move_trit h h1
    · refine ⟨f + (2*3^j)*2, by omega, by rw [pow_succ]; omega, ?_⟩
      rw [pow_add (2:ℕ), pow_mul (2:ℕ), hu,
        show 2^f*(1+3^(j+1)*c)^2 = 2^f+p*D by unfold p D; ring]
      exact move_trit h h2


/-- Choose the last gap to give any prescribed final congruence
in the cleared two-edge identity. -/
theorem cleared {y : ℕ} (hy : y%3 ≠ 0) (L k r : ℕ) :
    ∃ f : ℕ, 0 < f ∧ f ≤ 2*3^(k+1) ∧
      2^f + 3 + 9*r ≡ 2^L*y [MOD 9*3^k] := by
  let A := 2^L*y
  let m := 9*3^k
  let n := A + m*(r+1) - (3+9*r)
  have hm : 9 ≤ m := Nat.le_mul_of_pos_right _ (by positivity)
  have he : n + (3+9*r) = A + m*(r+1) := by
    unfold n
    apply Nat.sub_add_cancel
    have := Nat.mul_le_mul_right (r+1) hm
    omega
  have hA : A%3 ≠ 0 := by
    unfold A
    have hp := unit_pow_two L
    rw [Nat.mul_mod]
    have hd : ∀ a b : Fin 3, a.val ≠ 0 → b.val ≠ 0 →
        (a.val*b.val)%3 ≠ 0 := by decide
    exact hd ⟨_,Nat.mod_lt (2^L) (by decide : 0 < 3)⟩
      ⟨_,Nat.mod_lt y (by decide : 0 < 3)⟩ hp hy
  have hn : n%3 ≠ 0 := by
    rw [show m*(r+1) = 9*(3^k*(r+1)) by unfold m; ring] at he
    omega
  obtain ⟨f,hf,hb,h⟩ := generate hn (k+1)
  refine ⟨f,hf,hb,?_⟩
  rw [show (3:ℕ)^(k+1+1)=9*3^k by ring] at h
  rw [Nat.add_assoc]
  apply (h.add_right (3+9*r)).trans
  rw [he]
  exact Nat.add_modulus_mul_modEq_iff.mpr Nat.ModEq.rfl

theorem double_edge {y L k : ℕ} (hy : y%3 ≠ 0)
    (hL : 2*3^(k+1) < L) (r : ℕ) :
    ∃ e f x z : ℕ, 0 < e ∧ 0 < f ∧ e+f = L ∧ f ≤ 2*3^(k+1) ∧
      3*x+1 = 2^e*y ∧ 3*z+1 = 2^f*x ∧ z ≡ r [MOD 3^k] := by
  obtain ⟨f,hf,hb,h⟩ := cleared hy L k r
  let e := L-f
  have hef : e+f = L := Nat.sub_add_cancel (by omega)
  have he : 0 < e := by unfold e; omega
  have hA : 2^f+3 ≤ 2^L*y := by
    have hp : 2^L ≤ 2^L*y := Nat.le_mul_of_pos_right _ (by omega)
    have hb' : 0 < 3^k := by positivity
    have h3 : 3 ≤ L := by rw [pow_succ] at hL; omega
    have h8 : (2:ℕ)^3 ≤ 2^L := Nat.pow_le_pow_right (by decide) h3
    have hh : (2:ℕ)^(f+1) ≤ 2^L := Nat.pow_le_pow_right (by decide) (by omega)
    rw [pow_succ] at hh
    omega
  have ha : 2^f+3 ≡ 2^L*y [MOD 9] :=
    Nat.add_modulus_mul_modEq_iff.mp (h.of_mul_right _)
  obtain ⟨z,hz⟩ := (Nat.modEq_iff_exists_eq_add hA).mp ha
  have hzr : z ≡ r [MOD 3^k] := by
    rw [hz] at h
    exact Nat.ModEq.mul_left_cancel' (by decide : (9:ℕ) ≠ 0)
      (h.symm.add_left_cancel' (2^f+3))
  have h1 : 1 ≡ 2^e*y [MOD 3] := by
    have h3 : 2^f+3 ≡ 2^L*y [MOD 3] := ha.of_mul_right 3
    rw [← hef, Nat.add_comm e f, pow_add, Nat.mul_assoc] at h3
    apply Nat.ModEq.cancel_left_of_coprime
      ((show Nat.Coprime 3 2 by decide).pow_right f)
    rw [Nat.mul_one]
    exact Nat.add_modulus_modEq_iff.mp h3
  obtain ⟨x,hx⟩ := (Nat.modEq_iff_exists_eq_add
    (by exact Nat.mul_pos (by positivity : 0 < 2^e) (by omega : 0 < y))).mp h1
  refine ⟨e,f,x,z,he,hf,hef,hb,by omega,?_,hzr⟩
  have h2 : 2^f*(1+3*x) = 2^f+3+9*z := by
    rw [← hx, ← Nat.mul_assoc, ← pow_add, Nat.add_comm f e, hef, hz]
  rw [Nat.mul_add,Nat.mul_one, Nat.mul_left_comm] at h2
  omega


theorem even_run (j y : ℕ) :
    run j (2^j*y) = y ∧ grade j (2^j*y) = 0 ∧
      ∀ i < j, y < run i (2^j*y) ∨ y = 0 := by
  induction j with
  | zero => simp [run,grade]
  | succ j ih =>
    have hs : step (2^(j+1)*y) = 2^j*y := by
      rw [pow_succ',Nat.mul_assoc]
      simp [step]
    rw [run, grade, hs]
    refine ⟨ih.1, by rw [ih.2.1,pow_succ',Nat.mul_assoc]; simp,?_⟩
    intro i hi
    cases i with
    | zero =>
      rw [run,pow_succ',Nat.mul_assoc]
      have := Nat.le_mul_of_pos_left y (by positivity : 0 < 2^j)
      omega
    | succ i =>
      rw [run,hs]
      exact ih.2.2 _ (by omega)

theorem edge_run {x y e : ℕ} (he : 0 < e) (hx : 3*x+1 = 2^e*y) :
    x%2 = 1 ∧ run e x = y ∧ grade e x = 1 ∧
      ∀ i < e, 0 < i → y < run i x := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero he.ne'
  rw [pow_succ',Nat.mul_assoc] at hx
  have ho : x%2 = 1 := by omega
  have hs : step x = 2^j*y := by simp [step,ho]; omega
  have hr := even_run j y
  have hy : y ≠ 0 := by rintro rfl; simp at hx
  rw [run,grade,hs]
  refine ⟨ho,hr.1,by omega,?_⟩
  rintro (_|i) hi hi'
  · omega
  · rw [run,hs]
    exact (hr.2.2 i (by omega)).resolve_right hy

/-- Spend an exact large total with two odd steps, landing on an actual
positive odd unit in the prescribed class. Every earlier physical state
on the way back is strictly above the target. -/
theorem steer {y L k r : ℕ} (hy : y%3 ≠ 0) (hk : 0 < k)
    (hr : r%3 ≠ 0) (hL : 2*3^(k+1)+3 ≤ L) :
    ∃ z : ℕ, z%2 = 1 ∧ z%3 ≠ 0 ∧ z ≡ r [MOD 3^k] ∧
      run L z = y ∧ grade L z = 2 ∧ ∀ i < L, y < run i z := by
  obtain ⟨e,g,x,z,he,hg,heg,hgb,hx,hz,hzr⟩ :=
    double_edge hy (by omega : 2*3^(k+1) < L) r
  have hz3 : z%3 ≠ 0 := by
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
    rw [pow_succ'] at hzr
    exact ne_of_eq_of_ne (show z%3 = r%3 from hzr.of_mul_right _) hr
  obtain ⟨_,hxr,hxg,hxp⟩ := edge_run he hx
  obtain ⟨hzo,hzr',hzg,hzp⟩ := edge_run hg hz
  have hy' : 0 < y := by omega
  have h8 : (2:ℕ)^3 ≤ 2^e := Nat.pow_le_pow_right (by decide) (by omega)
  have h2 : (2:ℕ)^1 ≤ 2^g := Nat.pow_le_pow_right (by decide) hg
  have hx8 := Nat.mul_le_mul_right y h8
  have hz2 := Nat.mul_le_mul_right x h2
  have hxy : y < x := by omega
  have hzy : y < z := by omega
  rw [Nat.add_comm] at heg
  refine ⟨z,hzo,hz3,hzr,?_,?_,?_⟩
  · rw [← heg, run_add, hzr', hxr]
  · rw [← heg, grade_add, hzr', hzg, hxg]
  intro i hi
  rcases lt_or_ge i g with hlt | hge
  · by_cases h0 : i = 0
    · simpa [h0,run] using hzy
    · exact hxy.trans (hzp i hlt (by omega))
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hge
  rw [run_add,hzr']
  by_cases h0 : j = 0
  · simpa [h0,run] using hxy
  · exact hxp j (by omega) (by omega)

#print axioms generate
#print axioms double_edge
#print axioms steer

end SuppliedInverse
