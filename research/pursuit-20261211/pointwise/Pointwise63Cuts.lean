import Std

/-!
Physical cuts of width one. The compactness and recurrence arguments in
Pointwise63Cuts.md are written proofs. This standalone file verifies the
sharp two-phase test on the positive integers and the clock and odd-count
transport at a tripled cut.
-/

namespace Pointwise63Cuts

def T (x : Nat) : Nat := if x % 2 = 0 then x / 2 else (3*x+1)/2

def orbit (x : Nat) : Nat → Nat
  | 0 => x
  | t+1 => T (orbit x t)

def grade (x : Nat) : Nat → Nat
  | 0 => 0
  | t+1 => grade x t + (orbit x t % 2)

theorem grade_le (x t : Nat) : grade x t ≤ t := by
  induction t with
  | zero => exact Nat.le_refl _
  | succ t ih => rw [grade]; omega

theorem even_step {z : Nat} (h : z%2=0) : 2*T z = z := by
  unfold T
  rw [ite_eq_left h]
  omega

theorem odd_step {z : Nat} (h : z%2=1) : 2*T z = 3*z+1 := by
  unfold T
  rw [ite_eq_right (by omega)]
  omega

theorem even_product {x t : Nat} (h : orbit x t%2=0) :
    2^(t+1)*orbit x (t+1) = 2^t*orbit x t := by
  rw [orbit, Nat.pow_succ, Nat.mul_assoc, even_step h]

theorem odd_product {x t : Nat} (h : orbit x t%2=1) :
    2^(t+1)*orbit x (t+1) = 3*(2^t*orbit x t)+2^t := by
  rw [orbit, Nat.pow_succ, Nat.mul_assoc, odd_step h, Nat.mul_add, Nat.mul_one]
  ac_rfl

