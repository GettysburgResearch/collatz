import Std

/-!
The integer arithmetic for an interior binary window.
The circle argument, logarithmic estimates and timing conclusion
are written in Pointwise63Window.md.
-/

namespace Pointwise63Window

/-- The numerator dynamics on rationals of fixed odd denominator D. -/
def step (D : Nat) (r : Int) : Int :=
  if r%2=0 then r/2 else (3*r + D)/2

def run (D : Nat) (r : Int) : Nat → Int
  | 0 => r
  | t+1 => run D (step D r) t

def odds (D : Nat) (r : Int) : Nat → Nat
  | 0 => 0
  | t+1 => odds D (step D r) t + (if r%2=0 then 0 else 1)

def carry (D : Nat) (r : Int) : Nat → Nat
  | 0 => 0
  | t+1 => 2 * carry D (step D r) t +
      (if r%2=0 then 0 else 3^odds D (step D r) t)

theorem step_even {D : Nat} {r : Int} (h : r%2=0) : 2*step D r = r := by
  unfold step
  rw [ite_eq_left h]
  omega

theorem step_odd {D : Nat} {r : Int} (hd : D%2=1) (h : r%2≠0) :
    2*step D r = 3*r+D := by
  unfold step
  rw [ite_eq_right h]
  omega

theorem affine {D : Nat} (hd : D%2=1) (r : Int) (t : Nat) :
    2^t * run D r t = 3^odds D r t * r + (D : Int) * (carry D r t : Int) := by
  induction t generalizing r with
  | zero => simp [run, odds, carry]
  | succ t ih =>
    rw [run, odds, carry, Int.pow_succ, Int.mul_comm _ 2, Int.mul_assoc, ih,
      Int.mul_add, Int.natCast_add, Int.natCast_mul, Int.mul_add]
    by_cases e : r%2=0
    · rw [ite_eq_left e,ite_eq_left e,Nat.add_zero]
      simp only [Int.natCast_zero,show ((2:Nat):Int)=2 by decide,Int.mul_zero,Int.add_zero]
      rw [Int.mul_left_comm 2 _ (step D r), step_even e]
      ac_rfl
    · rw [ite_eq_right e,ite_eq_right e, Int.pow_succ]
      simp only [Int.natCast_pow,show ((2:Nat):Int)=2 by decide,show ((3:Nat):Int)=3 by decide]
      rw [Int.mul_left_comm 2 _ (step D r),step_odd hd e,Int.mul_add]
      ac_rfl

theorem carry_zero {D : Nat} {r : Int} {t : Nat} (h : odds D r t=0) :
    carry D r t=0 := by
  induction t generalizing r with
  | zero => rfl
  | succ t ih =>
    rw [odds] at h
    rw [carry]
    split at h <;> rename_i e
    · rw [ite_eq_left e,ih (by omega)]
    · omega

theorem carry_unit {D : Nat} {r : Int} {t : Nat} (h : 0 < odds D r t) :
    Nat.Coprime 3 (carry D r t) := by
  induction t generalizing r with
  | zero => simp [odds] at h
  | succ t ih =>
    rw [odds] at h
    rw [carry]
    have h32 : Nat.Coprime 3 2 := by decide
    by_cases e : r%2=0
    · rw [ite_eq_left e,Nat.add_zero] at h ⊢
      exact h32.mul_right (ih h)
    · rw [ite_eq_right e]
      by_cases zero : odds D (step D r) t=0
      · rw [carry_zero zero,zero]
        decide
      · obtain ⟨q,hq⟩ := Nat.exists_eq_succ_of_ne_zero zero
        have hc := (h32.mul_right (ih (r:=step D r) (by omega))).gcd_eq_one
        rw [hq,Nat.pow_succ,Nat.coprime_iff_gcd_eq_one,Nat.gcd_rec]
        rw [Nat.gcd_rec] at hc
        rw [show (2*carry D (step D r) t + 3^q*3)%3 =
            (2*carry D (step D r) t)%3 by omega]
        exact hc

/-- A zero endpoint after q odd steps forces 3^q to divide D. -/
theorem zero_requires {D : Nat} (hd : D%2=1) {r : Int} {t : Nat}
    (hz : run D r t = 0) : 3^odds D r t ∣ D := by
  by_cases h : odds D r t=0
  · rw [h,Nat.pow_zero]; exact Nat.one_dvd _
  have he := affine hd r t
  rw [hz, Int.mul_zero] at he
  have hv : (3:Int)^odds D r t ∣ (D:Int) * (carry D r t : Int) :=
    ⟨-r, by rw [Int.mul_neg]; omega⟩
  have hc := (carry_unit (Nat.pos_of_ne_zero h)).pow_left (odds D r t)
  apply hc.dvd_of_dvd_mul_right
  apply Int.ofNat_dvd.mp
  simpa only [Int.natCast_mul,Int.natCast_pow,show ((2:Nat):Int)=2 by decide,show ((3:Nat):Int)=3 by decide] using hv


