import Orbit

/-!
The arithmetic specialization in SIXSQUARE. Dates are entered one less
than their actual values. The hypothesis is a cleared rational square
after dividing the product of offsets by three to the sum of the dates.
-/
namespace PrefixPower
namespace ExactSquare

theorem remove_denominator {x u v : ℕ} (hx : x ≠ 0) (hv : v ≠ 0)
    (h : x * v^2 = u^2) : ∃ y : ℕ, x = y^2 := by
  have hu : u ≠ 0 := by
    intro e
    have := mul_ne_zero hx (pow_ne_zero 2 hv)
    simp [h, e] at this
  have hd : v ∣ u := by
    have hh : v^2 ∣ u^2 := ⟨x, h.symm.trans (mul_comm _ _)⟩
    rw [← Nat.factorization_le_iff_dvd (pow_ne_zero 2 hv) (pow_ne_zero 2 hu),
        Nat.factorization_pow, Nat.factorization_pow, Finsupp.le_def] at hh
    rw [← Nat.factorization_le_iff_dvd hv hu, Finsupp.le_def]
    intro p
    specialize hh p
    simp only [Finsupp.smul_apply, smul_eq_mul] at hh
    omega
  obtain ⟨y,rfl⟩ := hd
  refine ⟨y, Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero (pow_ne_zero 2 hv)) ?_⟩
  rw [h, mul_pow, mul_comm]

theorem remove_three {x s u v : ℕ} (hx : ¬3 ∣ x) (hv : v ≠ 0)
    (h : x * v^2 = 3^s * u^2) :
    Even s ∧ ∃ y : ℕ, x = y^2 := by
  have hx' : x ≠ 0 := by rintro rfl; exact hx (dvd_zero _)
  have hu : u ≠ 0 := by
    intro e
    have := mul_ne_zero hx' (pow_ne_zero 2 hv)
    simp [h, e] at this
  have h3 := congrArg (fun r : ℕ => r.factorization 3) h
  simp only [Nat.factorization_mul hx' (pow_ne_zero 2 hv),
    Nat.factorization_mul (pow_ne_zero s (show (3 : ℕ) ≠ 0 by decide)) (pow_ne_zero 2 hu),
    Nat.prime_three.factorization_pow, Nat.factorization_pow,
    Finsupp.add_apply, Nat.factorization_eq_zero_of_not_dvd hx,
    Finsupp.smul_apply, smul_eq_mul, Finsupp.single_eq_same] at h3
  have he : Even s := ⟨s / 2, by omega⟩
  refine ⟨he, ?_⟩
  obtain ⟨t,rfl⟩ := he
  apply remove_denominator (u:=3^t*u) hx' hv
  rw [h, pow_add, mul_pow, sq (3^t)]

theorem mod_three (a : ℕ → ℕ) (l : List ℕ) :
    ((l.map (fun i => C a (i+1))).prod) ≡ 2^(l.map (A a)).sum [MOD 3] := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [List.map_cons, List.sum_cons, List.prod_cons, pow_add]
    refine Nat.ModEq.mul ?_ ih
    show C a (i+1) % 3 = 2^A a i % 3
    rw [C, Nat.add_mod, Nat.mul_mod]
    simp

theorem two_mod (s : ℕ) : 2^s % 3 = if s % 2 = 0 then 1 else 2 := by
  induction s with
  | zero => rfl
  | succ s ih =>
    rw [pow_succ, Nat.mul_mod, ih]
    split <;> split <;> first | decide | omega

theorem rigidity (a : ℕ → ℕ) (l : List ℕ) {u v : ℕ} (hv : v ≠ 0)
    (h : (l.map (fun i => C a (i+1))).prod * v^2 =
        3^(l.map (fun i => i+1)).sum * u^2) :
    (∃ y : ℕ, (l.map (fun i => C a (i+1))).prod = y^2) ∧
    Even (l.map (fun i => i+1)).sum ∧ Even (l.map (A a)).sum := by
  have hh := mod_three a l
  rw [Nat.ModEq, two_mod] at hh
  have hx : ¬3 ∣ (l.map (fun i => C a (i+1))).prod := by
    intro hc
    rw [Nat.mod_eq_zero_of_dvd hc] at hh
    split at hh <;> contradiction
  obtain ⟨he,y,hy⟩ := remove_three hx hv h
  refine ⟨⟨y,hy⟩,he, (l.map (A a)).sum / 2, ?_⟩
  rw [hy, Nat.pow_mod] at hh
  have ht : y % 3 = 0 ∨ y % 3 = 1 ∨ y % 3 = 2 := by omega
  split at hh
  · omega
  · rcases ht with ht|ht|ht <;> rw [ht] at hh <;> contradiction

#print axioms rigidity
end ExactSquare
end PrefixPower