/-- There are exactly two possible nonnegative residuals after an initial
unit of slack. This also applies before an arbitrary terminal halving run. -/
theorem residual {x t : Nat}
    (h : 2^t*orbit x t ≤ 3^grade x t*(x+1)) :
    3^grade x t*(x+1) = 2^t*orbit x t + 2^grade x t ∨
    (0 < grade x t ∧ grade x t < t ∧
     2*(3^grade x t*(x+1)) = 2*(2^t*orbit x t) + 2^grade x t) := by
  induction t with
  | zero => left; simp [grade, orbit]
  | succ t ih =>
    by_cases hz : orbit x t % 2 = 0
    · have he : grade x (t+1) = grade x t := by rw [grade, hz, Nat.add_zero]
      rw [he, even_product hz] at h ⊢
      rcases ih h with e | ⟨a,b,e⟩
      · exact Or.inl e
      · exact Or.inr ⟨a,by omega,e⟩
    · have ho : orbit x t % 2 = 1 := by omega
      have he : grade x (t+1) = grade x t + 1 := by rw [grade, ho]
      have hw : 3^grade x (t+1)*(x+1) = 3*(3^grade x t*(x+1)) := by
        rw [he, Nat.pow_succ]
        ac_rfl
      rw [hw, odd_product ho] at h ⊢
      rw [he, Nat.pow_succ]
      have ht := Nat.two_pow_pos (grade x t)
      have hp := Nat.two_pow_pos t
      have hq := grade_le x t
      rcases ih (by omega) with e | ⟨_,b,e⟩
      · by_cases eq : t = grade x t
        · have hpow : 2^t = 2^grade x t := congrArg (fun i => 2^i) eq
          left; omega
        · by_cases eq' : t = grade x t + 1
          · have hpow : 2^t = 2^grade x t * 2 := by
              exact (congrArg (fun i => 2^i) eq').trans (Nat.pow_succ _ _)
            right; omega
          · have hpow := Nat.pow_le_pow_right (by decide : 2>0)
              (by omega : grade x t + 2 ≤ t)
            rw [Nat.pow_succ, Nat.pow_succ] at hpow
            omega
      · have hpow := Nat.pow_le_pow_right (by decide : 2>0) b
        rw [Nat.pow_succ] at hpow
        omega

theorem orbit_add (x t u : Nat) : orbit x (t+u) = orbit (orbit x t) u := by
  induction u with
  | zero => rfl
  | succ u ih =>
    change T (orbit x (t+u)) = T (orbit (orbit x t) u)
    rw [ih]

theorem grade_add (x t u : Nat) :
    grade x (t+u) = grade x t + grade (orbit x t) u := by
  induction u with
  | zero => rfl
  | succ u ih =>
    change grade x (t+u) + orbit x (t+u)%2 =
      grade x t + (grade (orbit x t) u + orbit (orbit x t) u%2)
    rw [ih, orbit_add, Nat.add_assoc]

theorem odd_run {x d a : Nat} (eq : x+1 = 2^d*a) :
    orbit x d + 1 = 3^d*a ∧ grade x d = d := by
  induction d generalizing x a with
  | zero => simpa [orbit, grade] using eq
  | succ d ih =>
    have h : x+1 = 2*(2^d*a) := by rw [eq, Nat.pow_succ]; ac_rfl
    have ho : x%2=1 := by omega
    have ht := odd_step ho
    have he : T x+1 = 2^d*(3*a) := by
      have e : 2^d*(3*a) = 3*(2^d*a) := by ac_rfl
      omega
    have r := ih he
    rw [show d+1=1+d by omega, orbit_add, grade_add]
    have o : orbit x 1 = T x := rfl
    have g : grade x 1 = 1 := by simp [grade, orbit, ho]
    rw [o,g,r.1,r.2,Nat.add_comm 1 d,Nat.pow_succ,Nat.mul_assoc]
    simp

theorem halve_run (z k : Nat) :
    orbit (2^k*z) k = z ∧ grade (2^k*z) k = 0 := by
  induction k with
  | zero => simp [orbit, grade]
  | succ k ih =>
    have h : 2^(k+1)*z = 2*(2^k*z) := by rw [Nat.pow_succ]; ac_rfl
    have ht : orbit (2^(k+1)*z) 1 = 2^k*z := by
      change T (2^(k+1)*z) = _
      rw [h]
      unfold T
      rw [ite_eq_left (by omega)]
      omega
    have hg : grade (2^(k+1)*z) 1 = 0 := by simp [grade,orbit,h]
    conv => lhs; lhs; rhs; rw [Nat.add_comm]
    conv => rhs; lhs; rhs; rw [Nat.add_comm]
    rw [orbit_add,grade_add,ht,hg,ih.1,ih.2]
    simp


theorem phase_factor {x z d N l w : Nat}
    (hN : N = l+w) (hl : l ≤ d) (hd : d > 0)
    (lo : 3^d*x ≤ 2^N*z) (hi : 2^N*z < 3^d*(x+1)) :
    3^d ∣ 2^w*z+1 ↔ 3^d*(x+1) = 2^N*z + 2^l := by
  have he : 2^l*(2^w*z+1) = 2^N*z + 2^l := by
    rw [hN,Nat.pow_add,Nat.mul_add,Nat.mul_one,Nat.mul_assoc]
  constructor
  · rintro ⟨a,ha⟩
    have he' : 3^d*(2^l*a) = 2^N*z + 2^l := by
      rw [← he,ha]
      ac_rfl
    have hlt : 2^l < 3^d := Nat.lt_of_le_of_lt
      (Nat.pow_le_pow_right (by decide : 2 > 0) hl)
      (Nat.pow_lt_pow_left (by decide : 2 < 3) (by omega))
    have hpos := Nat.two_pow_pos l
    have hlo : x < 2^l*a := Nat.lt_of_mul_lt_mul_left (by omega : 3^d*x < 3^d*(2^l*a))
    have hup : 2^l*a < x+1+1 := by
      apply Nat.lt_of_mul_lt_mul_left (a:=3^d)
      rw [Nat.mul_add (3^d) (x+1),Nat.mul_one]
      omega
    have : 2^l*a = x+1 := by omega
    rw [this] at he'
    exact he'
  · intro h
    have hc : Nat.Coprime 3 2 := by decide
    apply (hc.pow d l).dvd_of_dvd_mul_left
    rw [he,← h]
    exact Nat.dvd_mul_right _ _

theorem initial_factor {x z d N l w : Nat}
    (hN : N = l+w) (he : 3^d*(x+1) = 2^N*z + 2^l) :
    ∃ a : Nat, x+1 = 2^l*a ∧ 3^d*a = 2^w*z+1 := by
  have hp : 3^d*(x+1) = 2^l*(2^w*z+1) := by
    rw [he,hN,Nat.pow_add,Nat.mul_add,Nat.mul_one,Nat.mul_assoc]
  have hc : Nat.Coprime 2 3 := by decide
  have hx : 2^l ∣ x+1 := (hc.pow l d).dvd_of_dvd_mul_left ⟨_,hp⟩
  obtain ⟨a,ha⟩ := hx
  refine ⟨a,ha,Nat.mul_left_cancel (Nat.two_pow_pos l) ?_⟩
  rw [← hp,ha]
  ac_rfl

theorem penultimate_even {y w : Nat} (hc : 3*(y+1)=4*w+1) :
    orbit y 2=w ∧ grade y 2=1 := by
  have he : y%2=0 := by omega
  have hy := even_step he
  have ho : T y%2=1 := by omega
  have hz := odd_step ho
  exact ⟨by change T (T y)=w; omega, by simp [grade, orbit, he, ho]⟩

theorem phase_ones {x z d N w : Nat}
    (hN : N = d+w) (he : 3^d*(x+1) = 2^N*z + 2^d) :
    orbit x N = z ∧ grade x N = d := by
  obtain ⟨_,ha,hb⟩ := initial_factor hN he
  obtain ⟨hc,hd⟩ := odd_run ha
  have he' : orbit x d = 2^w*z := by omega
  rw [hN,orbit_add,grade_add,hd,he',(halve_run z w).1,(halve_run z w).2]
  simp

theorem phase_one_even {x z d N k : Nat}
    (hN : N = d+(k+2)) (he : 3^(d+1)*(x+1) = 2^N*z + 2^d) :
    orbit x N = z ∧ grade x N = d+1 := by
  obtain ⟨a,ha,hb⟩ := initial_factor hN he
  obtain ⟨hc,hd⟩ := odd_run ha
  have hp : 3*(orbit x d+1) = 4*(2^k*z)+1 := by
    rw [hc]
    rw [Nat.pow_succ, Nat.pow_add, show 2^2 = 4 by decide] at hb
    calc
      _ = 3^d*3*a := by ac_rfl
      _ = _ := hb
      _ = _ := by ac_rfl
  obtain ⟨ht,hg⟩ := penultimate_even hp
  rw [hN,Nat.add_comm k,orbit_add,grade_add,orbit_add _ 2 k,grade_add _ 2 k,
      hd,ht,hg,(halve_run z k).1,(halve_run z k).2]
  simp

/-- Write q=d+1 and N=q+k+1. The cut contains the unique natural floor x.
The two explicit divisibilities characterize arrival at z at exactly
date N and with exactly q odd departures. -/
theorem cut_test {x z d N k : Nat} (hN : N = d+(k+2))
    (lo : 3^(d+1)*x ≤ 2^N*z) (hi : 2^N*z < 3^(d+1)*(x+1)) :
    (orbit x N = z ∧ grade x N = d+1) ↔
    (3^(d+1) ∣ 2^(k+1)*z+1 ∨ 3^(d+1) ∣ 2^(k+2)*z+1) := by
  have eq : N = (d+1)+(k+1) := by omega
  rw [phase_factor eq (Nat.le_refl _) (by omega) lo hi,
      phase_factor hN (by omega) (by omega) lo hi]
  constructor
  · rintro ⟨a,b⟩
    have h : 2^N*orbit x N ≤ 3^grade x N*(x+1) := by rw [a,b]; omega
    have hr := residual h
    rw [a,b] at hr
    rcases hr with r | ⟨_,_,r⟩
    · exact Or.inl r
    · rw [Nat.pow_succ 2 d] at r
      right; omega
  · rintro (a|b)
    · exact phase_ones eq a
    · exact phase_one_even hN b

/-- Suppose n is the left endpoint at date j, 2*n+b at the next date,
and 3*n+1+b is the left endpoint after tripling the position at date j.
The two possible digits transfer with an exact one-clock, one-odd shift. -/
theorem tripled_meeting {n b : Nat} (digit : b=1 ∨ (b=0 ∧ n%2=1)) :
    ∃ t ≤ 1, orbit (2*n+b) (t+1) = orbit (3*n+1+b) t ∧
      grade (2*n+b) (t+1) = grade (3*n+1+b) t + 1 := by
  rcases digit with h|⟨h,ho⟩
  · subst b
    have hm := odd_step (show (2*n+1)%2=1 by omega)
    refine ⟨0, by decide, ?_, ?_⟩
    · change T (2*n+1) = 3*n+1+1
      omega
    · simp [grade,orbit]
  · subst b
    have hx := even_step (show (2*n+0)%2=0 by omega)
    have hy := even_step (show (3*n+1+0)%2=0 by omega)
    have ht : T (2*n+0) = n := by omega
    have ht' := odd_step ho
    refine ⟨1, by decide, ?_, ?_⟩
    · change T (T (2*n+0)) = T (3*n+1+0)
      rw [ht]
      omega
    · simp only [grade,orbit,ht]
      omega

theorem along (g : Nat → Int) {x t : Nat}
    (h : ∀ s < t, g (orbit x (s+1)) = g (orbit x s) + (orbit x s%2 : Nat)) :
    g (orbit x t) = g x + grade x t := by
  induction t with
  | zero => simp [orbit,grade]
  | succ t ih =>
    have ht := ih (fun s hs => h s (by omega))
    rw [grade, h t (by omega)]
    omega

/-- Only the local odd-count law on the compared paths is needed. -/
theorem tripled_grade (g : Nat → Int) {n b : Nat} (digit : b=1 ∨ (b=0 ∧ n%2=1))
    (a : ∀ s < 2, g (orbit (2*n+b) (s+1)) =
       g (orbit (2*n+b) s) + (orbit (2*n+b) s % 2 : Nat))
    (c : ∀ s < 1, g (orbit (3*n+1+b) (s+1)) =
       g (orbit (3*n+1+b) s) + (orbit (3*n+1+b) s % 2 : Nat)) :
    g (3*n+1+b) = g (2*n+b) + 1 := by
  obtain ⟨t,ht,eq,hg⟩ := tripled_meeting digit
  have h₁ := along g (x:=2*n+b) (t:=t+1) (fun s hs => a s (by omega))
  have h₂ := along g (x:=3*n+1+b) (t:=t) (fun s hs => c s (by omega))
  rw [eq] at h₁
  omega

end Pointwise63Cuts

#print axioms Pointwise63Cuts.residual
#print axioms Pointwise63Cuts.cut_test
#print axioms Pointwise63Cuts.tripled_meeting
#print axioms Pointwise63Cuts.tripled_grade