theorem step_scale {D : Nat} (hd : D%2=1) (x : Int) :
    step D ((D : Int)*x) = (D : Int) * step 1 x := by
  have hmod : (D:Int)%2=1 := by omega
  have hm : ((D:Int)*x)%2=x%2 := by
    rw [Int.mul_emod,hmod,Int.one_mul]
    omega
  by_cases e : x%2=0
  · have a := step_even (D:=D) (hm.trans e)
    have b := step_even (D:=1) e
    have h : 2*((D:Int)*step 1 x) = (D:Int)*x := by
      rw [Int.mul_left_comm 2,b]
    omega
  · have a := step_odd (r:=(D:Int)*x) hd (by omega)
    have b := step_odd (D:=1) (by decide) e
    have h : 2*((D:Int)*step 1 x) = 3*((D:Int)*x)+D := by
      rw [Int.mul_left_comm 2, b, Int.mul_add]
      simp
      ac_rfl
    omega

theorem run_scale {D : Nat} (hd : D%2=1) (x : Int) (t : Nat) :
    run D ((D:Int)*x) t = (D:Int)*run 1 x t ∧
    odds D ((D:Int)*x) t = odds 1 x t := by
  induction t generalizing x with
  | zero => simp [run, odds]
  | succ t ih =>
    have hm : ((D:Int)*x)%2=x%2 := by
      rw [Int.mul_emod,show (D:Int)%2=1 by omega,Int.one_mul]
      omega
    rw [run,run,odds,odds,step_scale hd,hm,(ih (step 1 x)).1,(ih (step 1 x)).2]
    simp

theorem run_add (D : Nat) (r : Int) (s t : Nat) :
    run D r (s+t) = run D (run D r s) t := by
  induction s generalizing r with
  | zero => simp [run]
  | succ s ih => rw [Nat.succ_add,run,run,ih]

theorem run_zero (D t : Nat) : run D 0 t = 0 := by
  induction t with
  | zero => rfl
  | succ t ih => rw [run,show step D 0 = 0 by simp [step],ih]

