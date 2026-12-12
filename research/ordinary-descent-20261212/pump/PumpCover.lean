import PumpLift

/-! Every unit binary pump hits targets whose distance at the left end
of either of two expanding Collatz branches is as large as desired. -/
namespace OrdinaryDescent.Pump

theorem orient {a b : ℕ} (ha : Unit a) (hb : Unit b) (j : ℕ) :
    ∃ e : ℕ, 3^j ∣ (2^e*a+b) := by
  have base : ∃ i : ℕ, 3 ∣ (2^i*a+b) := by
    unfold Unit at ha hb
    by_cases h : 3 ∣ a+b
    · exact ⟨0,by simpa using h⟩
    refine ⟨1,?_⟩
    rw [pow_one, Nat.dvd_iff_mod_eq_zero,Nat.add_mod, Nat.mul_mod]
    rw [Nat.dvd_iff_mod_eq_zero,Nat.add_mod] at h
    rcases show a%3=1 ∨ a%3=2 by omega with e|e <;>
      rcases show b%3=1 ∨ b%3=2 by omega with g|g <;> simp [e,g] at *
  obtain ⟨i,hi⟩ := base
  let g (t : ℕ) := 2^i*a*4^t+b
  have hh : 3^1 ∣ g 0 := by simpa [g] using hi
  have step (t : ℕ) : g (t+1) = g t + 3^1*(2^i*a*4^t) := by
    unfold g
    rw [pow_succ]
    ring
  obtain ⟨t,ht⟩ := advance g 4 1 (2^i*a) (unit_mul (two_unit _) ha)
    (by decide) step hh j
  refine ⟨i+2*t,?_⟩
  rw [pow_add, pow_mul, show (2:ℕ)^2=4 by decide,
      show 2^i*4^t*a=2^i*a*4^t by ring]
  exact dvd_trans (pow_dvd_pow _ (show j≤1+j by omega)) ht

structure Ray (f : ℕ → ℕ) : Prop where
  start : Unit (f 0)
  positive : ∀ n, 0 < f n
  geometric : ∃ d l : ℕ, 0 < d ∧ ∀ n, f (n+1) = f n + d*(2^l)^n

theorem Ray.cover {f : ℕ → ℕ} (s : Ray f) {b : ℕ} (hb : Unit b) :
    ∃ e : ℕ, ∀ m : ℕ, ∃ t : ℕ, 3^m ∣ (2^e*f t+b) := by
  obtain ⟨d,l,hd,p⟩ := s.geometric
  let r := 2^l
  obtain ⟨j,u,hj,hu⟩ := split_three (d*(1+r)) (by
    exact Nat.mul_pos hd (Nat.add_pos_left (by decide) _))
  obtain ⟨e,he⟩ := orient s.start hb j
  refine ⟨e,fun m => ?_⟩
  let g (n : ℕ) := 2^e*f (2*n)+b
  have he' : 3^j ∣ g 0 := by simpa [g] using he
  have step (t : ℕ) : g (t+1) = g t+3^j*(u*2^e*(r^2)^t) := by
    unfold g
    rw [show 2*(t+1)=2*t+1+1 by ring,p,p,pow_succ (2^l) (2*t), ← pow_mul r 2 t]
    change 2^e*(f (2*t)+d*r^(2*t)+d*(r^(2*t)*r))+b = _
    calc
      _ = 2^e*f (2*t)+b+d*(1+r)*2^e*r^(2*t) := by ring
      _ = _ := by rw [hj]; ring
  have hr : r^2%3=1 := by
    have h : r%3≠0 := two_unit _
    rw [sq,Nat.mul_mod]
    rcases show r%3=1 ∨ r%3=2 by omega with hh|hh <;> rw [hh]
  obtain ⟨t,ht⟩ := advance g _ _ _ (unit_mul hu (two_unit e)) hr step he' m
  exact ⟨2*t, dvd_trans (pow_dvd_pow _ (by omega : m ≤ j+m)) ht⟩

#print axioms orient
#print axioms Ray.cover
end OrdinaryDescent.Pump