/-- Adding an exact multiple of 2^t preserves the first t parities and
carries the multiplier to the final state with a factor of 3 per odd step. -/
theorem lift {D : Nat} (hd : D%2=1) (r b : Int) (t : Nat) :
    run D (r+2^t*b) t = run D r t + 3^odds D r t*b ∧
    odds D (r+2^t*b) t = odds D r t := by
  induction t generalizing r b with
  | zero => simp [run, odds]
  | succ t ih =>
    have h : (2:Int)^(t+1)*b = 2*(2^t*b) := by rw [Int.pow_succ]; ac_rfl
    rw [run,run,odds,odds]
    by_cases e : r%2=0
    · have e' : (r+2^(t+1)*b)%2=0 := by rw [h]; omega
      have f : step D (r+2^(t+1)*b) = step D r + 2^t*b := by
        have a := step_even (D:=D) e'
        have c := step_even (D:=D) e
        omega
      rw [f,ite_eq_left e',ite_eq_left e,Nat.add_zero,Nat.add_zero]
      exact ih (step D r) b
    · have e' : (r+2^(t+1)*b)%2≠0 := by rw [h]; omega
      have f : step D (r+2^(t+1)*b) = step D r + 2^t*(3*b) := by
        have a := step_odd hd e'
        have c := step_odd hd e
        rw [Int.mul_left_comm ((2:Int)^t) 3]
        omega
      rw [f,ite_eq_right e',ite_eq_right e,Int.pow_succ,Int.mul_assoc _ 3 b,
          (ih (step D r) (3*b)).1,(ih (step D r) (3*b)).2]
      simp

theorem step_bound {D : Nat} (hd : D%2=1) {r : Int} (nz : r≠0) :
    2*(step D r).natAbs ≤
    (3+D)^(if r%2=0 then (0:Nat) else 1)*r.natAbs := by
  by_cases e : r%2=0
  · rw [ite_eq_left e,Nat.pow_zero,Nat.one_mul]
    have h := congrArg Int.natAbs (step_even (D:=D) e)
    rw [Int.natAbs_mul,show (2:Int).natAbs=2 by decide] at h
    omega
  · rw [ite_eq_right e,Nat.pow_one,Nat.add_mul]
    have h := congrArg Int.natAbs (step_odd hd e)
    rw [Int.natAbs_mul,show (2:Int).natAbs=2 by decide] at h
    have b := Int.natAbs_add_le (3*r) D
    rw [Int.natAbs_mul,Int.natAbs_natCast,show (3:Int).natAbs=3 by decide] at b
    have c := Nat.mul_le_mul_left D (Int.natAbs_pos.mpr nz)
    omega

theorem run_bound {D : Nat} (hd : D%2=1) {r : Int} {s : Nat}
    (nz : run D r s≠0) :
    2^s*(run D r s).natAbs ≤ (3+D)^odds D r s * r.natAbs := by
  induction s generalizing r with
  | zero => simp [run,odds]
  | succ s ih =>
    have hp : r≠0 := fun hh => nz (hh ▸ run_zero D (s+1))
    rw [run] at nz
    rw [run,odds,Nat.pow_succ,Nat.pow_add]
    calc
      _ = 2*(2^s*(run D (step D r) s).natAbs) := by ac_rfl
      _ ≤ 2*((3+D)^odds D (step D r) s*(step D r).natAbs) :=
        Nat.mul_le_mul_left _ (ih nz)
      _ = (3+D)^odds D (step D r) s*(2*(step D r).natAbs) := by ac_rfl
      _ ≤ (3+D)^odds D (step D r) s*(_*r.natAbs) :=
        Nat.mul_le_mul_left _ (step_bound hd hp)
      _ = _ := by ac_rfl

/-- A regular start has more odd departures than a finite signed
D-denominator trajectory to zero could have. -/
theorem signed_window {D : Nat} (hd : D%2=1) {x r b : Int} {v : Nat}
    (eq : (D:Int)*x = r+2^v*b) (reg : ¬ 3^odds 1 x v ∣ D)
    {s : Nat} (le : s ≤ v) :
    run D r s ≠ 0 ∧ odds D r s = odds 1 x s ∧
    (D:Int)*run 1 x s = run D r s + 3^odds 1 x s * (2^(v-s)*b) ∧
    2^s ≤ (3+D)^odds 1 x s * r.natAbs := by
  have full := (run_scale hd x v).2
  rw [eq,(lift hd r b v).2] at full
  have nz : run D r v ≠ 0 := by
    intro h
    rw [← full] at reg
    exact reg (zero_requires hd h)
  have hs : run D r s ≠ 0 := by
    intro h
    apply nz
    rw [← Nat.add_sub_of_le le,run_add,h,run_zero]
  have sub : (D:Int)*x = r + 2^s*(2^(v-s)*b) := by
    rw [eq,← Int.mul_assoc,← Int.pow_add,Nat.add_sub_of_le le]
  have p := run_scale hd x s
  rw [sub,(lift hd r (2^(v-s)*b) s).1,(lift hd r (2^(v-s)*b) s).2] at p
  refine ⟨hs,p.2,?_,?_⟩
  · rw [← p.2]; exact p.1.symm
  · rw [← p.2]
    have h := Nat.mul_le_mul_left (2^s) (Int.natAbs_pos.mpr hs)
    rw [Nat.mul_one] at h
    exact Nat.le_trans h (run_bound hd hs)

/-- The new high multiple either agrees with the transported one or the
two low remainders together must cover an entire power of two. -/
theorem switch_bound {a b r r' : Int} {i j : Nat}
    (eq : r+2^i*a = r'+2^j*b) (h : 2^i*a ≠ 2^j*b) :
    2^min i j ≤ r.natAbs+r'.natAbs := by
  have hd (k l : Nat) (e : k≤l) (z : Int) : (2:Int)^k ∣ 2^l*z := by
    refine ⟨2^(l-k)*z,?_⟩
    rw [← Int.mul_assoc,← Int.pow_add,Nat.add_sub_of_le e]
  have f : (2:Int)^min i j ∣ r'-r := by
    rw [show r'-r = 2^i*a-2^j*b by omega]
    exact Int.dvd_sub (hd _ _ (Nat.min_le_left _ _) a) (hd _ _ (Nat.min_le_right _ _) b)
  have g := Int.natAbs_dvd_natAbs.mpr f
  rw [Int.natAbs_pow,show (2:Int).natAbs=2 by decide] at g
  have pos : 0 < (r'-r).natAbs := Int.natAbs_pos.mpr (by omega)
  have h₁ := Nat.le_of_dvd pos g
  have h₂ := Int.natAbs_sub_le r' r
  omega

end Pointwise63Window

#print axioms Pointwise63Window.zero_requires
#print axioms Pointwise63Window.lift
#print axioms Pointwise63Window.signed_window
#print axioms Pointwise63Window.switch_bound
